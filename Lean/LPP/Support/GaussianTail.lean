module
public import LPP.Support.GaussianBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! A lower bound for the upper tail of the standard normal distribution. -/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped Topology NNReal ENNReal

namespace LPP.Support

theorem gaussianDensity_le_at_zero (x : ℝ) : gaussianDensity x ≤ gaussianDensity 0 := by
  rw [gaussianDensity_eq, gaussianDensity_eq]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact Real.exp_le_exp.mpr (by nlinarith [sq_nonneg x])

/-- A Mills ratio bound from the decreasing difference between the upper tail
and the density divided by one plus the argument. -/
theorem gaussianDensity_le_tail {x : ℝ} (hx : 0 ≤ x) :
    gaussianDensity x ≤ (1 + x) * (1 - gaussianCdf x) := by
  let F (t : ℝ) := 1 - gaussianCdf t - gaussianDensity t / (1 + t)
  have hder (t : ℝ) (ht : t ∈ Ici 0) :
      HasDerivAt F (-(t * gaussianDensity t) / (1 + t) ^ 2) t := by
    have hden : 1 + t ≠ 0 := (add_pos_of_pos_of_nonneg zero_lt_one ht).ne'
    convert! ((hasDerivAt_gaussianCdf t).const_sub 1).sub
      ((hasDerivAt_gaussianDensity t).div ((hasDerivAt_id' t).const_add 1) hden) using 1
    field_simp
    ring
  have hanti : AntitoneOn F (Ici 0) :=
    antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici 0)
      (fun t ht => (hder t ht).continuousAt.continuousWithinAt)
      (fun t ht => (hder t (interior_subset ht)).hasDerivWithinAt) fun t ht =>
        div_nonpos_of_nonpos_of_nonneg
          (neg_nonpos.mpr (mul_nonneg (interior_subset ht) (gaussianDensity_pos t).le))
          (sq_nonneg _)
  have hlim : Tendsto (fun t : ℝ => -gaussianDensity 0 / (1 + t)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ 1 tendsto_id)
  have hxF : 0 ≤ F x := by
    apply le_of_tendsto hlim
    filter_upwards [eventually_ge_atTop x] with t ht
    have ht0 := hx.trans ht
    refine le_trans ?_ (hanti hx ht0 ht)
    have hm := div_le_div_of_nonneg_right (gaussianDensity_le_at_zero t)
      (show 0 ≤ 1 + t by linarith)
    unfold F
    rw [neg_div]
    linarith [gaussianCdf_lt_one t]
  rw [mul_comm]
  exact (div_le_iff₀ (by linarith : 0 < 1 + x)).mp (sub_nonneg.mp hxF)

theorem gaussianDensity_le_tail_of_le {x R : ℝ} (hR : 0 ≤ R) (hx : x ≤ R) :
    gaussianDensity x ≤ (1 + R) * (1 - gaussianCdf x) := by
  rcases le_total 0 x with h | h
  · exact (gaussianDensity_le_tail h).trans (mul_le_mul_of_nonneg_right
      (by linarith) (sub_nonneg.mpr (gaussianCdf_lt_one x).le))
  · refine (gaussianDensity_le_at_zero x).trans ((gaussianDensity_le_tail le_rfl).trans ?_)
    exact mul_le_mul (by linarith) (sub_le_sub_left (strictMono_gaussianCdf.monotone h) 1)
      (sub_nonneg.mpr (gaussianCdf_lt_one 0).le) (by linarith)

end LPP.Support

