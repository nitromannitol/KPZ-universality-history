module

public import LPP.Density.WeightBasic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Function.AEEqOfLIntegral

/-! # The right-derivative density represents the original weight law, p. 60 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.Density

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)

include hμ

theorem f₀_eq_of_hasDerivAt {x y : ℝ} (hx : x ∈ Ioo (0:ℝ) 1)
    (hd : HasDerivAt (cdf μ) y x) : f₀ μ x = y := by
  have hp := (hμ.cdf_mem_Ioo hx).1
  have he : g₀ μ x = y / cdf μ x :=
    (hd.log hp.ne').hasDerivWithinAt.derivWithin (uniqueDiffWithinAt_Ioi _)
  rw [f₀_eq hx, he, mul_div_cancel₀ _ hp.ne']

private theorem hasDerivAt_cdf_outside {x : ℝ} (hx : x ∉ Icc (0:ℝ) 1) :
    HasDerivAt (cdf μ) 0 x := by
  rcases lt_or_ge x 0 with hx₀ | hx₀
  · refine (hasDerivAt_const x (0:ℝ)).congr_of_eventuallyEq ?_
    filter_upwards [gt_mem_nhds hx₀] with y hy
    exact le_antisymm ((monotone_cdf μ hy.le).trans_eq hμ.cdf_zero) (cdf_nonneg μ y)
  · have hx₁ : 1 < x := lt_of_not_ge fun h => hx ⟨hx₀, h⟩
    refine (hasDerivAt_const x (1:ℝ)).congr_of_eventuallyEq ?_
    filter_upwards [lt_mem_nhds hx₁] with y hy
    exact le_antisymm (cdf_le_one μ y) (hμ.cdf_one.symm.trans_le (monotone_cdf μ hy.le))

/-- The choice at the endpoints is immaterial to Lebesgue integration. -/
theorem f₀_ae_eq_steinDensity : f₀ μ =ᵐ[volume] hμ.steinDensity := by
  filter_upwards [hμ.ae_hasDerivAt_cdf, volume.ae_ne (0:ℝ), volume.ae_ne (1:ℝ)] with x hd h0 h1
  by_cases hx : x ∈ Ioo (0:ℝ) 1
  · exact f₀_eq_of_hasDerivAt hμ hx hd
  have hx' : x ∉ Icc (0:ℝ) 1 :=
    fun h => hx ⟨lt_of_le_of_ne h.1 h0.symm, lt_of_le_of_ne h.2 h1⟩
  exact (f₀_zero hx).trans ((hasDerivAt_cdf_outside hμ hx').unique hd)

theorem withDensity_f₀ :
    μ = volume.withDensity (fun x => ENNReal.ofReal (f₀ μ x)) := by
  refine hμ.withDensity_steinDensity.trans (withDensity_congr_ae ?_)
  exact (f₀_ae_eq_steinDensity hμ).symm.mono fun _ he => congrArg ENNReal.ofReal he

/-- Equality with any measurable nonnegative density for the same law. -/
theorem f₀_ae_eq {f : ℝ → ℝ} (hf : Measurable f) (hn : ∀ x, 0 ≤ f x)
    (he : μ = volume.withDensity (fun x => ENNReal.ofReal (f x))) :
    f₀ μ =ᵐ[volume] f := by
  have h := (withDensity_eq_iff_of_sigmaFinite
    (measurable_f₀ μ).ennreal_ofReal.aemeasurable hf.ennreal_ofReal.aemeasurable).mp
    ((withDensity_f₀ hμ).symm.trans he)
  filter_upwards [h] with x hx
  simpa only [ENNReal.toReal_ofReal (f₀_nonneg hμ x), ENNReal.toReal_ofReal (hn x)] using
    congrArg ENNReal.toReal hx

theorem integrable_f₀ : Integrable (f₀ μ) volume :=
  hμ.integrable_steinDensity.congr (f₀_ae_eq_steinDensity hμ).symm

theorem memLp_f₀ : ∃ η : ℝ, 0 < η ∧ MemLp (f₀ μ) (ENNReal.ofReal (1+η)) volume := by
  obtain ⟨η, hη, _, _, _, hm⟩ := hμ.density.choose_spec
  exact ⟨η, hη, (memLp_congr_ae (f₀_ae_eq_steinDensity hμ)).mpr hm⟩

theorem integral_f₀ (g : ℝ → ℝ) :
    (∫ x, g x ∂μ) = ∫ x, f₀ μ x * g x := by
  rw [hμ.integral_steinDensity]
  exact integral_congr_ae ((f₀_ae_eq_steinDensity hμ).symm.mul (ae_eq_refl _))

theorem integral_f₀_eq_one : (∫ x, f₀ μ x) = 1 := by
  simpa using (integral_f₀ hμ (fun _ => 1)).symm

theorem cdf_eq_integral_f₀ (x : ℝ) : cdf μ x = ∫ t in Iic x, f₀ μ t := by
  rw [hμ.cdf_eq_integral_steinDensity]
  exact integral_congr_ae (ae_restrict_of_ae (f₀_ae_eq_steinDensity hμ).symm)

theorem intervalIntegral_f₀ (u v : ℝ) :
    (∫ t in u..v, f₀ μ t) = cdf μ v - cdf μ u := by
  rw [← intervalIntegral.integral_Iic_sub_Iic (integrable_f₀ hμ).integrableOn
    (integrable_f₀ hμ).integrableOn, ← cdf_eq_integral_f₀ hμ, ← cdf_eq_integral_f₀ hμ]

/-- Integrating over a possible addition gives the distribution-function
difference in the two marked coordinates. -/
theorem integral_f₀_shift (w B : ℝ) :
    (∫ α in (0:ℝ)..B, f₀ μ (w-α)) = cdf μ w - cdf μ (w-B) := by
  rw [intervalIntegral.integral_comp_sub_left, sub_zero, intervalIntegral_f₀ hμ]

theorem integral_Icc_f₀_shift (w : ℝ) {B : ℝ} (hB : 0 ≤ B) :
    (∫ α in Icc (0:ℝ) B, f₀ μ (w-α)) = cdf μ w - cdf μ (w-B) := by
  rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hB, integral_f₀_shift hμ]

end LPP.Density
