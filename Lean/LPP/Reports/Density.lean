module

public import LPP.Reports.Payoff
public import LPP.ReportMarks.Bound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Event and expectation forms of (9.5)–(9.7) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reports
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

open Experiment
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {I : Set ℝ} {t₀ : ℤ} {g : Grid} {c : Cell}

def ordinaryEvent (t₀ : ℤ) (k : ℕ) (I : Set ℝ) (g : Grid) (c : Cell) : Set Data :=
  ⋃ o ∈ g.sites c, selection t₀ k o I

theorem total_ordinary (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (k : ℕ)
    (I : Set ℝ) (g : Grid) (c : Cell) (z : Data) :
    total μ t₀ k I ordinary g c z =
      (ordinaryEvent t₀ k I g c).indicator (fun _ => 1) z := by
  unfold total
  by_cases hz : z ∈ ordinaryEvent t₀ k I g c
  · rw [indicator_of_mem hz]
    obtain ⟨o,ho,hz⟩ := mem_iUnion₂.mp hz
    rw [Finset.sum_eq_single_of_mem o ho]
    · exact indicator_of_mem hz (fun _ => (1:ℝ≥0∞))
    intro b _ hne
    exact indicator_of_notMem (show z ∉ selection t₀ k b I from
      fun hb => hne (meeting.unique hb.1 hz.1)) (fun _ => (1:ℝ≥0∞))
  rw [indicator_of_notMem hz]
  exact Finset.sum_eq_zero fun o ho =>
    indicator_of_notMem (show z ∉ selection t₀ k o I from
      fun hm => hz (mem_iUnion₂.mpr ⟨o,ho,hm⟩)) (fun _ => (1:ℝ≥0∞))

/-- The probability of a meeting in this cell and a raw height in the bin. -/
theorem ordinary_density (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hi : MeasurableSet I) (t₀ : ℤ) (k : ℕ) (g : Grid) (c : Cell) (z : Data) :
    score μ t₀ k I ordinary g c z =
      iid μ (resample (g.box c) z ⁻¹' ordinaryEvent t₀ k I g c) := by
  have hm : MeasurableSet (ordinaryEvent t₀ k I g c) :=
    MeasurableSet.iUnion fun o => MeasurableSet.iUnion fun _ => measurable_selection hi _ _ o
  have he : (fun η => total μ t₀ k I ordinary g c (resample (g.box c) z η)) =
      (resample (g.box c) z ⁻¹' ordinaryEvent t₀ k I g c).indicator (fun _ => (1:ℝ≥0∞)) := by
    funext η
    rw [total_ordinary]
    rfl
  rw [score,mass,he,lintegral_indicator (hm.preimage (measurable_resample _ _))]
  simp

/-- The mass of the successful marked sources with terminal difference in I. -/
theorem displaced_density (hμ : ConditionB μ) (hi : MeasurableSet I)
    (t₀ : ℤ) (k : ℕ) (g : Grid) (c : Cell) (z : Data) :
    score μ t₀ k I displaced g c z =
      ∑ o ∈ g.sites c, mass μ (g.box c) (sourcePayoff μ t₀ k o I) z :=
  lintegral_finsetSum (g.sites c) (f:=fun o η => sourcePayoff μ t₀ k o I
    (resample (g.box c) z η)) fun o _ =>
    (measurable_sourcePayoff hμ t₀ k o hi).comp (measurable_resample _ _)

theorem score_bound (hμ : ConditionB μ) (hg : g.Valid) (c : Cell)
    (t₀ : ℤ) (k : ℕ) (x : ℝ) {ℓ : ℝ} (hℓ : 0 ≤ ℓ) (z : Data) :
    score μ t₀ k (Ico x (x+ℓ)) displaced g c z ≤
      ENNReal.ofReal ((g.Λ:ℝ)*g.T*g.W/8*ℓ) :=
  cell_bound hμ hg c t₀ k x hℓ z

end LPP.Reports
