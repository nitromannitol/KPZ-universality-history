module

public import LPP.ReportCoupling.Sum

/-! # The report transition has the ordinary marginal -/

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

theorem step_lintegral (hp : x.Ready p) (hg : g.Valid) (hn : g.Nested p)
    (ht : Measurable T) :
    (∫⁻ z, T z ∂x.P g) ≤ ∫⁻ y, ∫⁻ z, T z ∂step x p g y ∂x.P p := by
  let A : Set Report := {y | y.1.1 = true}
  have hA : MeasurableSet A := measurableSet_eq_fun measurable_fst.fst measurable_const
  have hf : (∫⁻ y, A.indicator T y ∂x.P p) = ∫⁻ z, A.indicator T z ∂x.P g := by
    rw [← x.map_P hg hp.1 hn,lintegral_map (ht.indicator hA) (measurable_forget ..)]
    refine lintegral_congr fun z => ?_
    rcases z with ⟨⟨b,c,j⟩,w⟩
    cases b <;> simp [forget,A,indicator]
  have hc := ordinary_step x hp hg hn (ht.indicator hA.compl) (fun y hy =>
    indicator_of_notMem (notMem_compl_iff.mpr (show y ∈ A from hy)) _)
  calc
    _ = ∫⁻ z, A.indicator T z + Aᶜ.indicator T z ∂x.P g :=
      lintegral_congr fun z => by simp only [indicator,mem_compl_iff]; split <;> simp_all
    _ ≤ _ := by
      rw [lintegral_add_left (ht.indicator hA),← hf,← hc,← lintegral_add_left (ht.indicator hA)]
      refine lintegral_mono fun y => ?_
      by_cases hy : y ∈ A
      · simp [step_flag x p g hy,hy,lintegral_dirac' _ ht]
      rw [indicator_of_notMem hy,zero_add]
      exact lintegral_mono fun z => by by_cases hz : z ∈ A <;> simp [hz]

theorem step_comp (hp : x.Ready p) (hg : g.Valid) (hn : g.Nested p) :
    step x p g ∘ₘ x.P p = x.P g := by
  symm
  apply Measure.eq_of_le_of_measure_univ_eq _ (by rw [measure_univ,measure_univ])
  refine Measure.le_iff.mpr fun S hS => ?_
  have h := step_lintegral x hp hg hn (measurable_one.indicator hS)
  rw [Measure.bind_apply hS (Kernel.aemeasurable _)]
  simpa only [lintegral_indicator_one hS] using h

end LPP.ReportCoupling
