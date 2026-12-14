module

public import LPP.ReportCoupling.Band

import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A one-step estimate under any coupling of reports -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Classical ENNReal MeasureTheory ProbabilityTheory

namespace LPP.ReportCoupling
open ReportGrid Reports ReportRatio ReportLaw ReportAges Refinements
open BlockDensity (ArrayEnv)
open ReportMarks (Data)
open OrderedTests (many)


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ} {G : ℕ → Grid}
    {V V' : ℕ → Set Report} {m l i j : ℕ} {U δ ε c τ : ℝ}

variable {D P : Measure History} {a b d e : Report → ℝ}
    {E : Set History} {B : ℝ}

/-- Integrate the common inequality separately against the two marginals.
This step uses only the cost of drawing from the indicated exceptional set. -/
private theorem integrate_le (hE : MeasurableSet E)
    {f Y : History → ℝ} (hf : Integrable f D) (hy : Integrable Y D)
    (h : ∀ᵐ z ∂D, f z ≤ 2*Y z + E.indicator (fun _ => B) z) [IsFiniteMeasure D] :
    ∫ z, f z ∂D ≤ 2*(∫ z, Y z ∂D) + D.real E * B := by
  have hi : Integrable (fun z => 2*Y z + E.indicator (fun _ => B) z) D :=
    (hy.const_mul _).add ((integrable_const _).indicator hE)
  apply le_trans (integral_mono_ae hf hi h)
  rw [integral_add (hy.const_mul _) ((integrable_const _).indicator hE),
    integral_const_mul,integral_indicator hE,setIntegral_const,smul_eq_mul]

theorem integrate_min [IsFiniteMeasure D] (hE : MeasurableSet E)
    (ha : Integrable a D.fst) (hb : Integrable b D.snd)
    (hd : Integrable d D.fst) (he : Integrable e D.snd)
    (h : ∀ᵐ z ∂D, a z.1 + b z.2 ≤ 2*min (d z.1) (e z.2) + E.indicator (fun _ => B) z) :
    (∫ y, a y ∂D.fst) + (∫ y, b y ∂D.snd) ≤
      2*min (∫ y, d y ∂D.fst) (∫ y, e y ∂D.snd) + D.real E * B := by
  have h₁ := ha.comp_measurable (μ:=D) measurable_fst
  have h₂ := hb.comp_measurable (μ:=D) measurable_snd
  have hf : Integrable (fun z => a z.1 + b z.2) D := h₁.add h₂
  rw [Measure.fst,Measure.snd,
    integral_map measurable_fst.aemeasurable ha.aestronglyMeasurable,
    integral_map measurable_snd.aemeasurable hb.aestronglyMeasurable,
    integral_map measurable_fst.aemeasurable hd.aestronglyMeasurable,
    integral_map measurable_snd.aemeasurable he.aestronglyMeasurable]
  erw [← integral_add h₁ h₂]
  rcases le_total (∫ z, d z.1 ∂D) (∫ z, e z.2 ∂D) with hle|hle
  · rw [min_eq_left hle]
    exact integrate_le hE hf (hd.comp_measurable (μ:=D) measurable_fst)
      (h.mono fun z hz => hz.trans (add_le_add_left
        (mul_le_mul_of_nonneg_left (min_le_left ..) (by norm_num)) _))
  rw [min_eq_right hle]
  exact integrate_le hE hf (he.comp_measurable (μ:=D) measurable_snd)
    (h.mono fun z hz => hz.trans (add_le_add_left
      (mul_le_mul_of_nonneg_left (min_le_right ..) (by norm_num)) _))

/-- Null sets at the next level can be discarded before making the
decision between an independent step and a trial. -/
theorem next_ae {p g : Grid} (hp : x.Ready p) (hp' : x'.Ready p) (hg : g.Valid)
    (hn : g.Nested p) {P : History → Prop}
    (ha : ∀ᵐ z ∂(x.P g).prod (x'.P g), P z) :
    ∀ᵐ h ∂(x.P p).prod (x'.P p),
      ∀ᵐ z ∂(step x p g h.1).prod (step x' p g h.2), P z := by
  have he : (step x p g ∥ₖ step x' p g) ∘ₘ (x.P p).prod (x'.P p) =
      (x.P g).prod (x'.P g) := by
    rw [← step_comp x hp hg hn,← step_comp x' hp' hg hn,Measure.prod_comp_right,
      Measure.prod_comp_left,Measure.comp_assoc,Kernel.id_parallelComp_comp_parallelComp_id]
  rw [← he] at ha
  simpa only [Kernel.parallelComp_apply] using Measure.ae_ae_of_ae_comp ha

end LPP.ReportCoupling
