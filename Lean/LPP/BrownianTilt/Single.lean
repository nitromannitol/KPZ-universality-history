module

public import LPP.BrownianTilt.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A single constant slope change on a finite interval -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianTilt

open Evolution TwoSided BrownianSupport

open scoped NNReal

variable {W : ProbabilityMeasure Curve} {a b : ℝ}

private theorem pdf_shift {v : ℝ≥0} (hv : v ≠ 0) (q x : ℝ) :
    gaussianPDF (q*v) v x = gaussianPDF 0 v x * weight q v x := by
  have ht : (v : ℝ) ≠ 0 := by exact_mod_cast hv
  rw [gaussianPDF,gaussianPDF,weight,← ENNReal.ofReal_mul (gaussianPDFReal_nonneg ..),
    gaussianPDFReal,gaussianPDFReal,mul_assoc _ (Real.exp _),← Real.exp_add]
  have he : -(x - q * v) ^ 2 / (2 * (v:ℝ)) =
      -(x - 0) ^ 2 / (2 * (v:ℝ)) + (q*x - q^2*v/2) := by
    field_simp
    ring
  rw [he]

theorem scalar {v : ℝ≥0} (hv : v ≠ 0) :
    Tilt (gaussianReal 0 v) (fun q x => x + q*v) (fun x => x) v where
  act _ := by fun_prop
  score := measurable_id
  law q F hF := by
    rw [← lintegral_map hF (show Measurable (fun x : ℝ => x + q*v) by fun_prop),
      gaussianReal_map_add_const,zero_add,gaussianReal_of_var_ne_zero _ hv,
      gaussianReal_of_var_ne_zero _ hv,lintegral_withDensity_eq_lintegral_mul _
        (measurable_gaussianPDF ..) hF,
      lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF ..)
        (g:=fun x => weight q v x * F x) ((measurable_weight ..).mul hF)]
    simp only [Pi.mul_apply,pdf_shift hv,mul_assoc]

def move (g : Curve) (q : ℝ) (w : Curve) := w + q • g

theorem single (hW : IsBrownian W) (hab : a ≤ b) :
    Tilt (W : Measure Curve) (move (ramp a b)) (increment a b) (b-a) := by
  rcases hab.eq_or_lt with he|hab
  · subst b
    have hg : ramp a a = 0 := by
      ext x
      simp [clip]
    have hm : move (ramp a a) = (fun _ w => w) := by funext q w; simp [hg,move]
    have hi : increment a a = (fun _ => 0) := by funext w; simp [increment]
    rw [hm,hi,sub_self]
    exact Tilt.id _
  refine ⟨fun q => by unfold move; fun_prop,(continuous_increment a b).measurable,?_⟩
  intro q F hF
  have hd : ‖b-a‖₊ ≠ 0 := nnNorm_ne_zero_iff.mpr (sub_ne_zero.mpr hab.ne')
  have hl := ((scalar hd).left ((W : Measure Curve).map (residual a b))).law q
    (fun z => F (BrownianSupport.join a b z)) (hF.comp (continuous_join _ _).measurable)
  have hj : Measurable (fun w => (increment a b w,residual a b w)) := by fun_prop
  have he (w : Curve) : BrownianSupport.join a b (increment a b w,residual a b w) = w := by
    simpa only [zero_mul,add_zero,zero_smul] using join_shift hab 0 w
  rw [← joint_law hW hab,lintegral_map (by fun_prop) hj,lintegral_map (by fun_prop) hj] at hl
  simpa only [coe_nnNorm,Real.norm_eq_abs,abs_of_pos (sub_pos.mpr hab),join_shift hab,
    he,move] using hl

end LPP.BrownianTilt
