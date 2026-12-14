module

public import LPP.ReportRadius.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Cancellation of logarithms in the shifted width ratio -/

@[expose] public section
noncomputable section
open Set MeasureTheory Real

namespace LPP.ReportRadius

variable {W : ℕ → ℝ} {j M : ℕ} {L D : ℝ}

theorem Band.sum_log (h : Band W M) (hj : j ≤ M)
    (hu : ∀ i < M, log (W i) ≤ L) :
    ∑ i ∈ Finset.Ico j M, log (ratio W j i) ≤ j*L := by
  let S := Finset.Ico j M
  have he : ∑ i ∈ S, log (ratio W j i) =
      ∑ i ∈ S, log (W (i-j)) - ∑ i ∈ S, log (W i) := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hm := (Finset.mem_Ico.mp hi).2
    exact log_div (h.pos (show i-j < M by omega)).ne' (h.pos hm).ne'
  have hi : Set.InjOn (fun i : ℕ => i-j) (S : Set ℕ) := by
    intro a ha b hb hab
    have ha' := (Finset.mem_Ico.mp ha).1
    have hb' := (Finset.mem_Ico.mp hb).1
    change a-j = b-j at hab
    omega
  have hh : ∑ i ∈ S, log (W (i-j)) ≤ ∑ i ∈ Finset.range M, log (W i) := by
    rw [← Finset.sum_image (f := fun i => log (W i)) hi]
    refine Finset.sum_le_sum_of_subset_of_nonneg ?_
      (fun i hi _ => log_nonneg (h.one i (Finset.mem_range.mp hi)))
    intro i hmem
    obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hmem
    exact Finset.mem_range.mpr ((Nat.sub_le ..).trans_lt (Finset.mem_Ico.mp ha).2)
  have hh' : ∑ i ∈ Finset.range j, log (W i) ≤ j*L := by
    refine (Finset.sum_le_sum fun i hi => hu i ((Finset.mem_range.mp hi).trans_le hj)).trans_eq ?_
    rw [Finset.sum_const,nsmul_eq_mul,Finset.card_range]
  rw [he]
  rw [show ∑ i ∈ S, log (W i) = _ from Finset.sum_Ico_eq_sub (fun i => log (W i)) hj]
  linarith only [hh,hh']

theorem Band.discarded_count (h : Band W M) (hj : j ≤ M) (hD : 1 < D)
    (hu : ∀ i < M, log (W i) ≤ L) :
    ((discarded W j D M).card:ℝ) ≤ j+j*L/log D := by
  let S := Finset.Ico j M
  let E := S.filter fun i => D < ratio W j i
  have hs : discarded W j D M ⊆ Finset.range j ∪ E := by
    intro i hi
    obtain ⟨hi,hj'⟩ := Finset.mem_filter.mp hi
    have ht := Finset.mem_range.mp hi
    rw [Finset.mem_union,Finset.mem_range,Finset.mem_filter,Finset.mem_Ico]
    rcases lt_or_ge i j with h₁|h₁
    · exact Or.inl h₁
    exact Or.inr ⟨⟨h₁,ht⟩,hj'.resolve_left h₁.not_gt⟩
  have hc := (Finset.card_le_card hs).trans (Finset.card_union_le ..)
  rw [Finset.card_range] at hc
  have he : (E.card:ℝ)*log D ≤ j*L := by
    rw [← nsmul_eq_mul,← Finset.sum_const]
    refine (Finset.sum_le_sum fun i hi =>
      log_le_log (zero_lt_one.trans hD) (Finset.mem_filter.mp hi).2.le).trans ?_
    apply le_trans _ (h.sum_log hj hu)
    refine Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset ..) ?_
    intro i hi _
    obtain ⟨h₁,h₂⟩ := Finset.mem_Ico.mp hi
    exact log_nonneg ((one_le_pow₀ (by norm_num : (1:ℝ) ≤ 8)).trans
      (h.ratio_lower h₂ h₁))
  exact (show ((discarded W j D M).card:ℝ) ≤ j+E.card by exact_mod_cast hc).trans
    (add_le_add le_rfl ((le_div_iff₀ (log_pos hD)).mpr he))

end LPP.ReportRadius
