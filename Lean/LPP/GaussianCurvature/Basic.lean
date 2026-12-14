module

public import LPP.Support.Heat
public import LPP.GaussianMax.Scalar
public import Mathlib.Analysis.BoundedVariation
public import Mathlib.Analysis.Convex.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # First derivative of a Gaussian average of Lipschitz data, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianCurvature

open Support (heatKernel heatKernelX heatKernelXX)

variable {s : ℝ} {H : ℝ → ℝ} {L : ℝ≥0}

def smooth (s : ℝ) (H : ℝ → ℝ) (p : ℝ) : ℝ :=
  ∫ z, H (p+s*z) ∂gaussianReal 0 1

theorem affine_law (hs : 0 < s) (p : ℝ) :
    (gaussianReal 0 1).map (fun z => p+s*z) = gaussianReal p ⟨s^2,sq_nonneg _⟩ := by
  simpa only [Real.sqrt_sq hs.le] using Support.heat_map_gaussian (sq_nonneg s) p

theorem kernel_eq (hs : 0 < s) (hm : Measurable H) (p : ℝ) :
    smooth s H p = ∫ y, heatKernel (s^2) p y * H y := by
  rw [smooth,← integral_map_of_stronglyMeasurable
      (φ := fun z : ℝ => p+s*z) (by fun_prop) hm.stronglyMeasurable,
    affine_law hs,integral_gaussianReal_eq_integral_smul (ne_of_gt
      (show 0 < (⟨s^2,sq_nonneg _⟩ : ℝ≥0) from sq_pos_of_pos hs))]
  rfl

theorem affine_quasi (hs : 0 < s) (p : ℝ) :
    QuasiMeasurePreserving (fun z => p+s*z) (gaussianReal 0 1) volume := by
  refine ⟨by fun_prop,?_⟩
  rw [affine_law hs]
  exact gaussianReal_absolutelyContinuous _ (ne_of_gt (sq_pos_of_pos hs))

theorem deriv_bound (hl : LipschitzWith L H) (x : ℝ) : |deriv H x| ≤ L := by
  rw [← Real.norm_eq_abs]
  exact norm_deriv_le_of_lipschitz hl

theorem integrable_affine (hl : LipschitzWith L H) (s p : ℝ) :
    Integrable (fun z => H (p+s*z)) (gaussianReal 0 1) := by
  refine ((GaussianMax.integrable_normal.abs.const_mul ((L:ℝ)*|s|)).add
    (integrable_const |H p|)).mono' (hl.continuous.measurable.comp (by fun_prop)).aestronglyMeasurable
    (ae_of_all _ fun z => ?_)
  rw [Real.norm_eq_abs]
  have h := hl.dist_le_mul (p+s*z) p
  rw [Real.dist_eq,Real.dist_eq,add_sub_cancel_left,abs_mul,← mul_assoc] at h
  have hh := abs_add_le (H (p+s*z)-H p) (H p)
  rw [sub_add_cancel] at hh
  exact hh.trans (add_le_add h le_rfl)

theorem first (hs : 0 < s) (hl : LipschitzWith L H) (p : ℝ) :
    HasDerivAt (smooth s H) (smooth s (deriv H) p) p := by
  refine (hasDerivAt_integral_of_dominated_loc_of_lip
    (F:=fun q z => H (q+s*z)) (F':=fun z => deriv H (p+s*z)) (x₀:=p)
    (bound:=fun _ => (L:ℝ)) univ_mem
    (Eventually.of_forall (fun q => (integrable_affine hl s q).aestronglyMeasurable))
    (integrable_affine hl s p) ((measurable_deriv H).comp (by fun_prop)).aestronglyMeasurable
    ?_ (integrable_const _) ?_).2
  · refine ae_of_all _ fun z => LipschitzWith.lipschitzOnWith ?_
    refine LipschitzWith.of_dist_le_mul fun x y => ?_
    rw [Real.coe_nnabs,abs_of_nonneg L.coe_nonneg]
    exact (hl.dist_le_mul _ _).trans_eq (by rw [dist_add_right])
  filter_upwards [(affine_quasi hs p).ae hl.ae_differentiableAt_real] with z hz
  simpa only [Function.comp_def,mul_one] using!
    (hz.hasDerivAt.comp p ((hasDerivAt_id' p).add_const (s*z)))

end LPP.GaussianCurvature
