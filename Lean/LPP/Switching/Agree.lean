module

public import LPP.Switching.Run
import Mathlib.Tactic.Linarith

/-! # Sufficient deterministic inequalities for the switching test -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped Classical ENNReal

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family Coupled zones)
open LocalChange (joint)

variable {h r ε a b Δ : ℝ} {hh : 0 < h} {S : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

namespace Grid
variable (g : Grid S r a b)
    {O : Finset ℝ} {L U : ℝ → ℝ}

def allPass (O : Finset ℝ) (L U : ℝ → ℝ) (i : ℕ) (X : Profiles S) : Prop :=
  i < g.N → ∀ t ∈ g.sites i g.N, (t:ℝ) ∈ O → ∀ e, passes L U e t (X e t)

theorem allPass_iff (O : Finset ℝ) (L U : ℝ → ℝ) {i : ℕ} (hi : i < g.N)
    (e : Bool) (X : Profiles S) :
    g.allPass O L U i X ↔ g.check O L U i e (X e) ∧
      g.check O L U i (!e) (X (!e)) ∧ g.allPass O L U (i+1) X := by
  have h := (g.step i hi).1.le
  have h' := g.mono (show i+1 ≤ g.N from hi) le_rfl
  constructor
  · intro hp
    have he (c : Bool) : g.check O L U i c (X c) := by
      intro t ht
      obtain ⟨hl,hu⟩ := g.mem_sites.mp ht
      exact fun ho => hp hi _ (g.mem_sites.mpr ⟨hl,hu.trans h'⟩) ho c
    refine ⟨he _,he _,?_⟩
    intro _ t ht
    obtain ⟨hl,hu⟩ := g.mem_sites.mp ht
    exact hp hi _ (g.mem_sites.mpr ⟨h.trans hl,hu⟩)
  rintro ⟨he,hf,hp⟩ _ t ht ho c
  obtain ⟨hl,hu⟩ := g.mem_sites.mp ht
  rcases le_or_gt (t:ℝ) (g.t (i+1)) with h₁|h₁
  · have ht' := g.mem_sites.mpr ⟨hl,h₁⟩
    rcases show c = e ∨ c = !e by cases c <;> cases e <;> simp with rfl|rfl
    · exact he t ht' ho
    exact hf t ht' ho
  have hn : i+1 < g.N := lt_of_le_of_ne hi (fun h => by rw [h] at h₁; exact h₁.not_ge hu)
  exact hp hn t (g.mem_sites.mpr ⟨h₁.le,hu⟩) ho c

theorem run_agrees (O : Finset ℝ) (L U : ℝ → ℝ) (hr : 1 ≤ r) (X : Profiles S)
    (hs : ∀ t : S, (t:ℝ) ∈ Icc a b → ∀ e : Bool,
      19*r ≤ margin L U e t (X e t) + margin L U (!e) t (X (!e) t))
    (hpass : ∀ t : S, ∀ e : Bool, r ≤ margin L U e t (X e t) → passes L U (!e) t (X (!e) t))
    (hv : ∀ i, i < g.N → ∀ t ∈ g.sites i (i+1), ∀ e : Bool,
      |margin L U e t (X e t) - margin L U e (g.t i) (X e (g.t i))| ≤ 3*r)
    {i : ℕ} (hi : i ≤ g.N) (e : Bool)
    (hin : 5*r ≤ margin L U e (g.t i) (X e (g.t i))) :
    g.run O L U (g.N-i) i e X ↔ g.allPass O L U i X := by
  induction hi using Nat.decreasingInduction generalizing e with
  | self => simp [run,allPass]
  | of_succ i hi ih =>
    rw [show g.N-i = g.N-(i+1)+1 by omega,run,g.allPass_iff O L U hi e X]
    have ht := g.mem_sites.mpr (show (g.t (i+1):ℝ) ∈ Icc (g.t i:ℝ) (g.t (i+1):ℝ)
      from ⟨(g.step i hi).1.le,le_rfl⟩)
    have ha : g.check O L U i (!e) (X (!e)) := by
      intro t htt _
      exact hpass t e (by linarith only [hr,hin,(abs_le.mp (hv i hi t htt e)).1])
    split
    next hk =>
      unfold keep at hk
      rw [ih e (by linarith only [hr,hk,(abs_le.mp (hv i hi _ ht e)).1])]
      simp only [ha,true_and]
    next hk =>
      have hu := le_of_not_gt (show ¬8*r < _ from hk)
      have hother (t : S) (ht' : t ∈ g.sites i (i+1)) :
          5*r ≤ margin L U (!e) t (X (!e) t) := by
        obtain ⟨hl,hh'⟩ := g.mem_sites.mp ht'
        have hm : (t:ℝ) ∈ Icc a b :=
          ⟨(g.mem (Nat.le_of_lt hi)).1.trans hl, hh'.trans (g.mem hi).2⟩
        linarith only [hs t hm e,hu,hr,(abs_le.mp (hv i hi t ht' e)).2]
      have hb : g.check O L U i e (X e) := by
        intro t htt _
        simpa only [Bool.not_not] using hpass t (!e) (by linarith only [hr,hother t htt])
      rw [ih (!e) (hother _ ht)]
      simp only [ha,hb,true_and]

end Grid

end LPP.Switching
