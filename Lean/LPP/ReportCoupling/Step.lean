module

public import LPP.ReportCoupling.Basic

/-! # The ordinary conditional refinement kernel -/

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

/-- The unused zero-density states have a deterministic fallback.
A flagged report is unchanged at all further levels. -/
def refineReport (p g : Grid) (y : Report) : Measure Report :=
  if y.1.1 = false ∧ 0 < raw x p g y univ ∧ raw x p g y univ ≠ ∞ then
    (raw x p g y univ)⁻¹ • raw x p g y
  else Measure.dirac y

theorem measurable_refineReport (p g : Grid) : Measurable (refineReport x p g) := by
  have hm := measurable_raw x p g
  have hu := (Measure.measurable_coe MeasurableSet.univ).comp hm
  have hs : MeasurableSet {z : Report | z.1.1 = false ∧ 0 < raw x p g z univ ∧
      raw x p g z univ ≠ ∞} :=
    (measurableSet_eq_fun measurable_fst.fst measurable_const).inter
      ((measurableSet_lt measurable_const hu).inter
        (measurableSet_eq_fun hu measurable_const).compl)
  have hn : Measurable (fun z => (raw x p g z univ)⁻¹ • raw x p g z) := by
    apply Measure.measurable_of_measurable_coe
    intro S hS
    simp only [smul_apply,smul_eq_mul]
    exact hu.inv.mul ((Measure.measurable_coe hS).comp hm)
  exact Measurable.ite hs hn Measure.measurable_dirac

def step (p g : Grid) : Kernel Report Report :=
  ⟨refineReport x p g,measurable_refineReport x p g⟩

instance (p g : Grid) : IsMarkovKernel (step x p g) := by
  constructor
  intro y
  change IsProbabilityMeasure (refineReport x p g y)
  unfold refineReport
  split
  · rename_i h
    exact ⟨by rw [smul_apply,smul_eq_mul,ENNReal.inv_mul_cancel h.2.1.ne' h.2.2]⟩
  infer_instance

theorem step_flag (p g : Grid) (hy : y.1.1 = true) :
    step x p g y = Measure.dirac y := by
  change refineReport x p g y = _
  simp [refineReport,hy]

theorem step_pos (hp : p.Valid) (hg : g.Valid) (hn : g.Nested p)
    (hf : y.1.1 = false) (hy : Inside x.t₀ p y.1.2.1) (ha : 0 < (x.view y).a μ p) :
    step x p g y = ((x.view y).a μ p)⁻¹ • raw x p g y := by
  have ht : (x.view y).a μ p ≠ ∞ := ne_top_of_le_ne_top ENNReal.one_ne_top
    (ordinary_le_one μ (x.view y).measurable ..)
  change refineReport x p g y = _
  rw [refineReport,raw_univ x hp hg hn hy,ite_eq_left ⟨hf,ha,ht⟩]

theorem step_map_pair (hp : p.Valid) (hg : g.Valid) (hn : g.Nested p)
    (hf : y.1.1 = false) (hy : Inside x.t₀ p y.1.2.1) (ha : 0 < (x.view y).a μ p) :
    (step x p g y).map (x.pair g) = (x.view y).law μ p g := by
  rw [step_pos x hp hg hn hf hy ha,Measure.map_smul _ (x.measurable_pair g).aemeasurable,
    raw_map,View.law]

theorem step_test (hp : p.Valid) (hg : g.Valid) (hn : g.Nested p)
    (hf : y.1.1 = false) (hy : Inside x.t₀ p y.1.2.1) (T : Report → ℝ≥0∞) :
    (∫⁻ z, T z ∂step x p g y) * (x.view y).a μ p = ∫⁻ z, T z ∂raw x p g y := by
  rcases eq_or_lt_of_le (bot_le : 0 ≤ (x.view y).a μ p) with ha|ha
  · change 0 = (x.view y).a μ p at ha
    have he : raw x p g y = 0 := Measure.measure_univ_eq_zero.mp
      ((raw_univ x hp hg hn hy).trans ha.symm)
    rw [← ha,he,mul_zero,lintegral_zero_measure]
  have ht : (x.view y).a μ p ≠ ∞ := ne_top_of_le_ne_top ENNReal.one_ne_top
    (ordinary_le_one μ (x.view y).measurable ..)
  rw [step_pos x hp hg hn hf hy ha,lintegral_smul_measure,smul_eq_mul,
    mul_comm _ (∫⁻ z, T z ∂raw x p g y),mul_assoc,ENNReal.inv_mul_cancel ha.ne' ht,mul_one]

end LPP.ReportCoupling
