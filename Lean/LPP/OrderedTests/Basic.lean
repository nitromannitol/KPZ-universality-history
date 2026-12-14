module

public import LPP.Passing.Spec
public import LPP.ReportRadius.Rank
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Coarse-to-fine coordinates for tests on the reporting grids -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.OrderedTests
open ReportGrid ReportRadius Reports ReportAges ReportRatio Frequency Stationary
open Passing
open SeparationLaw (Sample)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ}
    {P : Finset ℕ} {G : ℕ → Grid} {V : ℕ → Set Report}
    {i k : ℕ} {ε M d U B : ℝ}

/-- List a finite set of exponents in decreasing order. Values beyond
the end of the list are ignored. -/
def reindex {α : Type*} (P : Finset ℕ) (f : ℕ → α) (i : ℕ) := f (level P i)

/-- The fraction of failed tests in a history exceeds the tolerance. -/
def many {Ω : Type*} (m : ℕ) (H : ℕ → Ω → Report)
    (V : ℕ → Set Report) (ε : ℝ) : Set Ω :=
  {s | ε*m < (((Finset.range m).filter fun i => H i s ∉ V i).card:ℝ)}

/-- Change of index for an arbitrary selection predicate. -/
theorem card_reindex (P : Finset ℕ) (f : ℕ → Prop) :
    ((Finset.range P.card).filter fun i => f (level P i)).card = (P.filter f).card := by
  apply Finset.card_bij (fun i _ => level P i)
  · intro i hi
    obtain ⟨hle,hf⟩ := Finset.mem_filter.mp hi
    exact Finset.mem_filter.mpr ⟨level_mem (Finset.mem_range.mp hle),hf⟩
  · intro i hi j hj he
    have hr := congrArg (rank P) he
    rwa [rank_level (Finset.mem_range.mp (Finset.mem_filter.mp hi).1),
      rank_level (Finset.mem_range.mp (Finset.mem_filter.mp hj).1)] at hr
  intro j hj
  obtain ⟨hm,hf⟩ := Finset.mem_filter.mp hj
  refine ⟨rank P j,Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (rank_lt hm),?_⟩,level_rank hm⟩
  rwa [level_rank hm]

end LPP.OrderedTests

