module

public import LPP.ReportCoupling.Conditional
public import LPP.ReportCoupling.Agreement
public import LPP.OrderedTests.Basic
public import LPP.ReportRatio.Tail

import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # One marginal and its ordered band of principal levels -/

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

/-- Individual side conditions from the tests and the tails in (11.2). -/
structure Band (x : Model μ) (G : ℕ → Grid) (V : ℕ → Set Report)
    (m : ℕ) (U ε δ : ℝ) : Prop where
  ready : ∀ i < m, x.Ready (G i)
  nested : ∀ i j, i < j → j < m → (G j).Nested (G i)
  measurable : ∀ i < m, MeasurableSet (V i)
  few : (x.r.ν : Measure Stationary.State).real
    (many m (fun i => x.obs (G i)) V (1/4)) ≤ δ
  control : x.Control (G (m-1)) U ε

def Common (x x' : Model μ) (G : ℕ → Grid) (V V' : ℕ → Set Report)
    (m l : ℕ) (c : ℝ) : Prop :=
  ∀ i : ℕ, i+l < m → ∀ y ∈ V i, ∀ y' ∈ V' i,
    ∃ π : Measure Refinements.Pair,
      π ≤ (step x (G i) (G (i+l)) y).map (x.pair (G (i+l))) ∧
      π ≤ (step x' (G i) (G (i+l)) y').map (x'.pair (G (i+l))) ∧
      ENNReal.ofReal c ≤ π univ

/-- All earlier reports, including those skipped, can be read from the current one. -/
def past (x : Model μ) (G : ℕ → Grid) (V : ℕ → Set Report) (i : ℕ) (y : Report) : ℝ :=
  ∑ t ∈ Finset.range i, if forget x.t₀ (G t) (G i) y ∈ V t then 0 else 1

def rare (x : Model μ) (G : ℕ → Grid) (V : ℕ → Set Report) (m : ℕ) : Set Report :=
  {y | (m:ℝ)/4 < past x G V (m-1) y}

namespace Band

variable (b : Band x G V m U ε δ)

include b

theorem measurable_past (hi : i < m) : Measurable (past x G V i) :=
  Finset.measurable_fun_sum _ fun t ht =>
    Measurable.ite ((b.measurable t ((Finset.mem_range.mp ht).trans hi)).preimage
      (measurable_forget ..)) measurable_const measurable_const

theorem measurable_rare (hm : 0 < m) : MeasurableSet (rare x G V m) :=
  measurableSet_lt measurable_const (b.measurable_past (by omega : m-1 < m))

theorem past_obs (hi : i < m) (s : Stationary.State) :
    past x G V i (x.obs (G i) s) =
      (((Finset.range i).filter fun t => x.obs (G t) s ∉ V t).card:ℝ) := by
  rw [past,Finset.card_filter]
  push_cast
  refine Finset.sum_congr rfl fun t ht => ?_
  have hn := b.nested t i (Finset.mem_range.mp ht) hi
  have he := congrFun (x.forget_obs (b.ready i hi).1
    (b.ready t ((Finset.mem_range.mp ht).trans hi)).1 hn) s
  rw [Function.comp_apply] at he
  rw [he]
  by_cases h : x.obs (G t) s ∈ V t <;> simp [h]

theorem prob_rare (hm : 0 < m) : (x.P (G (m-1))).real (rare x G V m) ≤ δ := by
  rw [Model.P,Measure.real_def,Measure.map_apply (x.measurable_obs _) (b.measurable_rare hm)]
  refine le_trans ?_ b.few
  refine measureReal_mono ?_
  intro s hs
  change (m:ℝ)/4 < past x G V (m-1) (x.obs (G (m-1)) s) at hs
  rw [b.past_obs (by omega : m-1 < m)] at hs
  change 1 / 4 * (m:ℝ) < _
  rw [one_div,inv_mul_eq_div]
  exact hs.trans_le (Nat.cast_le.mpr (Finset.card_le_card
    (fun i hi => Finset.mem_filter.mpr ⟨Finset.range_mono (Nat.sub_le m 1)
      (Finset.mem_filter.mp hi).1,(Finset.mem_filter.mp hi).2⟩)))

end Band
end LPP.ReportCoupling
