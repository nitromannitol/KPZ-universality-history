module

public import LPP.FieldLimit.Snap
public import LPP.LowerTail.Exponential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The exponential coupling of DV26 in lattice coordinates, pp. 154–155 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.DV
open Landscape FieldLimit Layer TightGrid

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}


def weights : Measure ℝ := expMeasure 1

instance : IsProbabilityMeasure weights :=
  isProbabilityMeasure_expMeasure (show (0:ℝ) < 1 from zero_lt_one)

abbrev Sample := (ℕ → Site → ℝ) × Landscape.Field

/-- Sequential form of convergence off the space-time diagonal.
The time-first coordinates are `layer / n` and `(i - layer/2) / n^(2/3)`.
The lattice value includes only arrival weights and subtracts twice
the duration before dividing by `2*n^(1/3)`. -/
structure Converges (ω : ℕ → Site → ℝ) (M : Landscape.Field) : Prop where
  ordered : ∀ {k : ℕ → ℕ} {a z : ℕ → Site} {s t x y : ℝ}, Tendsto k atTop atTop →
    ∀ hst : s < t, Approaches k (1/2) 1 a (s,x) → Approaches k (1/2) 1 z (t,y) →
    (∀ᶠ n in atTop, a n ≤ z n ∧ layer (a n) < layer (z n)) →
    Tendsto (fun n => TightGrid.value (k n) 2 0 2 (ω (k n)) (a n) (z n))
      atTop (𝓝 (M (atTimes hst (x,y))))
  horizontal : ∀ {k : ℕ → ℕ} {a z : ℕ → Site} {s x y : ℝ}, Tendsto k atTop atTop →
    x ≠ y → Approaches k (1/2) 1 a (s,x) → Approaches k (1/2) 1 z (s,y) →
    (∀ᶠ n in atTop, a n ≤ z n ∧ layer (a n) < layer (z n)) →
    Tendsto (fun n => TightGrid.value (k n) 2 0 2 (ω (k n)) (a n) (z n)) atTop atBot

structure Coupled (ν : ProbabilityMeasure Landscape.Field) (P : ProbabilityMeasure Sample) : Prop where
  environment : ∀ n, (P : Measure Sample).map (fun p => p.1 n) = iid weights
  landscape : (P : Measure Sample).map Prod.snd = (ν : Measure Landscape.Field)
  convergence : ∀ᵐ p ∂(P : Measure Sample), Converges p.1 p.2

/-- The external input is the lattice restriction of DV26, Corollary 16.1
and Lemma 16.2(i), using Proposition 6.7 and Lemma 7.2. In particular this
input makes no assertion about resampling, interpolation or stationarity. -/
def Input (ν : ProbabilityMeasure Landscape.Field) : Prop :=
  ∃ P, Coupled ν P

end LPP.DV
