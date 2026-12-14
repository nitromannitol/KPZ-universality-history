module

public import LPP.Reports.Mass
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The two report densities (9.5) and (9.6) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reports
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

inductive Experiment
  | ordinary
  | displaced

open Experiment

def selection (t₀ : ℤ) (k : ℕ) (o : Site) (I : Set ℝ) : Set Data :=
  {z | meeting t₀ k o z ∧ ordinaryDiff t₀ k z ∈ I}

def payoff (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (k : ℕ)
    (I : Set ℝ) (x : Experiment) (o : Site) : Data → ℝ≥0∞ :=
  match x with
  | ordinary => (selection t₀ k o I).indicator (fun _ => 1)
  | displaced => sourcePayoff μ t₀ k o I

def total (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (k : ℕ)
    (I : Set ℝ) (x : Experiment) (g : Grid) (c : Cell) (z : Data) :=
  ∑ o ∈ g.sites c, payoff μ t₀ k I x o z

/-- For I = [z,z+ℓ), the ordinary case is a(h), the displaced case b(h). -/
def score (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (k : ℕ)
    (I : Set ℝ) (x : Experiment) (g : Grid) (c : Cell) :=
  mass μ (g.box c) (total μ t₀ k I x g c)

def Inside (t₀ : ℤ) (g : Grid) (c : Cell) :=
  ∀ o ∈ g.sites c, t₀ < layer o ∧ layer o ≤ 0

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {I : Set ℝ} {t₀ : ℤ} {g : Grid} {c : Cell}

theorem measurable_selection (hi : MeasurableSet I) (t₀ : ℤ) (k : ℕ) (o : Site) :
    MeasurableSet (selection t₀ k o I) :=
  (measurableSet_meeting ..).inter (hi.preimage (measurable_ordinaryDiff t₀ k))

theorem measurable_payoff (hμ : ConditionB μ) (hi : MeasurableSet I)
    (t₀ : ℤ) (k : ℕ) (x : Experiment) (o : Site) :
    Measurable (payoff μ t₀ k I x o) := by
  cases x
  · exact measurable_const.indicator (measurable_selection hi t₀ k o)
  exact measurable_sourcePayoff hμ t₀ k o hi

theorem measurable_total (hμ : ConditionB μ) (hi : MeasurableSet I)
    (t₀ : ℤ) (k : ℕ) (x : Experiment) (g : Grid) (c : Cell) :
    Measurable (total μ t₀ k I x g c) :=
  Finset.measurable_fun_sum _ fun _ _ => measurable_payoff hμ hi ..

theorem measurable_score (hμ : ConditionB μ) (hi : MeasurableSet I)
    (t₀ : ℤ) (k : ℕ) (x : Experiment) (g : Grid) (c : Cell) :
    Measurable (score μ t₀ k I x g c) :=
  measurable_mass μ _ (measurable_total hμ hi ..)

theorem Inside.total_eq (hc : Inside t₀ g c)
    (μ : Measure ℝ) [IsProbabilityMeasure μ] (k : ℕ) (I : Set ℝ) (x : Experiment)
    (z z' : Data) (hz : Same t₀ z z') :
    total μ t₀ k I x g c z = total μ t₀ k I x g c z' := by
  refine Finset.sum_congr rfl fun o ho => ?_
  cases x
  · simp only [payoff,indicator,selection,mem_ofPred,hz.meeting,hz.ordinaryDiff]
  exact hz.sourcePayoff μ (hc o ho).1 (hc o ho).2 k I

theorem score_density (hμ : ConditionB μ) (ν : Measure Row) [IsProbabilityMeasure ν]
    (k : ℕ) (hi : MeasurableSet I) (x : Experiment) (hc : Inside t₀ g c)
    {T : Data → ℝ≥0∞} (ht : Measurable T) :
    (∫⁻ z, T (expose t₀ (g.box c) z)*total μ t₀ k I x g c z ∂ν.prod (iid μ)) =
      ∫⁻ y, T y*score μ t₀ k I x g c y ∂reference μ ν t₀ (g.box c) :=
  density μ ν _ (measurable_total hμ hi ..) (hc.total_eq μ k I x) ht

end LPP.Reports
