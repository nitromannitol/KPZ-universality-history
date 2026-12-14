module

public import LPP.GaussianCurvature.Kernel
public import LPP.GaussianCurvature.Quadratic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Limit through positive difference quotients of the first derivative, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianCurvature

open Support (heatKernel heatKernelX heatKernelXX)

variable {s : ℝ} {H : ℝ → ℝ} {L : ℝ≥0}

def step (H : ℝ → ℝ) (h y : ℝ) : ℝ := h⁻¹ * (deriv H (y+h) - deriv H y)

theorem measurable_step (H : ℝ → ℝ) (h : ℝ) : Measurable (step H h) := by
  unfold step
  exact measurable_const.mul (((measurable_deriv H).comp (by fun_prop)).sub (measurable_deriv H))

theorem step_bound (hl : LipschitzWith L H) (h y : ℝ) :
    |step H h y| ≤ |h⁻¹| * ((L:ℝ) + L) := by
  rw [step,abs_mul]
  exact mul_le_mul_of_nonneg_left ((abs_sub _ _).trans
    (add_le_add (deriv_bound hl _) (deriv_bound hl _))) (abs_nonneg _)

theorem step_nonneg (hc : ConvexOn ℝ univ H) (hl : LipschitzWith L H)
    {h : ℝ} (hh : 0 < h) : ∀ᵐ y, 0 ≤ step H h y := by
  filter_upwards [hl.ae_differentiableAt_real,
    (measurePreserving_add_right volume h).quasiMeasurePreserving.ae
      hl.ae_differentiableAt_real] with y hy hz
  have hyh : y < y+h := lt_add_of_pos_right y hh
  exact mul_nonneg (inv_nonneg.mpr hh.le) (sub_nonneg.mpr
    ((hc.deriv_le_slope (mem_univ _) (mem_univ _) hyh hy).trans
      (hc.slope_le_deriv (mem_univ _) (mem_univ _) hyh hz)))

theorem step_limit (hs : 0 < s) (hl : LipschitzWith L H) (p : ℝ) :
    Tendsto (fun h => smooth s (step H h) p) (𝓝[>] 0)
      (𝓝 (deriv (deriv (smooth s H)) p)) := by
  have he (h : ℝ) : smooth s (step H h) p =
      h⁻¹ * (deriv (smooth s H) (p+h) - deriv (smooth s H) p) := by
    rw [(first hs hl _).deriv,(first hs hl _).deriv]
    have hi (w : ℝ) : Integrable (fun z => deriv H (w+s*z)) (gaussianReal 0 1) :=
      Integrable.of_bound ((measurable_deriv H).comp (by fun_prop)).aestronglyMeasurable
        (L:ℝ) (ae_of_all _ fun z => norm_deriv_le_of_lipschitz hl)
    unfold smooth step
    rw [integral_const_mul,← integral_sub (hi _) (hi _)]
    congr 1
    exact integral_congr_ae (ae_of_all _ fun z => by simp only [add_right_comm p (s*z) h])
  simp_rw [he]
  exact (second hs hl p).tendsto_slope_zero_right

theorem second_nonneg (hs : 0 < s) (hc : ConvexOn ℝ univ H) (hl : LipschitzWith L H)
    (p : ℝ) : 0 ≤ deriv (deriv (smooth s H)) p := by
  refine ge_of_tendsto (step_limit hs hl p) ?_
  filter_upwards [self_mem_nhdsWithin] with h hh
  exact smooth_nonnegative hs (measurable_step H h) (step_nonneg hc hl hh) p

theorem three (hs : 0 < s) (hc : ConvexOn ℝ univ H) (hl : LipschitzWith L H)
    (p : ℝ) :
    (deriv (deriv (smooth s H)) p)^2 ≤ Real.exp (p^2/s^2) *
      deriv (deriv (smooth s H)) 0 * deriv (deriv (smooth s H)) (2*p) := by
  refine le_of_tendsto_of_tendsto ((step_limit hs hl p).pow 2)
    ((tendsto_const_nhds.mul (step_limit hs hl 0)).mul (step_limit hs hl (2*p))) ?_
  filter_upwards [self_mem_nhdsWithin] with h hh
  exact smooth_three hs (measurable_step H h) (step_nonneg hc hl hh) (step_bound hl h) p

end LPP.GaussianCurvature
