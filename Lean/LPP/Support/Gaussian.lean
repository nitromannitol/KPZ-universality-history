module
public import LPP.Support.GaussianCurvature
public import LPP.Support.GaussianTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The log CDF curvature bound on a left half-line used in the support estimate. -/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped Topology NNReal ENNReal

namespace LPP.Support

theorem gaussianTail_le_neg_log (x : ℝ) : 1 - gaussianCdf x ≤ -gaussianLog x := by
  unfold gaussianLog
  linarith only [Real.log_le_sub_one_of_pos (gaussianCdf_pos x)]

/-- At small CDF values we use the global curvature bound. At larger values
the density estimate controls the logarithmic derivative by the upper tail. -/
theorem gaussianLog_second_le_bound {x R : ℝ} (hR : 1 ≤ R) (hx : x ≤ R) :
    12 * (1 + R ^ 2) * gaussianLog x ≤ deriv (deriv gaussianLog) x := by
  have ht := gaussianTail_le_neg_log x
  have hR0 : 0 ≤ R := by linarith
  rcases le_total (gaussianCdf x) (1/2) with h | h
  · refine le_trans ?_ (gaussianLog_second_lower x)
    have hneg : gaussianLog x ≤ -(1 / 2) := by linarith
    refine le_trans (mul_le_mul_of_nonneg_left hneg (by positivity : 0 ≤ 12 * (1 + R ^ 2))) ?_
    nlinarith [sq_nonneg R]
  have hd : deriv gaussianLog x ≤ 2 * (1 + R) * (1 - gaussianCdf x) := by
    calc
      deriv gaussianLog x ≤ 2 * gaussianDensity x := by
        rw [deriv_gaussianLog, div_le_iff₀ (gaussianCdf_pos x)]
        nlinarith only [mul_le_mul_of_nonneg_left h (gaussianDensity_pos x).le]
      _ ≤ 2 * (1 + R) * (1 - gaussianCdf x) := by
        rw [mul_assoc]
        exact mul_le_mul_of_nonneg_left (gaussianDensity_le_tail_of_le hR0 hx) (by norm_num)
  have hd' : x + deriv gaussianLog x ≤ 3 * (1 + R) := by
    have hdc := hd.trans (mul_le_mul_of_nonneg_left
      (sub_le_self 1 (gaussianCdf_pos x).le) (by positivity))
    linarith
  have hupper : deriv gaussianLog x * (x + deriv gaussianLog x) ≤
      12 * (1 + R ^ 2) * (-gaussianLog x) := by
    calc
      _ ≤ deriv gaussianLog x * (3 * (1 + R)) :=
        mul_le_mul_of_nonneg_left hd' (deriv_gaussianLog_pos x).le
      _ ≤ 2 * (1 + R) * (-gaussianLog x) * (3 * (1 + R)) := by
        exact mul_le_mul_of_nonneg_right
          (hd.trans (mul_le_mul_of_nonneg_left ht (by positivity))) (by positivity)
      _ = 6 * (1 + R) ^ 2 * (-gaussianLog x) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (by nlinarith [sq_nonneg (R - 1)])
          (neg_nonneg.mpr (gaussianLog_neg x).le)
  rw [deriv_deriv_gaussianLog]
  linarith only [hupper]

end LPP.Support

