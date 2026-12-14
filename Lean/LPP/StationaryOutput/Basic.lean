module

public import LPP.LimitCut.Round
public import LPP.Profile.LawUnique
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Tilt and stationary outputs at a moving time cut, pp. 151–152 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StationaryOutput

open Profile TightGrid Shape Contact Layer
open Stationary (State)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β v d b e m h y : ℝ} {N : ℕ} {T i j : ℤ}

def tilt (N : ℕ) (α β d m : ℝ) : ℝ :=
  d + scale N α * m / space N β

def terminal (N : ℕ) (v β h y : ℝ) : ℤ :=
  (LimitCut.snap N v β h y).1

def output (N : ℕ) (α d b : ℝ) (T j : ℤ) (s : State) : ℝ :=
  (H T s j - H 0 s 0 - d*j - b*T) / scale N α

@[fun_prop] theorem measurable_output (N : ℕ) (α d b : ℝ) (T j : ℤ) :
    Measurable (output N α d b T j) := by
  unfold output
  fun_prop

theorem terminal_eq (N : ℕ) (v β h y : ℝ) :
    terminal N v β h y = ⌊v*(N*h)+space N β*y⌋ := rfl

theorem terminal_site (N : ℕ) (v β h y : ℝ) :
    site (terminal N v β h y) ⌊N*h⌋ = LimitCut.snap N v β h y := rfl

end LPP.StationaryOutput
