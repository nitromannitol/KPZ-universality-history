module

public import LPP.Reports.Nested
public import LPP.Reports.Density
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Refinement identity and conditional report probabilities, (9.8) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reports
open Profile BlockDensity ReportMarks ReportGrid Priced
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p g : Grid} {c : Cell}
    {I : Set ℝ} {t₀ : ℤ} {T : Cell → Data → ℝ≥0∞}

/-- The conditional integral includes counting measure on descendant cells.
The bin and input row do not change under refinement. -/
def integral (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (p g : Grid)
    (c : Cell) (z : Data) (H : Cell → Data → ℝ≥0∞) :=
  ∑ d ∈ g.descendants p c, ∫⁻ η, H d (finer t₀ p g c d z η) ∂iid μ

theorem refine_test (hμ : ConditionB μ) (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hi : MeasurableSet I) (hc : Inside t₀ p c) (k : ℕ) (x : Experiment) (z : Data)
    (ht : ∀ d, Measurable (T d)) :
    mass μ (p.box c) (fun y => ∑ d ∈ g.descendants p c,
      T d (expose t₀ (g.box d) y)*total μ t₀ k I x g d y) z =
      integral μ t₀ p g c z (fun d y => T d y*score μ t₀ k I x g d y) := by
  let F := fun d y => T d (expose t₀ (g.box d) y)*total μ t₀ k I x g d y
  have hm (d) : Measurable (F d) := ((ht d).comp (measurable_expose t₀ _)).mul
    (measurable_total hμ hi ..)
  unfold mass integral
  rw [lintegral_finsetSum (g.descendants p c) (f:=fun d η => F d (resample (p.box c) z η))
    (fun d _ => (hm d).comp (measurable_resample ..))]
  refine Finset.sum_congr rfl ?_
  intro d hd
  exact nested_test μ (child_box hn hg hp hd) (measurable_total hμ hi t₀ k x g d)
    (ht d) ((child_inside hn.toRefines hg hp hd hc).total_eq μ k I x) z

/-- Both coordinates of (9.8), at every fixed admissible report. -/
theorem refinement (hμ : ConditionB μ) (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hi : MeasurableSet I) (hc : Inside t₀ p c) (k : ℕ) (x : Experiment) (z : Data) :
    score μ t₀ k I x p c z = integral μ t₀ p g c z (score μ t₀ k I x g) := by
  have hh := refine_test hμ hn hg hp hi hc k x z
    (T:=fun _ _ => 1) (fun _ => measurable_const)
  have he (y : Data) : ∑ d ∈ g.descendants p c, total μ t₀ k I x g d y =
      total μ t₀ k I x p c y :=
    hn.toRefines.sum_sites hg hp c (fun o => payoff μ t₀ k I x o y)
  simp only [one_mul,he] at hh
  exact hh

theorem integral_div (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (p g : Grid)
    (c : Cell) (z : Data) (H : Cell → Data → ℝ≥0∞) (w : ℝ≥0∞) (hw : 0 < w) :
    integral μ t₀ p g c z (fun d y => H d y / w) = integral μ t₀ p g c z H / w := by
  simp only [integral,div_eq_mul_inv,Finset.sum_mul]
  refine Finset.sum_congr rfl ?_
  intro d _
  exact lintegral_mul_const' _ _ (ENNReal.inv_ne_top.mpr hw.ne')

open Experiment

theorem ordinary_le_one (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hi : MeasurableSet I) (t₀ : ℤ) (k : ℕ) (p : Grid) (c : Cell) (z : Data) :
    score μ t₀ k I ordinary p c z ≤ 1 := by
  rw [ordinary_density μ hi]
  exact prob_le_one

theorem conditional_one (hμ : ConditionB μ) (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hi : MeasurableSet I) (hc : Inside t₀ p c) (k : ℕ) (z : Data)
    (hpos : 0 < score μ t₀ k I ordinary p c z) :
    integral μ t₀ p g c z
      (fun d y => score μ t₀ k I ordinary g d y / score μ t₀ k I ordinary p c z) = 1 := by
  rw [integral_div μ _ _ _ _ _ (score μ t₀ k I ordinary g) _ hpos,
    ← refinement hμ hn hg hp hi hc]
  exact ENNReal.div_self hpos.ne' (ne_top_of_le_ne_top ENNReal.one_ne_top
    (ordinary_le_one μ hi ..))

theorem conditional_test (hμ : ConditionB μ) (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid)
    (hi : MeasurableSet I) (hc : Inside t₀ p c) (k : ℕ) (z : Data)
    (hpos : 0 < score μ t₀ k I ordinary p c z) (ht : ∀ d, Measurable (T d)) :
    mass μ (p.box c) (fun y => ∑ d ∈ g.descendants p c,
      T d (expose t₀ (g.box d) y)*total μ t₀ k I ordinary g d y) z /
        score μ t₀ k I ordinary p c z =
      integral μ t₀ p g c z (fun d y =>
        T d y*(score μ t₀ k I ordinary g d y / score μ t₀ k I ordinary p c z)) := by
  rw [refine_test hμ hn hg hp hi hc _ _ _ ht,← integral_div μ _ _ _ _ _ _ _ hpos]
  simp only [mul_div_assoc]

end LPP.Reports
