module

public import LPP.Slab.TwoMeans
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A nonnegligible free absolute mean in a record, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

/-- Constants are chosen before the record height. In particular the small
dyadic fraction is fixed before computing the number of covering windows. -/
theorem record_mean (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : 0 < α) (hB : 1 ≤ B) :
    ∃ (c : ℝ) (H₀ : ℤ), 0 < c ∧ 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ}
      (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
        ∃ l : ℤ, ∃ hl : 0 < l, l ≤ H ∧ c * costScale μ p hH ≤ freeAbsMean μ p hl := by
  obtain ⟨δ₀,_,hδ₀,_,h⟩ := record_dyadic hμ hp₀ hI hα hB
  let δ := min δ₀ (1/8000)
  obtain ⟨d,H₀,hd,hH₀,hs⟩ := h δ (by unfold δ; positivity) (min_le_left ..)
  obtain ⟨K,hK⟩ := exists_nat_gt (200000000/d)
  have hk : 0 < K := Nat.cast_pos.mp ((by positivity : (0:ℝ) < 200000000/d).trans hK)
  let c : ℝ := (2 * (6145 + 32768 * K))⁻¹
  refine ⟨c,H₀,by unfold c; positivity,hH₀,?_⟩
  intro p hp H hH hlg hr
  obtain ⟨s,hpos,_,_,hh,_,hu,hw,_⟩ := hs p hp hH hlg hr
  have hp' := hp₀.trans_le hp.1
  have hW : (0:ℝ) < width μ p hH := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hcov : 200000000 * width μ p hH < K * width μ p hpos := by
    have hlt := mul_lt_mul_of_pos_right ((div_lt_iff₀ hd).mp hK) hW
    rw [mul_assoc] at hlt
    exact_mod_cast hlt.trans_le (mul_le_mul_of_nonneg_left hw (Nat.cast_nonneg K))
  have ha := costScale_pos hμ hp' hH
  have hsmall := hu.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (show δ ≤ 1/8000 from min_le_right ..)
      (by norm_num : (0:ℝ) ≤ 4)) ha.le)
  have hb := scale_le_two_means hμ hp' hH hpos hk hcov
  by_cases hl : c * costScale μ p hH ≤ freeAbsMean μ p hH
  · exact ⟨H,hH,le_rfl,hl⟩
  refine ⟨s,hpos,by omega,?_⟩
  by_contra! hn
  have hsum := add_lt_add (not_le.mp hl) hn
  have hd' := mul_lt_mul_of_pos_left hsum (Nat.cast_pos.mpr hk : (0:ℝ) < K)
  have he : (2 * (6145 + 32768 * (K:ℝ))) * (c * costScale μ p hH) = costScale μ p hH := by
    unfold c
    rw [← mul_assoc,mul_inv_cancel₀ (by positivity),one_mul]
  linarith only [ha,hb,hsmall,not_le.mp hl,hd',he]

end LPP.Slab
