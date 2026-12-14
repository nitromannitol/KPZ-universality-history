module

public import LPP.Refinements.Probe
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The reference statistics for all options and every hidden filling, p. 130 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Refinements
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Reports Reports.Experiment

/-- Ordinary meeting vertex, success of each marked option, and difference
of its two prefix heights. Only the full prefix is used here. -/
structure Reference where
  meet : ArrayEnv → Site
  hits : Site → Set ArrayEnv
  gap : Option Site → ArrayEnv → ℝ
  measurable_meet : Measurable meet
  measurable_hits : ∀ o, MeasurableSet (hits o)
  measurable_gap : ∀ o, Measurable (gap o)

namespace Reference

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (R : Reference)
    {δ : ℝ} {g : Grid} {d : Cell}

/-- The bin in (10.5), seen as a constraint on the scalar threshold. -/
def accepts (δ : ℝ) (o : Option Site) : Set (ArrayEnv × ℝ) :=
  {x | R.gap o x.1 ∈ Ico x.2 (x.2 + δ)}

theorem measurable_accepts (δ : ℝ) (o : Option Site) :
    MeasurableSet (R.accepts δ o) :=
  (measurableSet_le measurable_snd ((R.measurable_gap o).comp measurable_fst)).inter
    (measurableSet_lt ((R.measurable_gap o).comp measurable_fst) (measurable_snd.add_const δ))

theorem accepts_iff (o : Option Site) (ω : ArrayEnv) (q δ : ℝ) :
    (ω,q) ∈ R.accepts δ o ↔ q ∈ Ioc (R.gap o ω - δ) (R.gap o ω) := by
  change (q ≤ _ ∧ _ < q + δ) ↔ (_ < q ∧ q ≤ _)
  rw [sub_lt_iff_lt_add,and_comm]

def meets (δ : ℝ) (g : Grid) (d : Cell) : Set (ArrayEnv × ℝ) :=
  {x | R.meet x.1 ∈ g.cell d} ∩ R.accepts δ none

def reward (μ : Measure ℝ) [IsProbabilityMeasure μ] (δ : ℝ) (o : Site) :
    ArrayEnv × ℝ → ℝ≥0∞ :=
  ({x | x.1 ∈ R.hits o} ∩ R.accepts δ (some o)).indicator
    (fun x => weight μ o (0,x.1))

def value (μ : Measure ℝ) [IsProbabilityMeasure μ] (δ : ℝ)
    (g : Grid) (d : Cell) (e : Experiment) : ArrayEnv × ℝ → ℝ≥0∞ :=
  match e with
  | ordinary => (R.meets δ g d).indicator (fun _ => 1)
  | displaced => fun x => ∑ o ∈ g.sites d, R.reward μ δ o x

theorem measurable_value (hμ : ConditionB μ) (δ : ℝ) (g : Grid) (d : Cell) (e : Experiment) :
    Measurable (R.value μ δ g d e) := by
  cases e
  · apply measurable_const.indicator
    exact (((Set.to_countable (g.cell d)).measurableSet.preimage
      (R.measurable_meet.comp measurable_fst))).inter (R.measurable_accepts ..)
  refine Finset.measurable_fun_sum _ fun o _ => ?_
  exact ((measurable_weight hμ o).comp
    ((measurable_const (a:=(0:Row))).prodMk measurable_fst)).indicator
      (((R.measurable_hits o).preimage measurable_fst).inter (R.measurable_accepts ..))

def hidden (μ : Measure ℝ) [IsProbabilityMeasure μ] (δ : ℝ)
    (g : Grid) (d : Cell) (e : Experiment) (x : ArrayEnv × ℝ) :=
  ∫⁻ η, R.value μ δ g d e (splice (g.box d) (x.1,η),x.2) ∂iid μ

theorem measurable_hidden (hμ : ConditionB μ) (δ : ℝ) (g : Grid) (d : Cell) (e : Experiment) :
    Measurable (R.hidden μ δ g d e) := by
  let f := fun y : (ArrayEnv × ℝ) × ArrayEnv => (splice (g.box d) (y.1.1,y.2),y.1.2)
  have hm : Measurable f :=
    ((splice_preserving μ (g.box d)).measurable.comp
      (measurable_fst.fst.prodMk measurable_snd)).prodMk measurable_fst.snd
  exact ((R.measurable_value hμ δ g d e).comp hm).lintegral_prod_right'

/-- The two reference densities at the descendant of the full ordinary
meeting. Its label is frozen while taking the two hidden integrals. -/
def pair (μ : Measure ℝ) [IsProbabilityMeasure μ] (δ : ℝ) (g : Grid) (x : ArrayEnv × ℝ) : Pair :=
  let d := g.locate (R.meet x.1)
  (R.hidden μ δ g d ordinary x,R.hidden μ δ g d displaced x)

theorem measurable_pair (hμ : ConditionB μ) (δ : ℝ) (g : Grid) :
    Measurable (R.pair μ δ g) := by
  have hm : Measurable fun x : ArrayEnv × ℝ => g.locate (R.meet x.1) :=
    (measurable_of_countable g.locate).comp (R.measurable_meet.comp measurable_fst)
  have hh : Measurable (fun z : Cell × ArrayEnv × ℝ =>
      (R.hidden μ δ g z.1 ordinary z.2,R.hidden μ δ g z.1 displaced z.2)) :=
    by
      apply measurable_from_prod_countable_right
      intro d
      exact (R.measurable_hidden hμ δ g d ordinary).prodMk (R.measurable_hidden hμ δ g d displaced)
  have hu := hh.comp (hm.prodMk measurable_id)
  exact hu

end Reference

end LPP.Refinements
