module

public import LPP.ReportMartingale.Reports
public import LPP.Reports.Laws

/-! # Testing the fresh-box bound at a single cell and bin -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Profile Stationary ReportMarks

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v : ℝ} {t₀ : ℤ} {g : Grid} {c : Cell} {b : ℝ≥0∞}

/-- A test of the input and the counted weights. Its fresh probability
bound is unconditional on realization of the reported cell and bin. -/
structure FreshBound (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ)
    (g : Grid) (c : Cell) (b : ℝ≥0∞) (U : Set Data) : Prop where
  measurable : MeasurableSet U
  reads : ∀ h ω η, (∀ z : Site, t₀ < layer z → ω z = η z) → ((h,ω) ∈ U ↔ (h,η) ∈ U)
  bound : ∀ z, iid μ (resample (g.box c) z ⁻¹' U) ≤ b

variable {U A : Set Data}

theorem FreshBound.mass_le (h : FreshBound μ t₀ g c b U) (z : Data) :
    mass μ (g.box c) (U.indicator (fun _ => 1)) z ≤ b := by
  have he : (fun η => U.indicator (fun _ => (1:ℝ≥0∞)) (resample (g.box c) z η)) =
      (resample (g.box c) z ⁻¹' U).indicator (fun _ => (1:ℝ≥0∞)) := rfl
  rw [mass,he,lintegral_indicator (h.measurable.preimage (measurable_resample ..))]
  simpa only [setLIntegral_const,one_mul] using h.bound z

theorem FreshBound.input (h : FreshBound μ t₀ g c b U)
    (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1)
    (hlim : DirectionalLimit ν v) (ha : MeasurableSet A) :
    (ν : Measure State) {σ | report t₀ g c σ ∈ A ∧ actual t₀ σ ∈ U} =
      ((pinnedLaw ν).prod (iid μ)) (expose t₀ (g.box c) ⁻¹' A ∩ U) := by
  apply SeparationLaw.input_law hν hv hlim t₀
    ((ha.preimage (measurable_expose ..)).inter h.measurable)
  intro r ω η hh
  have he : expose t₀ (g.box c) (r,ω) = expose t₀ (g.box c) (r,η) := by
    refine Prod.ext rfl ?_
    ext z
    by_cases hz : z ∈ Priced.layers t₀ 0 \ g.box c
    · simp [expose,BlockDensity.splice,hz,hh z hz.1.1]
    simp [expose,BlockDensity.splice,hz]
  simp only [mem_inter_iff,mem_preimage,he,h.reads _ _ _ hh]

theorem FreshBound.report_le (h : FreshBound μ t₀ g c b U)
    (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1)
    (hlim : DirectionalLimit ν v) (ha : MeasurableSet A)
    {f : Data → ℝ≥0∞} (hf : Measurable f) (hb : ∀ y ∈ A, 2*b ≤ f y) :
    2*(ν : Measure State) {σ | report t₀ g c σ ∈ A ∧ actual t₀ σ ∈ U} ≤
      ∫⁻ y, A.indicator (fun _ => (1:ℝ≥0∞)) y * f y
        ∂reference μ (pinnedLaw ν) t₀ (g.box c) := by
  let D := g.box c
  let G := expose t₀ D ⁻¹' A ∩ U
  have hg : MeasurableSet G := (ha.preimage (measurable_expose ..)).inter h.measurable
  let T := A.indicator (fun _ => (1:ℝ≥0∞))
  let R := U.indicator (fun _ => (1:ℝ≥0∞))
  have ht : Measurable T := measurable_const.indicator ha
  have hr : Measurable R := measurable_const.indicator h.measurable
  have hm : Measurable (fun z => T (expose t₀ D z) * R z) :=
    (ht.comp (measurable_expose ..)).mul hr
  have he : (pinnedLaw ν).prod (iid μ) G =
      ∫⁻ z, T (expose t₀ D z) * R z ∂(pinnedLaw ν).prod (iid μ) := by
    have hi : (fun z => T (expose t₀ D z) * R z) = G.indicator (fun _ => (1:ℝ≥0∞)) := by
      ext z
      by_cases hz : expose t₀ D z ∈ A <;> by_cases hu : z ∈ U <;>
        simp [T,R,G,hz,hu]
    rw [hi,lintegral_indicator hg,setLIntegral_const,one_mul]
  rw [h.input hν hv hlim ha,he,← integral_mass μ (pinnedLaw ν) D hm,
    ← lintegral_const_mul _ (measurable_mass μ D hm),reference]
  erw [lintegral_map (ht.mul hf) (measurable_expose t₀ D)]
  refine lintegral_mono fun z => ?_
  rw [mass_test μ t₀ D R T hr]
  by_cases hz : expose t₀ D z ∈ A
  · simp only [T,Pi.mul_apply,indicator_of_mem hz,one_mul]
    exact (mul_le_mul_right (h.mass_le z) _).trans (hb _ hz)
  simp [T,hz]

end LPP.ReportMartingale
