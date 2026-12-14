module

public import LPP.ReportAges.Power
public import LPP.ReportGrid.Truncate
public import LPP.SeparationLaw.Meeting

/-! # Retained cells, the flag and the truncated displaced measure, p. 114 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace LPP.ReportAges
open Stationary Profile SeparationLaw Ancestors ReportGrid

def region (n : ℕ) (K : ℝ) : Finset Site :=
  Grid.rectangle (((n:ℤ)+3)/4) ⌊(n:ℝ)^K⌋₊ ⌊(n:ℝ)^(K+1)⌋₊

def cells (g : Grid) (n : ℕ) (K : ℝ) : Finset Cell := g.retained (region n K)

def kept (g : Grid) (n : ℕ) (K : ℝ) (o : Source) : Prop :=
  g.locate (point o) ∈ cells g n K

def flag (g : Grid) (n k : ℕ) (K : ℝ) : Set State :=
  {s | ¬ ∃ o : Source, meeting k o s ∧ kept g n K o}

def accepted (g : Grid) (n : ℕ) (K : ℝ) : Set Sample :=
  {x | kept g n K x.1}

def truncated (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (g : Grid) (n k : ℕ) (K : ℝ) : Measure Sample :=
  (displaced μ ν k).restrict (accepted g n K)

variable {μ : Measure ℝ} {K : ℝ} {n k : ℕ}
    {s : State} {o : Source}

theorem measurableSet_accepted (g : Grid) (n : ℕ) (K : ℝ) :
    MeasurableSet (accepted g n K) :=
  (Set.to_countable {o | kept g n K o}).measurableSet.preimage measurable_fst

theorem measurableSet_flag (g : Grid) (n k : ℕ) (K : ℝ) :
    MeasurableSet (flag g n k K) := by
  simp only [flag,← compl_ofPred,ofPred_exists,ofPred_and]
  exact (MeasurableSet.iUnion fun o => (measurableSet_meeting k o).inter
    (show MeasurableSet {s : State | kept g n K o} from by
      by_cases h : kept g n K o <;> simp [h])).compl

theorem kept_iff_descendant {g p : Grid} (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid) :
    kept p n K o ↔ g.locate (point o) ∈ g.retainedBelow p (region n K) :=
  (hr.locate_retainedBelow hg hp _).symm

theorem point_in_region (hn : 2 ≤ n) (hl : n ≤ k)
    (hr : o.2 ∈ Icc (-(o.1:ℤ)) 0) (hk : k ≤ o.1+1)
    (ho : o.1 ≤ ⌊(n:ℝ)^K⌋₊) : point o ∈ region n K := by
  have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
  have hh : ⌊(n:ℝ)^K⌋₊ ≤ ⌊(n:ℝ)^(K+1)⌋₊ :=
    Nat.floor_mono (Real.rpow_le_rpow_of_exponent_le hn' (le_add_of_nonneg_right zero_le_one))
  obtain ⟨hl',hr'⟩ := hr
  rw [region,Grid.mem_rectangle,layer_point,show (point o).1 = o.2 from rfl,abs_le]
  omega

theorem not_flag (g : Grid) (hn : 2 ≤ n) (hl : n ≤ k)
    (ht : τ 0 0 k s ≤ (⌊(n:ℝ)^K⌋₊:ℕ∞)) : s ∉ flag g n k K := by
  obtain ⟨o,hm,ho⟩ := exists_meeting ht
  exact fun hs => hs ⟨o,hm,g.locate_retained
    (point_in_region hn hl hm.range (hm.age.trans (Nat.le_succ _)) ho)⟩

theorem accepted_of_success (g : Grid) (hn : 2 ≤ n) (hl : n ≤ k)
    (hs : success μ k o s) (ho : o.1 ≤ ⌊(n:ℝ)^K⌋₊) :
    (o,s) ∈ accepted g n K :=
  g.locate_retained (point_in_region hn hl hs.range.1 hs.age ho)

end LPP.ReportAges
