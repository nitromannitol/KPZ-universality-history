module
public import LPP.Growth.FirstHeightBounds
public import LPP.Growth.WidthRatioBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Quantitative separation of successive first-crossing heights. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a N : ℤ} {p K : ℝ} {i j : ℕ}

theorem firstHeight_level (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (ha : 0 < a) (hN : 0 < N) (hK : 1 < K) {J : ℕ}
    (hJ : K ^ J * costScale μ p ha ≤ firstConstant * costScale μ p hN) (hj : j ≤ J) :
    K ^ j * costScale μ p ha ≤ firstConstant * costScale μ p hN :=
  (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ hK.le hj) (costScale_pos hμ hp ha).le).trans hJ

theorem firstHeight_next_scale (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (ha : 0 < a) (hN : 0 < N) (haN : a ≤ N) (hK : 1 < K)
    (hj : K ^ (j+1) * costScale μ p ha ≤ firstConstant * costScale μ p hN) :
    K * costScale μ p (firstHeight_pos μ p ha K j) ≤
      4 * costScale μ p (firstHeight_pos μ p ha K (j+1)) := by
  have hn := (firstHeight_bounds hμ hp ha hN haN hK hj).2.2.1
  rw [pow_succ] at hn
  have ho := mul_le_mul_of_nonneg_left (firstHeight_upper hμ hp ha hK j)
    (zero_lt_one.trans hK).le
  linarith only [hn,ho]

variable {C η : ℝ} {m n : ℤ}

/-- The height expansion follows from the cost expansion and the height power law. -/
theorem height_ratio_lower (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (hn : 0 < n) (hC : 0 < C) (hη : η < 1) (hK : 0 < K)
    (hu : costScale μ p hn ≤ C * ((n : ℝ) / m) ^ (1 - η) * costScale μ p hm)
    (hl : K * costScale μ p hm ≤ 4 * costScale μ p hn) :
    (K / (4*C)) ^ (1 / (1 - η)) ≤ (n : ℝ) / m := by
  have hpow : K / (4*C) ≤ ((n : ℝ) / m) ^ (1 - η) := by
    rw [div_le_iff₀ (by positivity)]
    apply le_of_mul_le_mul_right _ (costScale_pos hμ hp hm)
    linarith only [hu,hl]
  have he := sub_pos.mpr hη
  have hpos : 0 < (n : ℝ) / m := div_pos (Int.cast_pos.mpr hn) (Int.cast_pos.mpr hm)
  refine (Real.rpow_le_rpow (by positivity) hpow
    (one_div_nonneg.mpr he.le)).trans_eq ?_
  rw [← Real.rpow_mul hpos.le, one_div, mul_inv_cancel₀ he.ne', Real.rpow_one]

theorem scaleSlope_half_of_ratio (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hm : 0 < m) (hn : 0 < n) (hη : 0 < η)
    (hu : costScale μ p hn ≤ C * ((n : ℝ) / m) ^ (1 - η) * costScale μ p hm)
    {R : ℝ} (hR : 0 < R) (hc : 2 * C ≤ R ^ η) (hr : R ≤ (n : ℝ) / m) :
    scaleSlope μ p hn ≤ scaleSlope μ p hm / 2 := by
  have hn' : 0 < (n : ℝ) := Int.cast_pos.mpr hn
  have hT := hR.trans_le hr
  have hc' := hc.trans (Real.rpow_le_rpow hR.le hr hη.le)
  have hs : C * ((n : ℝ) / m) ^ (1 - η) ≤ ((n : ℝ) / m) / 2 := by
    rw [Real.rpow_sub hT, Real.rpow_one, ← mul_div_assoc,
      div_le_div_iff₀ (Real.rpow_pos_of_pos hT η) (by norm_num : (0 : ℝ) < 2)]
    linarith only [mul_le_mul_of_nonneg_left hc' hT.le]
  rw [scaleSlope, scaleSlope, div_le_iff₀ hn']
  refine (hu.trans (mul_le_mul_of_nonneg_right hs (costScale_pos hμ hp hm).le)).trans_eq ?_
  ring

end LPP.Growth

