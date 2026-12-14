module

public import LPP.ReportCoupling.Step

/-! # Maximal coupling of the two density pairs -/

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

abbrev History := Report × Report
abbrev Tagged := Refinements.Pair × Report

def tag (g : Grid) (y : Report) : Tagged := (x.pair g y,y)

theorem measurable_tag (g : Grid) : Measurable (tag x g) :=
  (x.measurable_pair g).prodMk measurable_id

def tagged (p g : Grid) {i : History → Report} (hi : Measurable i) : Kernel History Tagged :=
  ((step x p g).comap i hi).map (tag x g)

instance (p g : Grid) {i : History → Report} (hi : Measurable i) :
    IsMarkovKernel (tagged x p g hi) := by
  unfold tagged
  exact Kernel.IsMarkovKernel.map _ (measurable_tag x g)

theorem tagged_apply (p g : Grid) {i : History → Report} (hi : Measurable i) (h : History) :
    tagged x p g hi h = (step x p g (i h)).map (tag x g) := by
  rw [tagged,Kernel.map_apply _ (measurable_tag ..),Kernel.comap_apply]

theorem tagged_fst (p g : Grid) {i : History → Report} (hi : Measurable i) (h : History) :
    (tagged x p g hi).fst h = (step x p g (i h)).map (x.pair g) := by
  rw [Kernel.fst_apply,tagged_apply,Measure.map_map measurable_fst
    (measurable_tag ..)]
  rfl

theorem tagged_snd (p g : Grid) {i : History → Report} (hi : Measurable i) (h : History) :
    (tagged x p g hi h).snd = step x p g (i h) := by
  rw [tagged_apply,Measure.snd,Measure.map_map measurable_snd (measurable_tag ..)]
  exact Measure.map_id

variable (x' : Model μ)

def lift (p g : Grid) :=
  Overlap.reportTrial (tagged x p g measurable_fst) (tagged x' p g measurable_snd)

instance (p g : Grid) : IsMarkovKernel (lift x x' p g) := by
  unfold lift
  infer_instance

def dropTags : Tagged × Tagged → History := Prod.map Prod.snd Prod.snd

theorem measurable_dropTags : Measurable dropTags := measurable_fst.snd.prodMk measurable_snd.snd

def trial (p g : Grid) : Kernel History History :=
  (lift x x' p g).map dropTags

instance (p g : Grid) : IsMarkovKernel (trial x x' p g) := by
  unfold trial
  exact Kernel.IsMarkovKernel.map _ measurable_dropTags

theorem trial_fst (p g : Grid) (h : History) :
    (trial x x' p g h).fst = step x p g h.1 := by
  rw [trial,Kernel.map_apply _ measurable_dropTags,Measure.fst,
    Measure.map_map measurable_fst measurable_dropTags]
  change (lift x x' p g h).map (Prod.snd ∘ Prod.fst) = _
  rw [← Measure.map_map measurable_snd measurable_fst]
  change (lift x x' p g h).fst.snd = _
  rw [lift,Overlap.reportTrial_fst,tagged_snd]

theorem trial_snd (p g : Grid) (h : History) :
    (trial x x' p g h).snd = step x' p g h.2 := by
  rw [trial,Kernel.map_apply _ measurable_dropTags,Measure.snd,
    Measure.map_map measurable_snd measurable_dropTags]
  change (lift x x' p g h).map (Prod.snd ∘ Prod.snd) = _
  rw [← Measure.map_map measurable_snd measurable_snd]
  change (lift x x' p g h).snd.snd = _
  rw [lift,Overlap.reportTrial_snd,tagged_snd]

end LPP.ReportCoupling
