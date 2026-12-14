module

public import LPP.BrownianSupport.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Covariance of a Brownian increment with the full curve -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianSupport

open Evolution TwoSided

variable {W : ProbabilityMeasure Curve} {f g : Curve} {a b ε δ : ℝ}

open scoped NNReal

theorem clip_eq (hab : a ≤ b) (x : ℝ) :
    2 * clip a b x = a + b + |x-a| - |x-b| := by
  unfold clip
  rcases le_total x a with h|h
  · rw [max_eq_left h,min_eq_right hab,abs_of_nonpos (sub_nonpos.mpr h),
      abs_of_nonpos (sub_nonpos.mpr (h.trans hab))]
    ring
  rw [max_eq_right h,abs_of_nonneg (sub_nonneg.mpr h)]
  rcases le_total x b with h|h
  · rw [min_eq_right h,abs_of_nonpos (sub_nonpos.mpr h)]
    ring
  rw [min_eq_left h,abs_of_nonneg (sub_nonneg.mpr h)]
  ring

theorem cov_eval (hW : IsBrownian W) (x y : ℝ) :
    2 * cov[fun w => w x, fun w => w y; (W : Measure Curve)] = |x| + |y| - |x-y| := by
  have hv := variance_fun_sub (hW.eval_law x).hasGaussianLaw.memLp_two
    (hW.eval_law y).hasGaussianLaw.memLp_two
  rw [(hW.increments y x).variance_eq,(hW.eval_law x).variance_eq,
    (hW.eval_law y).variance_eq] at hv
  simp only [variance_id_gaussianReal,coe_nnNorm,Real.norm_eq_abs] at hv
  linarith

theorem cov_increment (hW : IsBrownian W) (hab : a ≤ b) (x : ℝ) :
    cov[increment a b, fun w => w x; (W : Measure Curve)] = ramp a b x := by
  unfold increment
  rw [covariance_fun_sub_left (hW.eval_law b).hasGaussianLaw.memLp_two
    (hW.eval_law a).hasGaussianLaw.memLp_two (hW.eval_law x).hasGaussianLaw.memLp_two,
    ramp_apply]
  have hh := clip_eq hab 0
  rw [zero_sub,zero_sub,abs_neg,abs_neg] at hh
  have ht := clip_eq hab x
  rw [abs_sub_comm x a,abs_sub_comm x b] at ht
  linarith [cov_eval hW b x,cov_eval hW a x]

theorem cov_residual (hW : IsBrownian W) (hab : a < b) (x : ℝ) :
    cov[increment a b, fun w => residual a b w x; (W : Measure Curve)] = 0 := by
  have hl : HasLaw (increment a b) (gaussianReal 0 ‖b-a‖₊) (W : Measure Curve) :=
    hW.increments a b
  have hi := hl.hasGaussianLaw.memLp_two
  change cov[increment a b, fun w => w x - (ramp a b x / (b-a)) * increment a b w;
    (W : Measure Curve)] = 0
  rw [covariance_fun_sub_right hi (hW.eval_law x).hasGaussianLaw.memLp_two
    (hi.const_mul _),cov_increment hW hab.le,covariance_const_mul_right,
    covariance_self hl.aemeasurable,hl.variance_eq,variance_id_gaussianReal,
    coe_nnNorm,Real.norm_eq_abs,abs_of_pos (sub_pos.mpr hab),
    div_mul_cancel₀ _ (sub_ne_zero.mpr hab.ne'),sub_self]

end LPP.BrownianSupport
