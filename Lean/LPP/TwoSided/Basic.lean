module

public import LPP.RecoveryBox.Proposition
public import LPP.BrownianGrid.Proposition
public import LPP.Landscape.Interpolation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Two-sided Brownian motion specified by uniform grids -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

def grid (L : ℝ) (n : ℕ) (w : C(ℝ,ℝ)) (i : Index n) := w ((i.val:ℝ)/L)

def walk (L : ℝ) (n : ℕ) (x : Edge n → ℝ) (i : Index n) := W n i.val x / Real.sqrt L

@[fun_prop] theorem continuous_grid (L : ℝ) (n : ℕ) : Continuous (grid L n) :=
  continuous_pi fun _ => continuous_eval_const _

@[fun_prop] theorem measurable_grid (L : ℝ) (n : ℕ) : Measurable (grid L n) :=
  (continuous_grid L n).measurable

@[fun_prop] theorem continuous_W (n : ℕ) (i : ℤ) : Continuous (W n i) := by
  unfold W
  fun_prop

@[fun_prop] theorem continuous_walk (L : ℝ) (n : ℕ) : Continuous (walk L n) :=
  continuous_pi fun i => (continuous_W n i.val).div_const _

@[fun_prop] theorem measurable_walk (L : ℝ) (n : ℕ) : Measurable (walk L n) :=
  (continuous_walk L n).measurable

/-- All two-sided uniform grids have the law of a centered Gaussian walk
with variance equal to elapsed time. -/
def IsBrownian (ν : ProbabilityMeasure C(ℝ,ℝ)) : Prop :=
  ∀ {L : ℝ}, 0 < L → ∀ n : ℕ, (ν : Measure C(ℝ,ℝ)).map (grid L n) =
    (normal (Edge n)).map (walk L n)

end LPP.TwoSided
