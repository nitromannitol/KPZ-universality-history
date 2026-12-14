module

public import LPP.ReportCoupling.Graph
public import Mathlib.Probability.Kernel.Composition.IntegralCompProd
public import Mathlib.MeasureTheory.Function.AEEqOfIntegral

/-! # Conditional expectations and skipped levels -/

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

theorem step_graph (hp : x.Ready p) (hg : g.Valid) (hn : g.Nested p) :
    x.P p ⊗ₘ step x p g = (x.P g).map (fun z => (forget x.t₀ p g z,z)) := by
  let R := x.P p ⊗ₘ step x p g
  have he : x.P g = R.snd := by unfold R; rw [Measure.snd_compProd,step_comp x hp hg hn]
  have hs : ∀ᵐ z ∂R, forget x.t₀ p g z.2 = z.1 :=
    (Measure.ae_compProd_iff (measurableSet_eq_fun
      ((measurable_forget ..).comp measurable_snd) measurable_fst)).mpr (step_forget x hp hg hn)
  erw [he,Measure.snd,Measure.map_map ((measurable_forget ..).prodMk measurable_id) measurable_snd]
  exact (Measure.map_id (μ:=R)).symm.trans (Measure.map_congr (hs.mono fun z h =>
    Prod.ext h.symm rfl))

variable {f : Report → ℝ}

/-- Ordinary expectation at a fixed finer level, conditional on the current report. -/
def expect (p g : Grid) (f : Report → ℝ) (y : Report) : ℝ :=
  ∫ z, f z ∂step x p g y

theorem step_integrable (hp : x.Ready p) (hg : g.Valid) (hn : g.Nested p)
    (hi : Integrable f (x.P g)) : ∀ᵐ y ∂x.P p, Integrable f (step x p g y) :=
  Measure.ae_integrable_of_integrable_comp (by rwa [step_comp x hp hg hn])

theorem measurable_expect (p g : Grid) (hf : Measurable f) : Measurable (expect x p g f) :=
  (hf.stronglyMeasurable.integral_kernel (κ := step x p g)).measurable

theorem integrable_expect (hp : x.Ready p) (hg : g.Valid) (hn : g.Nested p)
    (hf : Measurable f) (hi : Integrable f (x.P g)) : Integrable (expect x p g f) (x.P p) := by
  rw [← step_comp x hp hg hn] at hi
  refine (Measure.integrable_integral_norm_of_integrable_comp hi).mono'
    (measurable_expect x p g hf).aestronglyMeasurable ?_
  exact ae_of_all _ fun _ => norm_integral_le_integral_norm _

theorem setIntegral_expect (hp : x.Ready p) (hg : g.Valid) (hn : g.Nested p)
    (hf : Measurable f) (hi : Integrable f (x.P g)) {S : Set Report} (hs : MeasurableSet S) :
    ∫ y in S, expect x p g f y ∂x.P p =
      ∫ z in forget x.t₀ p g ⁻¹' S, f z ∂x.P g := by
  rw [← step_comp x hp hg hn] at hi
  have hu := (Measure.integrable_compProd_snd_iff hi.aestronglyMeasurable).mpr hi
  have h := Measure.setIntegral_compProd hs MeasurableSet.univ hu.integrableOn
  erw [step_graph x hp hg hn,setIntegral_map (hs.prod MeasurableSet.univ)
    (hf.comp measurable_snd).aestronglyMeasurable
    ((measurable_forget ..).prodMk measurable_id).aemeasurable] at h
  have he : (fun z => (forget x.t₀ p g z,id z)) ⁻¹' (S ×ˢ (univ : Set Report)) =
      forget x.t₀ p g ⁻¹' S := by ext; simp
  rw [he] at h
  simpa only [expect,setIntegral_univ,Function.comp_apply,id_eq] using h.symm

theorem step_super (hp : x.Ready p) (hg : x.Ready g) (hn : g.Nested p) :
    expect x p g (x.Y g) ≤ᵐ[x.P p] x.Y p := by
  apply ae_le_of_forall_setIntegral_le (integrable_expect x hp hg.1 hn
    (x.measurable_Y g) (x.integrable_Y hg)) (x.integrable_Y hp)
  intro S hs _
  rw [setIntegral_expect x hp hg.1 hn (x.measurable_Y g) (x.integrable_Y hg) hs]
  exact x.supermartingale hg hp hn hs

end LPP.ReportCoupling
