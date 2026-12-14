module

public import LPP.DV.Basic
import Mathlib.Tactic.Positivity

/-! # Countable lattice windows for the rotated exponential coupling

The comparisons use only feasible, positive-duration lattice pairs. A window
away from zero time compares ordinary real values. A window away from zero
spatial separation and close to zero time asks only for an upper bound.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.DV
open TightGrid LimitCut Landscape

namespace Window

def time (n : ℕ) (a : Site) : ℝ := (layer a : ℝ) / n

def space (n : ℕ) (a : Site) : ℝ := pos n (1/2) 1 a

def tol (m : ℕ) : ℝ := 1 / ((m : ℝ) + 1)

def inside (m n : ℕ) (a : Site) : Prop :=
  |time n a| ≤ m ∧ |space n a| ≤ m

def feasible (m n : ℕ) (a z : Site) : Prop :=
  a ≤ z ∧ layer a < layer z ∧ inside m n a ∧ inside m n z

def score (n : ℕ) (a z : Site) (p : Sample) : ℝ :=
  value n 2 0 2 (p.1 n) a z

theorem continuous_score (n : ℕ) (a z : Site) : Continuous (score n a z) :=
  (continuous_grid ..).comp ((continuous_apply n).comp continuous_fst)

theorem tol_pos (m : ℕ) : 0 < tol m := by
  unfold tol
  positivity

theorem tendsto_tol : Tendsto tol atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

end Window

open Window

/-- Integer radii and accuracies suffice. In the second test, the thickness
of the strip can depend on the sample, the radius and the requested cutoff. -/
def Windows (p : Sample) : Prop :=
  (∀ m r : ℕ, ∀ᶠ n : ℕ in atTop, ∀ a z : Site, feasible m n a z →
    tol m ≤ time n z - time n a →
    |score n a z p - p.2 (gridPoint n (1/2) 1 a z)| ≤ tol r) ∧
  (∀ m r : ℕ, ∃ l : ℕ, ∀ᶠ n : ℕ in atTop, ∀ a z : Site, feasible m n a z →
    tol m ≤ |space n z - space n a| → time n z - time n a ≤ tol l →
    score n a z p ≤ -(r : ℝ))

theorem measurableSet_windows : MeasurableSet {p : Sample | Windows p} := by
  simp only [Windows, eventually_atTop, ofPred_and, ofPred_forall, ofPred_exists]
  apply MeasurableSet.inter
  · repeat' first | (apply MeasurableSet.iInter; intro) | (apply MeasurableSet.iUnion; intro)
    exact (isClosed_le (((continuous_score ..).sub
      ((continuous_eval_const _).comp continuous_snd)).abs) continuous_const).measurableSet
  · repeat' first | (apply MeasurableSet.iInter; intro) | (apply MeasurableSet.iUnion; intro)
    exact (isClosed_le (continuous_score ..) continuous_const).measurableSet

/-- The lattice restriction of the compact coupling in DV26, Lemma 16.2(i),
formulated entirely with countable measurable tests. -/
def WindowInput (ν : ProbabilityMeasure Landscape.Field) : Prop :=
  ∃ P : ProbabilityMeasure Sample,
    (∀ n, (P : Measure Sample).map (fun p => p.1 n) = iid weights) ∧
    (P : Measure Sample).map Prod.snd = (ν : Measure Landscape.Field) ∧
    ∀ᵐ p ∂(P : Measure Sample), Windows p

end LPP.DV
