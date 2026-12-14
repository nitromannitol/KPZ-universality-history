module

public import LPP.ReportCoupling.Band

import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Counting skipped tests along ordinary refinement -/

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


def miss (V : ℕ → Set Report) (i : ℕ) (y : Report) : ℝ := if y ∈ V i then 0 else 1

def allowance (x x' : Model μ) (G : ℕ → Grid) (V V' : ℕ → Set Report)
    (m l : ℕ) (τ U : ℝ) (i : ℕ) (h : History) : ℝ :=
  2*U*Real.exp (τ*((min i (m-l) : ℕ) - past x G V i h.1 - past x' G V' i h.2 - (m:ℝ)/4))

namespace Band

variable (b : Band x G V m U ε δ)
include b

theorem past_step (hij : i < j) (hj : j < m) :
    ∀ᵐ y ∂x.P (G i), ∀ᵐ z ∂step x (G i) (G j) y,
      past x G V i y + miss V i y ≤ past x G V j z := by
  have hi := hij.trans hj
  have hp := b.ready i hi
  have hg := b.ready j hj
  have hn := b.nested i j hij hj
  let f := forget x.t₀ (G i) (G j)
  have hm : Measurable f := measurable_forget ..
  have hm' : Measurable (miss V i) := Measurable.ite (b.measurable i hi)
    measurable_const measurable_const
  have hc : ∀ᵐ z ∂x.P (G j), past x G V i (f z) + miss V i (f z) ≤ past x G V j z := by
    have hs : MeasurableSet {z | past x G V i (f z) + miss V i (f z) ≤ past x G V j z} :=
      measurableSet_le (((b.measurable_past hi).comp hm).add (hm'.comp hm))
        (b.measurable_past hj)
    rw [Model.P,ae_map_iff (x.measurable_obs _).aemeasurable hs]
    refine ae_of_all _ fun s => ?_
    have he : f (x.obs (G j) s) = x.obs (G i) s := congrFun (x.forget_obs hg.1 hp.1 hn) s
    rw [he,b.past_obs hi s,b.past_obs hj s]
    let D (k : ℕ) := (Finset.range k).filter fun t => x.obs (G t) s ∉ V t
    have hcard : ((D (i+1)).card:ℝ) ≤ (D j).card := by
      apply Nat.cast_le.mpr
      exact Finset.card_le_card (fun t ht => Finset.mem_filter.mpr
        ⟨Finset.range_mono hij (Finset.mem_filter.mp ht).1,(Finset.mem_filter.mp ht).2⟩)
    refine le_trans ?_ hcard
    unfold D miss
    rw [Finset.card_filter,Finset.card_filter,Finset.sum_range_succ,Nat.cast_add]
    split <;> simp_all
  rw [← step_comp x hp hg.1 hn] at hc
  filter_upwards [step_forget x hp hg.1 hn,Measure.ae_ae_of_ae_comp hc] with y h₁ h₂
  filter_upwards [h₁,h₂] with z hz hz'
  rwa [← show f z = y from hz]

end Band
end LPP.ReportCoupling
