module

public import LPP.Reports.Laws
public import LPP.SeparationLaw.Regular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A positive conditional mass test without a measurable selection, p. 119 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Old
open Profile Stationary ReportGrid ReportLaw ReportAges Ancestors
open Reports ReportMarks
open SeparationLaw (Source Sample point)
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {D : Set Site} {F : Data → ℝ≥0∞} {t₀ : ℤ} {v : ℝ}

/-- On the product space a realized positive score almost surely has
positive conditional mass, with the box and test fixed in advance. -/
theorem positive (μ : Measure ℝ) [IsProbabilityMeasure μ] (ρ : Measure Row)
    [IsProbabilityMeasure ρ] (D : Set Site) (hf : Measurable F)
    (hl : ∀ z z', Same t₀ z z' → F z = F z') :
    ∀ᵐ z ∂ρ.prod (iid μ), 0 < F z → 0 < mass μ D F (expose t₀ D z) := by
  let T := {z | mass μ D F z = 0}.indicator (fun _ => (1:ℝ≥0∞))
  have ht : Measurable T :=
    measurable_const.indicator (measurableSet_eq_fun (measurable_mass μ D hf) measurable_const)
  have he : (∫⁻ z, T (expose t₀ D z)*F z ∂ρ.prod (iid μ)) = 0 := by
    rw [density μ ρ D hf hl ht]
    have h (z : Data) : T z * mass μ D F z = 0 := by
      by_cases hz : mass μ D F z = 0 <;> simp [T,hz]
    simp only [h,lintegral_zero]
  have hm : Measurable (fun z => T (expose t₀ D z)*F z) :=
    (ht.comp (measurable_expose ..)).mul hf
  filter_upwards [(lintegral_eq_zero_iff hm).mp he] with z hz hF
  by_contra! h
  have h₀ := le_antisymm h bot_le
  change T (expose t₀ D z)*F z = 0 at hz
  simp only [T,indicator_of_mem (show expose t₀ D z ∈ {z | mass μ D F z = 0} from h₀),
    one_mul] at hz
  exact hF.ne' hz

theorem positive_actual (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (g : Grid) (c : Cell)
    (hf : Measurable F) (hl : ∀ z z', Same t₀ z z' → F z = F z') :
    ∀ᵐ σ ∂(ν : Measure State), 0 < F (actual t₀ σ) → 0 < mass μ (g.box c) F (report t₀ g c σ) := by
  have hp := SeparationLaw.input_preserving hν hv hlim t₀
  have h := hp.quasiMeasurePreserving.ae (positive μ (pinnedLaw ν) (g.box c) hf hl)
  filter_upwards [Measure.ae_ae_of_ae_prod h] with σ hs
  obtain ⟨η,hη⟩ := hs.exists
  intro ha
  rw [← input_expose t₀ g c (σ,η)]
  exact hη (by rw [hl _ _ (input_same t₀ (σ,η))]; exact ha)

theorem weight_positive (hμ : ConditionB μ) (ν : ProbabilityMeasure State) (k : ℕ) :
    ∀ᵐ r ∂SeparationLaw.displaced μ ν k, 0 < SeparationLaw.weight μ r.1 r.2 := by
  have hm : Measurable (fun r : Sample => SeparationLaw.weight μ r.1 r.2) :=
    measurable_from_prod_countable_right (SeparationLaw.measurable_weight μ hμ)
  rw [ae_iff]
  refine (SeparationLaw.displaced_apply μ ν k
    (measurableSet_lt measurable_const hm).compl).trans (tsum_eq_zero_iff.mpr ?_)
  intro o
  have h : ∀ᵐ σ ∂SeparationLaw.sourceLaw μ ν k o, 0 < SeparationLaw.weight μ o σ :=
    (ae_withDensity_iff (SeparationLaw.measurable_weight μ hμ o)).mpr
      (ae_of_all _ fun _ hx => pos_iff_ne_zero.mpr hx)
  exact ae_iff.mp h

end LPP.Old
