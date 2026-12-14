module

public import LPP.Growth.WidthRatioLength
public import LPP.Growth.WidthRatioSlope
public import LPP.Growth.PositiveWidth

/-! # Uniform growth bounds for widths and normalized widths, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)

include hμ hp₀ hI

/-- In particular the normalized width at 2N is bounded by a constant
times the normalized width at N. -/
theorem widthRatio_le_of_le_twice :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m N : ℤ} (hm : 0 < m) (hN : 0 < N), m ≤ 2*N →
      widthRatio μ p hm ≤ C * widthRatio μ p hN := by
  obtain ⟨B,hB,h⟩ := widthRatio_length hμ hp₀ hI
  have hS := slopeFactor_pos
  refine ⟨B * (slopeFactor * B),by positivity,?_⟩
  intro p hp m N hm hN hmn
  have hp' := hp₀.trans_le hp.1
  have hr := lengthRatio_le_of_le_mul hμ hp' (scaleSlope_pos hμ hp' hm)
    (scaleSlope_pos hμ hp' hN) slopeFactor_one
    (scaleSlope_le_of_le_twice hμ hp' hm hN hmn)
  refine (h p hp hm).1.trans ?_
  rw [mul_assoc, mul_assoc]
  exact mul_le_mul_of_nonneg_left (hr.trans
    (mul_le_mul_of_nonneg_left (h p hp hN).2 hS.le)) hB.le

theorem width_linear_growth :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m N : ℤ} (hm : 0 < m) (hN : 0 < N), m ≤ N →
      (width μ p hN : ℝ) ≤ C * ((N : ℝ) / m) * width μ p hm := by
  obtain ⟨B,hB,h⟩ := width_comparison hμ hp₀ hI
  refine ⟨B*slopeFactor,mul_pos hB slopeFactor_pos,?_⟩
  intro p hp m N hm hN hmn
  rw [mul_assoc B]
  refine h p hp hN hm ?_ (costScale_le_of_le_twice hμ (hp₀.trans_le hp.1) hm hN (by omega))
  rw [mul_assoc,div_mul_cancel₀ _ (Int.cast_pos.mpr hm).ne']
  exact le_mul_of_one_le_left (Int.cast_pos.mpr hN).le slopeFactor_one

/-- The three inequalities in the first paragraph on p. 68, with a
single pair of constants valid for the whole compact label interval. -/
theorem width_growth :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m N : ℤ} (hm : 0 < m) (hN : 0 < N), m ≤ N →
      c * widthRatio μ p hm ≤ widthRatio μ p hN ∧
      c * width μ p hm ≤ (width μ p hN : ℝ) ∧
      (width μ p hN : ℝ) ≤ C * ((N : ℝ) / m) * width μ p hm := by
  obtain ⟨B,hB,hq⟩ := widthRatio_le_of_le_twice hμ hp₀ hI
  obtain ⟨D,hD,hw⟩ := short_width_le hμ hp₀ hI
  obtain ⟨C,hC,hu⟩ := width_linear_growth hμ hp₀ hI
  refine ⟨min B⁻¹ D⁻¹,C,by positivity,hC,?_⟩
  intro p hp m N hm hN hmn
  refine ⟨?_,?_,hu p hp hm hN hmn⟩
  · exact (mul_le_mul_of_nonneg_right (min_le_left _ _)
      (widthRatio_pos hμ (hp₀.trans_le hp.1) hm).le).trans
      ((inv_mul_le_iff₀ hB).mpr (hq p hp hm hN (by omega)))
  · exact (mul_le_mul_of_nonneg_right (min_le_right _ _) (Nat.cast_nonneg _)).trans
      ((inv_mul_le_iff₀ hD).mpr (hw p hp hm hN hmn))

end LPP.Growth
