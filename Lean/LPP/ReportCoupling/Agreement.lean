module

public import LPP.ReportCoupling.Trial

/-! # Success and absolute continuity on failure -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Classical ENNReal MeasureTheory ProbabilityTheory

namespace LPP.ReportCoupling
open ReportGrid Reports ReportRatio ReportLaw ReportAges Refinements
open BlockDensity (ArrayEnv)
open ReportMarks (Data)
open Experiment

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (x : Model μ) {p g : Grid}
    {c d : Cell} {y : Report} {T : Report → ℝ≥0∞}

theorem tagged_ae (p g : Grid) {i : History → Report} (hi : Measurable i) (h : History) :
    ∀ᵐ t ∂tagged x p g hi h, t.1 = x.pair g t.2 := by
  erw [tagged_apply,ae_map_iff (measurable_tag x g).aemeasurable
    (measurableSet_eq_fun measurable_fst ((x.measurable_pair g).comp measurable_snd))]
  exact ae_of_all _ fun _ => rfl

variable (x' : Model μ)

def agree (g : Grid) : Set History :=
  {z | x.pair g z.1 = x'.pair g z.2}

theorem measurable_agree (g : Grid) : MeasurableSet (agree x x' g) :=
  measurableSet_eq_fun ((x.measurable_pair g).comp measurable_fst)
    ((x'.measurable_pair g).comp measurable_snd)

theorem agree_ae (p g : Grid) (h : History) :
    dropTags ⁻¹' agree x x' g =ᵐ[lift x x' p g h] {z | z.1.1 = z.2.1} := by
  have h₁ := tagged_ae x p g measurable_fst h
  have h₂ := tagged_ae x' p g measurable_snd h
  rw [← Overlap.reportTrial_fst _ (tagged x' p g measurable_snd)] at h₁
  rw [← Overlap.reportTrial_snd (tagged x p g measurable_fst)] at h₂
  filter_upwards [ae_of_ae_map measurable_fst.aemeasurable h₁,
    ae_of_ae_map measurable_snd.aemeasurable h₂] with z hz hz'
  change (x.pair g z.1.2 = x'.pair g z.2.2) ↔ z.1.1 = z.2.1
  rw [hz,hz']

theorem trial_success (p g : Grid) (h : History) {π : Measure Refinements.Pair}
    (h₁ : π ≤ (step x p g h.1).map (x.pair g))
    (h₂ : π ≤ (step x' p g h.2).map (x'.pair g)) :
    π univ ≤ trial x x' p g h (agree x x' g) := by
  rw [trial,Kernel.map_apply _ measurable_dropTags,Measure.map_apply measurable_dropTags
    (measurable_agree ..),measure_congr (agree_ae ..),lift,Overlap.reportTrial_agree]
  exact Overlap.le_common _ _ h (by rwa [tagged_fst]) (by rwa [tagged_fst]) univ

theorem trial_failure (p g : Grid) (h : History) :
    (trial x x' p g h).restrict (agree x x' g)ᶜ ≪
      (step x p g h.1).prod (step x' p g h.2) := by
  have he : ((tagged x p g measurable_fst h).prod
      (tagged x' p g measurable_snd h)).map dropTags =
      (step x p g h.1).prod (step x' p g h.2) := by
    unfold dropTags
    rw [← Measure.map_prod_map _ _ measurable_snd measurable_snd]
    exact congrArg₂ Measure.prod (tagged_snd x p g measurable_fst h)
      (tagged_snd x' p g measurable_snd h)
  have hc : dropTags ⁻¹' (agree x x' g)ᶜ =ᵐ[lift x x' p g h] {z | z.1.1 ≠ z.2.1} := by
    filter_upwards [agree_ae x x' p g h] with z hz
    exact not_congr hz
  rw [trial,Kernel.map_apply _ measurable_dropTags,Measure.restrict_map measurable_dropTags
    (measurable_agree ..).compl,Measure.restrict_congr_set hc,← he]
  exact (Overlap.reportTrial_disagree_absolutelyContinuous _ _ h).map measurable_dropTags

end LPP.ReportCoupling
