module
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.CDF
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! The standard normal distribution and the derivatives of its log CDF. -/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set
open scoped Topology NNReal ENNReal

namespace LPP.Support

/-- The standard normal distribution function. -/
abbrev gaussianCdf (x : ℝ) : ℝ := cdf (gaussianReal 0 1) x

/-- The standard normal density. -/
abbrev gaussianDensity (x : ℝ) : ℝ := gaussianPDFReal 0 1 x

/-- The log CDF used in the change of variables in the support estimate. -/
def gaussianLog (x : ℝ) : ℝ := Real.log (gaussianCdf x)

theorem gaussianDensity_pos (x : ℝ) : 0 < gaussianDensity x :=
  gaussianPDFReal_pos _ _ _ one_ne_zero

theorem gaussianDensity_eq (x : ℝ) :
    gaussianDensity x = (Real.sqrt (2 * Real.pi))⁻¹ * Real.exp (-(x ^ 2) / 2) := by
  simp [gaussianDensity, gaussianPDFReal]

theorem hasDerivAt_gaussianDensity (x : ℝ) :
    HasDerivAt gaussianDensity (-x * gaussianDensity x) x := by
  rw [show gaussianDensity = _ from funext gaussianDensity_eq]
  convert! ((((hasDerivAt_id' x).pow 2).neg.div_const 2).exp.const_mul
    (Real.sqrt (2 * Real.pi))⁻¹) using 1
  simp only [Pi.neg_apply, Pi.pow_apply]
  ring

theorem continuous_gaussianDensity : Continuous gaussianDensity :=
  continuous_iff_continuousAt.mpr fun x => (hasDerivAt_gaussianDensity x).continuousAt

theorem gaussianCdf_eq_integral (x : ℝ) :
    gaussianCdf x = ∫ t in Iic x, gaussianDensity t := by
  rw [gaussianCdf, cdf_eq_real, measureReal_def, gaussianReal_apply_eq_integral _ one_ne_zero,
    ENNReal.toReal_ofReal (integral_nonneg (gaussianPDFReal_nonneg _ _))]

theorem hasDerivAt_gaussianCdf (x : ℝ) :
    HasDerivAt gaussianCdf (gaussianDensity x) x := by
  have h : gaussianCdf = fun y => (∫ t in (0 : ℝ)..y, gaussianDensity t) + gaussianCdf 0 := by
    funext y
    rw [gaussianCdf_eq_integral, gaussianCdf_eq_integral, ← sub_eq_iff_eq_add]
    exact intervalIntegral.integral_Iic_sub_Iic
      (integrable_gaussianPDFReal _ _).integrableOn (integrable_gaussianPDFReal _ _).integrableOn
  rw [h]
  exact (continuous_gaussianDensity.integral_hasStrictDerivAt 0 x).hasDerivAt.add_const _

theorem continuous_gaussianCdf : Continuous gaussianCdf :=
  continuous_iff_continuousAt.mpr fun x => (hasDerivAt_gaussianCdf x).continuousAt

theorem strictMono_gaussianCdf : StrictMono gaussianCdf :=
  strictMono_of_deriv_pos fun x => by
    rw [(hasDerivAt_gaussianCdf x).deriv]
    exact gaussianDensity_pos x

theorem gaussianCdf_pos (x : ℝ) : 0 < gaussianCdf x :=
  lt_of_le_of_lt (cdf_nonneg _ (x - 1)) (strictMono_gaussianCdf (by linarith))

theorem gaussianCdf_lt_one (x : ℝ) : gaussianCdf x < 1 :=
  lt_of_lt_of_le (strictMono_gaussianCdf (show x < x + 1 by linarith)) (cdf_le_one _ _)

theorem gaussianLog_neg (x : ℝ) : gaussianLog x < 0 :=
  Real.log_neg (gaussianCdf_pos x) (gaussianCdf_lt_one x)

theorem hasDerivAt_gaussianLog (x : ℝ) :
    HasDerivAt gaussianLog (gaussianDensity x / gaussianCdf x) x :=
  (hasDerivAt_gaussianCdf x).log (gaussianCdf_pos x).ne'

theorem differentiable_gaussianLog : Differentiable ℝ gaussianLog :=
  fun x => (hasDerivAt_gaussianLog x).differentiableAt

theorem deriv_gaussianLog (x : ℝ) :
    deriv gaussianLog x = gaussianDensity x / gaussianCdf x :=
  (hasDerivAt_gaussianLog x).deriv

theorem deriv_gaussianLog_pos (x : ℝ) : 0 < deriv gaussianLog x := by
  rw [deriv_gaussianLog]
  exact div_pos (gaussianDensity_pos x) (gaussianCdf_pos x)

theorem strictMono_gaussianLog : StrictMono gaussianLog :=
  strictMono_of_deriv_pos deriv_gaussianLog_pos

theorem hasDerivAt_deriv_gaussianLog (x : ℝ) :
    HasDerivAt (deriv gaussianLog) (-(deriv gaussianLog x * (x + deriv gaussianLog x))) x := by
  rw [show deriv gaussianLog = _ from funext deriv_gaussianLog]
  convert! (hasDerivAt_gaussianDensity x).div (hasDerivAt_gaussianCdf x)
    (gaussianCdf_pos x).ne' using 1
  field_simp [(gaussianCdf_pos x).ne']
  ring

theorem differentiable_deriv_gaussianLog : Differentiable ℝ (deriv gaussianLog) :=
  fun x => (hasDerivAt_deriv_gaussianLog x).differentiableAt

theorem deriv_deriv_gaussianLog (x : ℝ) :
    deriv (deriv gaussianLog) x = -(deriv gaussianLog x * (x + deriv gaussianLog x)) :=
  (hasDerivAt_deriv_gaussianLog x).deriv

end LPP.Support

