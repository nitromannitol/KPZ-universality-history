module

public import LPP.Density.WeightMeshBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Counting the intervals of excessive variation, p. 60

Clamp the mesh nodes into a fixed compact interval before applying the
increasing majorant of variation. The three-cell increments telescope,
leaving just three endpoint differences.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Density

private theorem sum_three_steps (u : ℕ → ℝ) (N : ℕ) {a b : ℝ}
    (hu : ∀ j, u j ∈ Icc a b) :
    (∑ j ∈ Finset.range N, (u (3+j) - u j)) ≤ 3 * (b-a) := by
  have he : (∑ j ∈ Finset.range N, (u (3+j) - u j)) =
      ∑ j ∈ Finset.range 3, (u (N+j) - u j) := by
    have h := Finset.sum_range_add u 3 N
    rw [Nat.add_comm 3 N] at h
    rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib]
    linarith only [h, Finset.sum_range_add u N 3]
  rw [he]
  refine (Finset.sum_le_sum (s := Finset.range 3) fun j _ =>
    sub_le_sub (hu (N+j)).2 (hu j).1).trans_eq ?_
  simp [mul_sub]

private def clippedNode (τ h : ℝ) (j : ℕ) : ℝ :=
  max (τ/2) (min (j*h-h) (1-τ/2))

private theorem clippedNode_mem {τ : ℝ} (ht : τ ≤ 1) (h : ℝ) (j : ℕ) :
    clippedNode τ h j ∈ Icc (τ/2) (1-τ/2) :=
  ⟨le_max_left .., max_le (by linarith only [ht]) (min_le_right ..)⟩

private theorem clippedNode_eq {τ h : ℝ} {j : ℕ}
    (hj : (j:ℝ)*h-h ∈ Icc (τ/2) (1-τ/2)) :
    clippedNode τ h j = j*h-h := by
  rw [clippedNode, min_eq_left hj.2, max_eq_right hj.1]

/-- Bound for the sum of all selected three-cell increments. -/
def meshBound (μ : Measure ℝ) (τ : ℝ) : ℝ :=
  3 * (logControl μ (1-τ/2) - logControl μ (τ/2))

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
  {τ h ε : ℝ}

include hμ

theorem meshBound_nonneg (hτ : 0 < τ) (ht : τ ≤ 1) : 0 ≤ meshBound μ τ := by
  have hab : τ/2 ≤ 1-τ/2 := by linarith only [ht]
  exact mul_nonneg (by norm_num) (sub_nonneg.mpr (monotoneOn_logControl hμ
    (central_mem_open hτ (left_mem_Icc.mpr hab))
    (central_mem_open hτ (right_mem_Icc.mpr hab)) hab))

theorem selected_card_mul_le (hτ : 0 < τ) (ht : τ ≤ 1) (hh : 0 < h) (hhτ : 4*h ≤ τ)
    (ε : ℝ) : ((selected μ τ h ε).card : ℝ) * ε ≤ meshBound μ τ := by
  let u (j : ℕ) := logControl μ (clippedNode τ h j)
  have hu (j : ℕ) : clippedNode τ h j ∈ Ioo (0:ℝ) 1 :=
    central_mem_open hτ (clippedNode_mem ht h j)
  have hm : Monotone u := by
    intro j k hjk
    apply monotoneOn_logControl hμ (hu j) (hu k)
    exact max_le_max le_rfl (min_le_min
      (sub_le_sub (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hjk) hh.le) le_rfl)
      le_rfl)
  have hb (j : ℕ) : u j ∈ Icc (logControl μ (τ/2)) (logControl μ (1-τ/2)) := by
    have hj := clippedNode_mem ht h j
    have he := hj.1.trans hj.2
    exact ⟨monotoneOn_logControl hμ (central_mem_open hτ (left_mem_Icc.mpr he)) (hu j) hj.1,
      monotoneOn_logControl hμ (hu j) (central_mem_open hτ (right_mem_Icc.mpr he)) hj.2⟩
  have hs (j : ℕ) (hj : j ∈ selected μ τ h ε) : ε ≤ u (3+j) - u j := by
    obtain ⟨hmeet, ht'⟩ := (mem_selected_iff hτ.le hh).mp hj
    obtain ⟨hl, hr⟩ := meshExpanded_endpoints hh hhτ hmeet
    have he : ((↑(3+j:ℕ)):ℝ)*h-h = (j:ℝ)*h+2*h := by push_cast; ring
    have hr' : ((↑(3+j:ℕ)):ℝ)*h-h ∈ Icc (τ/2) (1-τ/2) := he.symm ▸ hr
    have hl' := central_mem_open hτ hl
    have hr'' := central_mem_open hτ hr
    have hle : (j:ℝ)*h-h ≤ (j:ℝ)*h+2*h := by linarith only [hh]
    have ht0 := sub_nonneg.mpr (monotoneOn_logControl hμ hl' hr'' hle)
    dsimp only [u]
    rw [clippedNode_eq hl, clippedNode_eq hr', he]
    exact ht'.le.trans (ENNReal.toReal_le_of_le_ofReal ht0
      (eVariationOn_log_f₀_Icc_le hμ hl' hr''))
  have hs' : selected μ τ h ε ⊆ Finset.range (⌊1/h⌋₊+1) := Finset.filter_subset _ _
  calc
    _ = ∑ _j ∈ selected μ τ h ε, ε := by rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ ∑ j ∈ selected μ τ h ε, (u (3+j) - u j) := Finset.sum_le_sum hs
    _ ≤ ∑ j ∈ Finset.range (⌊1/h⌋₊+1), (u (3+j) - u j) :=
      Finset.sum_le_sum_of_subset_of_nonneg hs' fun j _ _ =>
        sub_nonneg.mpr (hm (by omega))
    _ ≤ _ := sum_three_steps u _ hb

theorem selected_card_le (hτ : 0 < τ) (ht : τ ≤ 1) (hh : 0 < h) (hhτ : 4*h ≤ τ)
    (hε : 0 < ε) : ((selected μ τ h ε).card : ℝ) ≤ meshBound μ τ / ε :=
  (le_div_iff₀ hε).mpr (selected_card_mul_le hμ hτ ht hh hhτ ε)

end LPP.Density
