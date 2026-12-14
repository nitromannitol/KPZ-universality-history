module

public import LPP.Growth.WidthRatioGrowth

/-!
# Sublevel lengths between the selected heights, p. 68

On [a,2N] the normalized lengths are uniformly comparable to Qₐ
whenever Q_N ≤ C₀ Qₐ. Taking logarithms yields a uniform bound on
their range, independent of the number of selected heights.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)

include hμ hp₀ hI

theorem lengthRatio_window :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {a m N : ℤ}
      (ha : 0 < a) (hm : 0 < m) (hN : 0 < N) {C₀ : ℝ}, a ≤ m → m ≤ 2*N →
      widthRatio μ p hN ≤ C₀ * widthRatio μ p ha →
      c * widthRatio μ p ha ≤ lengthRatio μ p (scaleSlope μ p hm) ∧
      lengthRatio μ p (scaleSlope μ p hm) ≤ C * C₀ * widthRatio μ p ha := by
  obtain ⟨B,hB,h⟩ := widthRatio_length hμ hp₀ hI
  obtain ⟨D,hD,hq⟩ := widthRatio_le_of_le_twice hμ hp₀ hI
  refine ⟨(D*B)⁻¹,B*D,by positivity,by positivity,?_⟩
  intro p hp a m N ha hm hN C₀ ham hmn hQ
  constructor
  · rw [inv_mul_le_iff₀ (by positivity), mul_assoc]
    exact (hq p hp ha hm (by omega)).trans (mul_le_mul_of_nonneg_left (h p hp hm).1 hD.le)
  · rw [mul_assoc,mul_assoc]
    exact (h p hp hm).2.trans (mul_le_mul_of_nonneg_left
      ((hq p hp hm hN hmn).trans (mul_le_mul_of_nonneg_left hQ hD.le)) hB.le)

theorem log_lengthRatio_window (C₀ : ℝ) :
    ∃ R : ℝ, 0 < R ∧ ∀ p ∈ Icc p₀ p₁, ∀ {a i j N : ℤ}
      (ha : 0 < a) (hi : 0 < i) (hj : 0 < j) (hN : 0 < N),
      i ∈ Icc a (2*N) → j ∈ Icc a (2*N) → widthRatio μ p hN ≤ C₀ * widthRatio μ p ha →
      Real.log (lengthRatio μ p (scaleSlope μ p hj)) -
        Real.log (lengthRatio μ p (scaleSlope μ p hi)) ≤ R := by
  obtain ⟨c,C,hc,hC,h⟩ := lengthRatio_window hμ hp₀ hI
  refine ⟨max 1 (Real.log (C*C₀/c)), zero_lt_one.trans_le (le_max_left ..), ?_⟩
  intro p hp a i j N ha hi hj hN hi' hj' hQ
  have hp' := hp₀.trans_le hp.1
  have hxi := lengthRatio_pos hμ hp' (scaleSlope_pos hμ hp' hi)
  have hxj := lengthRatio_pos hμ hp' (scaleSlope_pos hμ hp' hj)
  have hqa := widthRatio_pos hμ hp' ha
  have hqa' := widthRatio_pos hμ hp' hN
  have hC₀ : 0 < C₀ := pos_of_mul_pos_left (hqa'.trans_le hQ) hqa.le
  have hlo := (h p hp ha hi hN hi'.1 hi'.2 hQ).1
  have hhi := (h p hp ha hj hN hj'.1 hj'.2 hQ).2
  rw [← Real.log_div hxj.ne' hxi.ne']
  refine le_trans (Real.log_le_log (div_pos hxj hxi) ?_) (le_max_right ..)
  rw [div_le_div_iff₀ hxi hc]
  refine (mul_le_mul_of_nonneg_right hhi hc.le).trans ?_
  rw [mul_assoc,mul_comm _ c]
  exact mul_le_mul_of_nonneg_left hlo (mul_pos hC hC₀).le

end LPP.Growth
