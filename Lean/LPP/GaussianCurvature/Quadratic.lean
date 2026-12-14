module

public import LPP.GaussianCurvature.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Three-point inequality for a positive Gaussian convolution, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianCurvature

open Support (heatKernel heatKernelX heatKernelXX)

variable {s : ℝ} {H : ℝ → ℝ} {L : ℝ≥0}

theorem kernel_product (hs : 0 < s) (p y : ℝ) :
    heatKernel (s^2) p y ^ 2 =
      Real.exp (p^2/s^2) * heatKernel (s^2) 0 y * heatKernel (s^2) (2*p) y := by
  unfold heatKernel
  rw [mul_pow, sq (Real.exp _), ← Real.exp_add,
    show -(y-p)^2 / (2*s^2) + -(y-p)^2 / (2*s^2) =
      p^2/s^2 + -(y-0)^2 / (2*s^2) + -(y-2*p)^2 / (2*s^2) by field_simp; ring,
    Real.exp_add,Real.exp_add]
  ring

private theorem quadratic (hs : 0 < s) (p y t : ℝ) :
    0 ≤ heatKernel (s^2) 0 y * (t*t) + (2 * heatKernel (s^2) p y) * t +
      Real.exp (p^2/s^2) * heatKernel (s^2) (2*p) y := by
  have hk : 0 < heatKernel (s^2) 0 y := by unfold heatKernel; positivity
  refine le_of_mul_le_mul_left ?_ hk
  linarith only [sq_nonneg (heatKernel (s^2) 0 y*t + heatKernel (s^2) p y),
    kernel_product hs p y]

theorem smooth_nonnegative (hs : 0 < s) (hm : Measurable H)
    (h₀ : ∀ᵐ y, 0 ≤ H y) (p : ℝ) : 0 ≤ smooth s H p := by
  rw [kernel_eq hs hm]
  refine integral_nonneg_of_ae ?_
  filter_upwards [h₀] with y hy
  exact mul_nonneg (by unfold heatKernel; positivity) hy

theorem smooth_three (hs : 0 < s) (hm : Measurable H) (h₀ : ∀ᵐ y, 0 ≤ H y)
    {B : ℝ} (hb : ∀ y, |H y| ≤ B) (p : ℝ) :
    (smooth s H p)^2 ≤ Real.exp (p^2/s^2) * smooth s H 0 * smooth s H (2*p) := by
  have hi (q : ℝ) := GaussianMax.integrable_product
    (Support.heatKernel_integrable (sq_pos_of_pos hs) q) hm hb
  have ht (t : ℝ) : 0 ≤ smooth s H 0 * (t*t) + (2 * smooth s H p) * t +
      Real.exp (p^2/s^2) * smooth s H (2*p) := by
    simp only [kernel_eq hs hm,← integral_mul_const,← integral_const_mul]
    rw [← integral_add' ((hi 0).mul_const _) (((hi p).const_mul _).mul_const _),
      ← integral_add (((hi 0).mul_const _).add (((hi p).const_mul _).mul_const _))
        ((hi (2*p)).const_mul _)]
    refine integral_nonneg_of_ae ?_
    filter_upwards [h₀] with y hy
    simp only [Pi.add_apply]
    exact (mul_nonneg (quadratic hs p y t) hy).trans_eq (by ring)
  have h := discrim_le_zero ht
  unfold discrim at h
  linarith only [h]

end LPP.GaussianCurvature
