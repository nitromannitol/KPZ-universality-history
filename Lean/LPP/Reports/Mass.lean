module

public import LPP.Reports.Data
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Integration over the hidden box before selecting the report, p. 114 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reports
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

/-- Probability or weighted mass after drawing only the weights in D. -/
def mass (μ : Measure ℝ) [IsProbabilityMeasure μ] (D : Set Site)
    (F : Data → ℝ≥0∞) (z : Data) :=
  ∫⁻ η, F (resample D z η) ∂iid μ

/-- Reference measure in the component for a fixed cell and bin. -/
def reference (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : Measure Row)
    (t₀ : ℤ) (D : Set Site) := (ν.prod (iid μ)).map (expose t₀ D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {t₀ : ℤ} {D S : Set Site}
    {F T : Data → ℝ≥0∞}

theorem measurable_mass (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (D : Set Site) (hf : Measurable F) : Measurable (mass μ D F) :=
  (hf.comp (measurable_fill D)).lintegral_prod_right'

theorem mass_expose (μ : Measure ℝ) [IsProbabilityMeasure μ] (D : Set Site)
    (h : ∀ z z', Same t₀ z z' → F z = F z') (z : Data) :
    mass μ D F (expose t₀ D z) = mass μ D F z := by
  exact lintegral_congr (fun η => h _ _ (same_resample t₀ D z η))

theorem mass_test (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (t₀ : ℤ) (D : Set Site) (F T : Data → ℝ≥0∞) (hf : Measurable F) (z : Data) :
    mass μ D (fun y => T (expose t₀ D y) * F y) z =
      T (expose t₀ D z) * mass μ D F z := by
  simp only [mass,expose_resample]
  exact lintegral_const_mul _ (hf.comp (measurable_resample D z))

/-- Resampling does not change the joint input and weight law. -/
theorem integral_mass (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : Measure Row)
    [IsProbabilityMeasure ν] (D : Set Site) (hf : Measurable F) :
    (∫⁻ z, mass μ D F z ∂ν.prod (iid μ)) = ∫⁻ z, F z ∂ν.prod (iid μ) := by
  rw [lintegral_prod _ (measurable_mass μ D hf).aemeasurable,lintegral_prod _ hf.aemeasurable]
  refine lintegral_congr fun x => ?_
  have hm : Measurable (fun ω => F (x,ω)) := hf.comp (measurable_const.prodMk measurable_id)
  have hp := splice_preserving μ D
  have hh := hp.lintegral_comp hm
  erw [lintegral_prod _ (hm.comp hp.measurable).aemeasurable] at hh
  exact hh

/-- Equality against arbitrary nonnegative measurable functions of the
report, with the cell and the terminal bin held fixed. -/
theorem density (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : Measure Row)
    [IsProbabilityMeasure ν] (D : Set Site) (hf : Measurable F)
    (h : ∀ z z', Same t₀ z z' → F z = F z') (ht : Measurable T) :
    (∫⁻ z, T (expose t₀ D z)*F z ∂ν.prod (iid μ)) =
      ∫⁻ y, T y*mass μ D F y ∂reference μ ν t₀ D := by
  unfold reference
  erw [lintegral_map (ht.mul (measurable_mass μ D hf)) (measurable_expose t₀ D),
    ← integral_mass μ ν D ((ht.comp (measurable_expose t₀ D)).mul hf)]
  refine lintegral_congr fun z => ?_
  rw [Pi.mul_apply,mass_expose μ D h]
  exact mass_test μ t₀ D F T hf z

theorem nested (μ : Measure ℝ) [IsProbabilityMeasure μ] (h : S ⊆ D)
    (hf : Measurable F) (z : Data) :
    mass μ D F z = mass μ D (mass μ S F) z := by
  have hp := splice_preserving μ S
  have hm := hf.comp (measurable_resample D z)
  have hh := hp.lintegral_comp hm
  erw [lintegral_prod _ (hm.comp hp.measurable).aemeasurable] at hh
  simp only [mass,resample_nested h]
  exact hh.symm

end LPP.Reports
