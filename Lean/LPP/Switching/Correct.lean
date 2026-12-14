module

public import LPP.Switching.Agree
import Mathlib.Tactic.Linarith

/-! # Deterministic correctness of the switching construction -/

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

theorem accepted_iff (hh : 0 < h) (hr : 1 ≤ r)
    (hO : ∀ t ∈ O, t ∈ S ∧ t ∈ Icc a b)
    (hgap : ∀ t ∈ Icc a b, 20*r ≤ U t - L t)
    (hosc : ∀ s ∈ Icc a b, ∀ t ∈ Icc a b, |s-t| ≤ 8*r →
      |L s-L t| ≤ 2*r ∧ |U s-U t| ≤ 2*r)
    (z : ℝ) (w : Sample S)
    (hsmall : ∀ i : S, |d hh r i w| ≤ r/5)
    (hinc : ∀ i j : S, |(i:ℝ)-j| ≤ 8*r → |B w i-B w j| ≤ r/5) :
    w ∈ g.accepted hh O L U z ↔ ∀ i : S, (i:ℝ) ∈ O →
      L i ≤ B w i - B w (a-4*r) + z ∧ B w i - B w (a-4*r) + z + d hh r i w ≤ U i := by
  let X := levels hh r (a-4*r) z w
  let e := decide (10*r ≤ z - L a)
  have hs (t : S) (ht : (t:ℝ) ∈ Icc a b) (f : Bool) :
      19*r ≤ margin L U f t (X f t) + margin L U (!f) t (X (!f) t) := by
    cases f <;> simp [margin,X,levels] <;>
      linarith only [hr,hgap t ht,(abs_le.mp (hsmall t)).1]
  have hp (t : S) (f : Bool) :
      r ≤ margin L U f t (X f t) → passes L U (!f) t (X (!f) t) := by
    cases f <;> simp [margin,passes,X,levels] <;> intro h' <;>
      linarith only [hr,h',(abs_le.mp (hsmall t)).2]
  have hv (i : ℕ) (hi : i < g.N) (t : S) (ht : t ∈ g.sites i (i+1)) (f : Bool) :
      |margin L U f t (X f t) - margin L U f (g.t i) (X f (g.t i))| ≤ 3*r := by
    obtain ⟨hl,hu⟩ := g.mem_sites.mp ht
    have hm := g.mem hi.le
    have hdist : |(t:ℝ)-g.t i| ≤ 8*r :=
      abs_le.mpr ⟨by linarith only [hr,hl],by linarith only [hr,hu,(g.step i hi).2]⟩
    obtain ⟨h₁,h₂⟩ := hosc t ⟨hm.1.trans hl,hu.trans (g.mem hi).2⟩ _ hm hdist
    obtain ⟨h₃,h₄⟩ := abs_le.mp (hinc _ _ hdist)
    obtain ⟨h₅,h₆⟩ := abs_le.mp (hsmall t)
    obtain ⟨h₇,h₈⟩ := abs_le.mp (hsmall (g.t i))
    cases f <;> simp [margin,X,levels] <;> apply abs_le.mpr <;> constructor <;>
      linarith only [hr,abs_le.mp h₁,abs_le.mp h₂,h₃,h₄,h₅,h₆,h₇,h₈]
  have hin : 5*r ≤ margin L U e (g.t 0) (X e (g.t 0)) := by
    have ha : a-4*r ∈ S := by simpa only [g.left] using g.before 0 (Nat.zero_le _)
    have h₁ := abs_le.mp (hinc (g.t 0) ⟨a-4*r,ha⟩ (by
      rw [g.left]
      apply abs_le.mpr
      constructor <;> linarith))
    have h₂ : 20*r ≤ U a - L a := by
      exact hgap _ (by simpa only [g.left] using g.mem (Nat.zero_le _))
    have h₃ := (abs_le.mp (hsmall (g.t 0))).1
    by_cases h₄ : 10*r ≤ z - L a
    · simp only [e,decide_eq_true h₄,margin,X,levels,ite_true]
      rw [g.left] at h₁ ⊢
      linarith only [hr,h₁,h₃,h₄]
    simp only [e,decide_eq_false h₄,margin,X,levels,Bool.false_eq_true,ite_false,add_zero]
    rw [g.left] at h₁ ⊢
    linarith only [hr,h₁,h₂,h₄]
  change g.run O L U g.N 0 e X ↔ _
  refine (g.run_agrees O L U hr X hs hp hv (Nat.zero_le _) e hin).trans ?_
  constructor
  · intro h i hi
    have ht : i ∈ g.sites 0 g.N := by
      rw [g.mem_sites,g.left,g.right]
      exact (hO i hi).2
    have hw := h g.pos i ht hi
    simpa [passes,X,levels] using And.intro (hw false) (hw true)
  intro h _ i _ hi f
  cases f <;> simp [passes,X,levels] <;> exact (by first | exact (h i hi).1 | exact (h i hi).2)

end Grid

end LPP.Switching
