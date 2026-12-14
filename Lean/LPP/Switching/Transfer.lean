module

public import LPP.Switching.Feed
public import LPP.EdgeTests.Pieces
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Future observations use only increments to the right of the cut -/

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

theorem keep_check_congr {i : ℕ} (hi : i < g.N) (e : Bool) {X Y : ↥S → ℝ}
    (he : ∀ t ∈ g.sites i (i+1), X t = Y t) :
    (g.keep L U i e X ↔ g.keep L U i e Y) ∧
    (g.check O L U i e X ↔ g.check O L U i e Y) := by
  constructor
  · unfold keep
    rw [he _ (g.mem_sites.mpr ⟨le_rfl,(g.step i hi).1.le⟩)]
  unfold check
  apply forall_congr'
  intro t
  apply forall_congr'
  intro ht
  rw [he t ht]

theorem first_feed (hh : 0 < h) {i j : ℕ} (hij : i ≤ j) (hj : j ≤ g.N)
    (e : Bool) (u z : ℝ) (w : Sample S) :
    g.first O L U i j e (g.feed hh i j e u z w).1 ↔
      g.first O L U i j e (levels hh r u z w e) := by
  have he (t : S) (ht : t ∈ g.sites i j) :
      (g.feed hh i j e u z w).1 t = levels hh r u z w e t := ite_eq_left ht
  unfold first
  apply and_congr
  · refine forall_congr' fun k => forall_congr' fun hk => forall_congr' fun hkj => ?_
    have hm (t : S) (ht : t ∈ g.sites k (k+1)) : t ∈ g.sites i j :=
      g.mem_sites.mpr ⟨(g.mono hk (by omega)).trans (g.mem_sites.mp ht).1,
        (g.mem_sites.mp ht).2.trans (g.mono hkj hj)⟩
    exact and_congr (g.keep_check_congr (O := O) (hkj.trans_le hj) e (fun t ht => he t (hm t ht))).1
      (g.keep_check_congr (O := O) (hkj.trans_le hj) e (fun t ht => he t (hm t ht))).2
  unfold keep
  rw [he _ (g.mem_sites.mpr ⟨g.mono hij hj,le_rfl⟩)]

theorem run_congr (O : Finset ℝ) (L U : ℝ → ℝ) {i : ℕ} (hi : i ≤ g.N)
    (e : Bool) {X Y : Profiles S}
    (he : ∀ k, i ≤ k → k < g.N → ∀ f : Bool, (k = i → f = e) →
      ∀ t ∈ g.sites k (k+1), X f t = Y f t) :
    g.run O L U (g.N-i) i e X ↔ g.run O L U (g.N-i) i e Y := by
  induction hi using Nat.decreasingInduction generalizing e with
  | self => simp [run]
  | of_succ i hi ih =>
    have h (f : Bool) := ih f (fun k hk hk' c _ => he k (by omega) hk' c (by omega))
    obtain ⟨hk,hc⟩ := g.keep_check_congr (O := O) (L := L) (U := U) hi e
      (he i le_rfl hi e fun _ => rfl)
    rw [show g.N-i = g.N-(i+1)+1 by omega,run,run]
    by_cases hp : g.keep L U i e (Y e)
    · rw [ite_eq_left (hk.mpr hp),ite_eq_left hp,hc,h]
    rw [ite_eq_right (mt hk.mp hp),ite_eq_right hp,h]

def laterSites (S : Finset ℝ) (r u : ℝ) : Set ↥S := {t | u+4*r ≤ (t:ℝ)}

theorem run_piece (hh : 0 < h) (hr : 1 ≤ r) (O : Finset ℝ) (L U : ℝ → ℝ)
    {i : ℕ} (e : Bool) {u : ℝ} (hu : i < g.N → g.Starts i e u)
    (z : ℝ) (w : Sample S) :
    g.run O L U (g.N-i) i e (levels hh r u z
      (piece u (b+4*r) (laterSites S r u) w)) ↔
    g.run O L U (g.N-i) i e (levels hh r u z w) := by
  by_cases hi : i < g.N
  swap
  · simp [Nat.sub_eq_zero_of_le (not_lt.mp hi),run]
  have ha := hu hi
  have hl : u ≤ (g.t i:ℝ) := by
    cases e <;> simp [Starts] at ha <;> linarith
  have hb := (g.mem hi.le).2
  refine g.run_congr O L U hi.le e ?_
  intro k hk hk' f hf t ht
  obtain ⟨h₁,h₂⟩ := g.mem_sites.mp ht
  have hlo := hl.trans ((g.mono hk hk'.le).trans h₁)
  have hhi := h₂.trans (g.mem hk').2
  have hB := piece_B (laterSites S r u) (show (t:ℝ) ∈ Icc u (b+4*r) from
    ⟨hlo,by linarith⟩) (show u ∈ Icc u (b+4*r) from ⟨le_rfl,by linarith⟩) w
  cases f
  · simp only [levels,hB,Bool.false_eq_true,ite_false]
  have ht' : u+4*r ≤ (t:ℝ) := by
    rcases eq_or_lt_of_le hk with h|h
    · rw [← hf h.symm] at ha
      simp [Starts] at ha
      subst k
      linarith only [ha,h₁]
    linarith only [hl,g.full i (by omega),(g.mono h hk'.le).trans h₁]
  have hd := piece_d hh (show 0 ≤ r by linarith)
    (show t ∈ laterSites S r u from ht') (show u ≤ (t:ℝ)-r/2 by linarith)
    (show (t:ℝ)+r/2 ≤ b+4*r by linarith) w
  simp only [levels,hB,hd]

end Grid

end LPP.Switching
