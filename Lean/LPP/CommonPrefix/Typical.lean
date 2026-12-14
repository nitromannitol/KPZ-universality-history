module

public import LPP.CommonPrefix.Null
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Fubini for fresh box weights and arbitrary further hidden regions -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical ENNReal
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Profile Stationary SeparationLaw Reports ReportLaw
open ReportMarks (Data resample)
variable [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {v' : ℝ}
    {D S : Set Site} {t₀ : ℤ} {z : Data}

def typical (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (D : Set Site) (z : Data) :=
  ∀ᵐ η ∂iid μ, UniqueData μ t₀ (resample D z η)

private def fail (μ : Measure ℝ) (t₀ : ℤ) : Data → ℝ≥0∞ :=
  ({z | UniqueData μ t₀ z}ᶜ).indicator (fun _ => 1)

private theorem fail_measurable (μ : Measure ℝ) (t₀ : ℤ) : Measurable (fail μ t₀) :=
  measurable_const.indicator (measurableSet_uniqueData μ t₀).compl

private theorem fail_eq (μ : Measure ℝ) (t₀ : ℤ) (z : Data) :
    fail μ t₀ z = 0 ↔ UniqueData μ t₀ z := by
  by_cases h : UniqueData μ t₀ z <;> simp [fail,h]

private theorem mass_eq_zero (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ)
    (D : Set Site) (z : Data) :
    mass μ D (fail μ t₀) z = 0 ↔ typical μ t₀ D z := by
  unfold mass typical
  erw [lintegral_eq_zero_iff ((fail_measurable μ t₀).comp (ReportMarks.measurable_resample D z))]
  exact Filter.eventually_congr (Filter.Eventually.of_forall fun a => fail_eq μ t₀ _)

theorem measurableSet_typical (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (D : Set Site) :
    MeasurableSet {z | typical μ t₀ D z} := by
  simp only [← mass_eq_zero]
  exact measurableSet_eq_fun (measurable_mass μ D (fail_measurable μ t₀)) measurable_const

theorem typical_reference (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v' ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v') (t₀ : ℤ) (D : Set Site) :
    ∀ᵐ z ∂reference μ (pinnedLaw ν) t₀ D, typical μ t₀ D z := by
  have hs (z z' : Data) (he : ReportMarks.Same t₀ z z') : fail μ t₀ z = fail μ t₀ z' := by
    have hh : UniqueData μ t₀ z ↔ UniqueData μ t₀ z' :=
      ⟨uniqueData_same he,uniqueData_same
        ⟨he.input.symm,fun a h₁ h₂ => (he.weights a h₁ h₂).symm⟩⟩
    simp only [fail,indicator_apply,mem_compl_iff,mem_ofPred,hh]
  have hm := fail_measurable μ t₀
  have he : (∫⁻ z, mass μ D (fail μ t₀) z ∂reference μ (pinnedLaw ν) t₀ D) = 0 := by
    have hd := density μ (pinnedLaw ν) D hm hs
      (show Measurable (fun _ : Data => (1:ℝ≥0∞)) from measurable_const)
    simp only [one_mul] at hd
    rw [← hd,lintegral_eq_zero_iff hm]
    exact (uniqueData_ae hμ hν hv hlim t₀).mono fun a ha => (fail_eq μ t₀ a).mpr ha
  exact ((lintegral_eq_zero_iff (measurable_mass μ D hm)).mp he).mono fun z hz =>
    (mass_eq_zero μ t₀ D z).mp hz

theorem typical.hidden (h : typical μ t₀ D z) (hs : S ⊆ D) :
    ∀ᵐ ω ∂iid μ, typical μ t₀ S (resample D z ω) := by
  have hp := splice_preserving μ S
  have he := hp.quasiMeasurePreserving.ae h
  filter_upwards [Measure.ae_ae_of_ae_prod he] with ω hω
  filter_upwards [hω] with η hη
  rw [resample_nested hs]
  exact hη

end LPP.CommonPrefix
