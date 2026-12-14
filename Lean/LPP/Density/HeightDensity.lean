module

public import LPP.Density.WeightLaw
public import LPP.Density.Triangular
public import Mathlib.MeasureTheory.Integral.Pi

/-! # The density in height coordinates, p. 60 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*} [Fintype ι]

theorem iid_density (hμ : ConditionB μ) (ι : Type*) [Fintype ι] :
    Measure.pi (fun _ : ι => μ) =
      volume.withDensity (fun w : ι → ℝ => ENNReal.ofReal (∏ i, f₀ μ (w i))) := by
  apply Measure.pi_eq
  intro s hs
  rw [withDensity_apply _ (MeasurableSet.univ_pi hs), volume_pi, Measure.restrict_pi_pi]
  have hi (i : ι) : Integrable (f₀ μ) (volume.restrict (s i)) := (integrable_f₀ hμ).integrableOn
  have hp := Integrable.fintype_prod (f := fun _ => f₀ μ) hi
  rw [← ofReal_integral_eq_lintegral_ofReal hp
    (.of_forall fun _ => Finset.prod_nonneg fun _ _ => f₀_nonneg hμ _),
    integral_fintype_prod_eq_prod (fun _ => f₀ μ),
    ENNReal.ofReal_prod_of_nonneg (fun _ _ => integral_nonneg fun _ => f₀_nonneg hμ _)]
  refine Finset.prod_congr rfl fun i _ => ?_
  conv_rhs => rw [withDensity_f₀ hμ, withDensity_apply _ (hs i)]
  exact ofReal_integral_eq_lintegral_ofReal (hi i) (.of_forall fun _ => f₀_nonneg hμ _)

theorem density_under_equiv {X : Type*} [MeasurableSpace X] {ρ : Measure X}
    (e : X ≃ᵐ X) (he : MeasurePreserving e ρ ρ)
    {f : X → ℝ≥0∞} (hf : Measurable f) :
    (ρ.withDensity f).map e = ρ.withDensity (fun y => f (e.symm y)) := by
  ext s hs
  rw [Measure.map_apply e.measurable hs, withDensity_apply _ (hs.preimage e.measurable),
    withDensity_apply _ hs, ← lintegral_indicator hs, ← lintegral_indicator (hs.preimage e.measurable)]
  have hm := (hf.comp e.symm.measurable).indicator hs
  have hh := lintegral_map hm e.measurable (μ := ρ)
  rw [he.map_eq] at hh
  refine Eq.trans ?_ hh.symm
  refine lintegral_congr fun x => ?_
  by_cases h : e x ∈ s
  · rw [indicator_of_mem (show x ∈ e ⁻¹' s from h), indicator_of_mem h]
    simp
  · rw [indicator_of_notMem (show x ∉ e ⁻¹' s from h), indicator_of_notMem h]

theorem height_density (hμ : ConditionB μ) (t : ι → ℤ) (base : ι → (ι → ℝ) → ℝ)
    (hm : ∀ i, Measurable (base i))
    (ht : ∀ i (y z : ι → ℝ), (∀ j, t j < t i → y j = z j) → base i y = base i z) :
    (Measure.pi (fun _ : ι => μ)).map (triangularEquiv t base hm ht).symm =
      volume.withDensity (fun y => ENNReal.ofReal (∏ i, f₀ μ (y i - base i y))) := by
  rw [iid_density hμ]
  have hf : Measurable (fun w : ι → ℝ => ENNReal.ofReal (∏ i, f₀ μ (w i))) :=
    (Finset.measurable_fun_prod _ (fun i _ =>
      (measurable_f₀ μ).comp (measurable_pi_apply i))).ennreal_ofReal
  rw [density_under_equiv _ (volume_preserving_triangularEquiv_symm t base hm ht) hf]
  simp only [MeasurableEquiv.symm_symm, triangularEquiv_apply]

end LPP.Density
