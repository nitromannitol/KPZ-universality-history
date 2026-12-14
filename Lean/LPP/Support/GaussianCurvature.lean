module
public import LPP.Support.GaussianBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The second derivative of the log normal CDF lies in the interval [-1, 0]. -/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped Topology NNReal ENNReal

namespace LPP.Support

/-- A primitive of the density multiplied by a translated square. -/
private theorem gaussian_square_nonneg (x c : ℝ) :
    0 ≤ (1 + c ^ 2) * gaussianCdf x - (x + 2 * c) * gaussianDensity x := by
  let F (t : ℝ) := (1 + c ^ 2) * gaussianCdf t - (t + 2 * c) * gaussianDensity t
  have hder (t : ℝ) : HasDerivAt F ((t + c) ^ 2 * gaussianDensity t) t := by
    convert! ((hasDerivAt_gaussianCdf t).const_mul (1 + c ^ 2)).sub
      (((hasDerivAt_id' t).add_const (2 * c)).mul (hasDerivAt_gaussianDensity t)) using 1
    ring
  have hmono : Monotone F :=
    monotone_of_hasDerivAt_nonneg hder fun t =>
      mul_nonneg (sq_nonneg _) (gaussianDensity_pos t).le
  let y := min x (-2 * c)
  have hy : y ≤ -2 * c := min_le_right _ _
  refine le_trans ?_ (hmono (show y ≤ x from min_le_left _ _))
  unfold F
  exact sub_nonneg.mpr ((mul_nonpos_of_nonpos_of_nonneg
    (show y + 2 * c ≤ 0 by linarith) (gaussianDensity_pos y).le).trans
    (mul_nonneg (by positivity) (gaussianCdf_pos y).le))

theorem gaussianLog_second_lower (x : ℝ) : -1 ≤ deriv (deriv gaussianLog) x := by
  have h := gaussian_square_nonneg x (deriv gaussianLog x)
  have hden : gaussianDensity x = deriv gaussianLog x * gaussianCdf x := by
    rw [deriv_gaussianLog, div_mul_cancel₀ _ (gaussianCdf_pos x).ne']
  rw [hden] at h
  rw [deriv_deriv_gaussianLog]
  apply le_of_mul_le_mul_right _ (gaussianCdf_pos x)
  linarith only [h]

theorem gaussianLog_add_deriv_nonneg (x : ℝ) : 0 ≤ x + deriv gaussianLog x := by
  let F (t : ℝ) := gaussianDensity t + x * gaussianCdf t
  have hder (t : ℝ) : HasDerivAt F ((x - t) * gaussianDensity t) t := by
    convert! (hasDerivAt_gaussianDensity t).add
      ((hasDerivAt_gaussianCdf t).const_mul x) using 1
    ring
  have hmono : MonotoneOn F (Iic x) :=
    monotoneOn_of_hasDerivWithinAt_nonneg (convex_Iic x)
      (fun t _ => (hder t).continuousAt.continuousWithinAt)
      (fun t _ => (hder t).hasDerivWithinAt) fun t ht =>
        mul_nonneg (sub_nonneg.mpr (interior_subset ht)) (gaussianDensity_pos t).le
  have hlim : Tendsto (fun t => x * gaussianCdf t) atBot (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_cdf_atBot (gaussianReal 0 1)).const_mul x
  have hF : 0 ≤ F x := by
    apply le_of_tendsto hlim
    filter_upwards [eventually_le_atBot x] with t ht
    exact le_trans (le_add_of_nonneg_left (gaussianDensity_pos t).le)
      (hmono ht le_rfl ht)
  unfold F at hF
  rw [deriv_gaussianLog, ← neg_le_iff_add_nonneg, ← neg_div, div_le_iff₀ (gaussianCdf_pos x)]
  linarith

theorem gaussianLog_second_nonpos (x : ℝ) : deriv (deriv gaussianLog) x ≤ 0 := by
  rw [deriv_deriv_gaussianLog]
  exact neg_nonpos.mpr (mul_nonneg (deriv_gaussianLog_pos x).le
    (gaussianLog_add_deriv_nonneg x))

end LPP.Support

