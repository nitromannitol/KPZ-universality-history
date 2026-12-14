module

public import LPP.LimitCut.Round
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The lattice input for localization in strips, p. 149 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StripLaw

open Landscape TightGrid LimitCut

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b h r y : ℝ}
  {N : ℕ} {S : Finset ℝ}

def strip (N : ℕ) (v β h r y : ℝ) : Set Site :=
  {a | |pos N v β a / h^(2/3:ℝ) - y| ≤ r}

def agree (N : ℕ) (v α β d b h r y : ℝ) (ω η : Site → ℝ) : Prop :=
  ∀ z : ℝ, |z| ≤ r/2 →
    value N α d b ω (snap N v β 0 (h^(2/3:ℝ)*(y+z))) (snap N v β h (h^(2/3:ℝ)*y)) =
    value N α d b η (snap N v β 0 (h^(2/3:ℝ)*(y+z))) (snap N v β h (h^(2/3:ℝ)*y))

def Good (μ : Measure ℝ) [IsProbabilityMeasure μ] (v α β d b : ℝ) : Prop :=
  ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ h > (0:ℝ), ∀ r ≥ (1:ℝ), ∀ y : ℝ,
    ∀ᶠ N : ℕ in atTop, ∃ E : Set (Site → ℝ), MeasurableSet E ∧
      (iid μ).real Eᶜ ≤ C * Real.exp (-c*r) ∧
      ∀ ω ∈ E, ∀ η ∈ E, EqOn ω η (strip N v β h r y) → agree N v α β d b h r y ω η

end LPP.StripLaw
