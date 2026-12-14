module

public import LPP.GaussianCurvature.Kernel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Bounds on the spatial derivatives after smoothing, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianCurvature

open Support (heatKernel heatKernelX heatKernelXX)

variable {s : ℝ} {H : ℝ → ℝ} {L : ℝ≥0}

private theorem dominated_normal {f : ℝ → ℝ} {A : ℝ} (hm : Measurable f)
    (h : ∀ z, |f z| ≤ (z^2+1)*A) :
    |∫ z, f z ∂gaussianReal 0 1| ≤ 2*A := by
  have hi : Integrable (fun z : ℝ => z^2) (gaussianReal 0 1) :=
    (memLp_id_gaussianReal' 2 (by norm_num)).integrable_sq
  have hh := (hi.add (integrable_const (1:ℝ))).mul_const A
  have hf := hh.mono' hm.aestronglyMeasurable
    (ae_of_all _ fun z => (Real.norm_eq_abs _).le.trans (h z))
  have he : (∫ z : ℝ, z^2 ∂gaussianReal 0 1) = 1 := by
    have hv := variance_eq_integral (μ:=gaussianReal 0 1) (X:=id) aemeasurable_id
    rw [variance_id_gaussianReal] at hv
    simpa only [id_eq,integral_id_gaussianReal,sub_zero,NNReal.coe_one] using hv.symm
  refine abs_integral_le_integral_abs.trans ((integral_mono hf.abs hh h).trans_eq ?_)
  rw [integral_mul_const,integral_add' hi (integrable_const _),he]
  norm_num

theorem bounded_first_le (hs : 0 < s) (hm : Measurable H) (hb : ∀ y, |H y| ≤ L) (p : ℝ) :
    |deriv (smooth s H) p| ≤ 2*L/s := by
  let g (y : ℝ) := ((y-p)/s^2) * H y
  have mg : Measurable g := by unfold g; fun_prop
  have he : deriv (smooth s H) p = smooth s g p := by
    rw [(bounded_first hs hm hb p).deriv,kernel_eq hs mg]
    exact integral_congr_ae (ae_of_all _ fun _ => mul_assoc ..)
  rw [he,smooth,mul_div_assoc]
  refine dominated_normal (mg.comp (by fun_prop)) fun z => ?_
  rw [show g (p+s*z) = z/s * H (p+s*z) by unfold g; field_simp; ring,
    abs_mul,abs_div,abs_of_pos hs]
  have hz : |z| ≤ z^2+1 := abs_le.mpr
    ⟨by linarith only [sq_nonneg (z+1),sq_nonneg z],
      by linarith only [sq_nonneg (z-1),sq_nonneg z]⟩
  exact (mul_le_mul (div_le_div_of_nonneg_right hz hs.le) (hb _) (abs_nonneg _)
    (by positivity)).trans_eq (by ring)

theorem bounded_second_le (hs : 0 < s) (hm : Measurable H) (hb : ∀ y, |H y| ≤ L) (p : ℝ) :
    |deriv (deriv (smooth s H)) p| ≤ 2*L/s^2 := by
  let g (y : ℝ) := ((y-p)^2/(s^2)^2 - 1/s^2) * H y
  have mg : Measurable g := by unfold g; fun_prop
  have he : deriv (deriv (smooth s H)) p = smooth s g p := by
    rw [(bounded_second hs hm hb p).deriv,kernel_eq hs mg]
    exact integral_congr_ae (ae_of_all _ fun _ => mul_assoc ..)
  rw [he,smooth,mul_div_assoc]
  refine dominated_normal (mg.comp (by fun_prop)) fun z => ?_
  rw [show g (p+s*z) = (z^2-1)/s^2 * H (p+s*z) by unfold g; field_simp; ring,
    abs_mul,abs_div,abs_of_nonneg (sq_nonneg s)]
  have hz : |z^2-1| ≤ z^2+1 := by
    exact (abs_sub (z^2) (1:ℝ)).trans_eq (by rw [abs_of_nonneg (sq_nonneg z),abs_one])
  exact (mul_le_mul (div_le_div_of_nonneg_right hz (sq_nonneg s)) (hb _) (abs_nonneg _)
    (by positivity)).trans_eq (by ring)

theorem second_bound (hs : 0 < s) (hl : LipschitzWith L H) (p : ℝ) :
    |deriv (deriv (smooth s H)) p| ≤ 2*L/s := by
  rw [funext (fun z => (first hs hl z).deriv)]
  exact bounded_first_le hs (measurable_deriv _) (deriv_bound hl) p

theorem third_bound (hs : 0 < s) (hl : LipschitzWith L H) (p : ℝ) :
    |deriv (deriv (deriv (smooth s H))) p| ≤ 2*L/s^2 := by
  rw [funext (fun z => (first hs hl z).deriv)]
  exact bounded_second_le hs (measurable_deriv _) (deriv_bound hl) p

theorem second_abs_sub (hs : 0 < s) (hl : LipschitzWith L H) (p q : ℝ) :
    |deriv (deriv (smooth s H)) p - deriv (deriv (smooth s H)) q| ≤
      2*L/s^2 * |p-q| := by
  simp only [← Real.norm_eq_abs]
  refine convex_univ.norm_image_sub_le_of_norm_deriv_le
    (fun z _ => (third hs hl z).differentiableAt) ?_ (mem_univ _) (mem_univ _)
  intro z _
  rw [Real.norm_eq_abs]
  exact third_bound hs hl z

end LPP.GaussianCurvature
