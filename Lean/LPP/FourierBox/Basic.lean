module

public import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Characteristic transforms with a measurable mark -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.FourierBox

variable {E : Type*} [MeasurableSpace E] {P Q : Measure ((ℝ × ℝ) × E)}
  {δ r : ℝ}

def Λ (P : Measure ((ℝ × ℝ) × E)) (ψ : E → ℂ) (ξ ζ : ℝ) : ℂ :=
  ∫ w, Complex.exp (Complex.I * ((ξ*w.1.1 + ζ*w.1.2 : ℝ) : ℂ)) * ψ w.2 ∂P

def square (r : ℝ) : Set (ℝ × ℝ) := Icc (-r) r ×ˢ Icc (-r) r

def outside (r : ℝ) : Set ((ℝ × ℝ) × E) := {w | w.1 ∉ square r}

def Compares (P Q : Measure ((ℝ × ℝ) × E)) (δ : ℝ) : Prop :=
  ∀ ψ : E → ℂ, Measurable ψ → (∀ z, ‖ψ z‖ ≤ 1) → ∀ ξ ζ : ℝ,
    ‖Λ P ψ ξ ζ - Λ Q ψ ξ ζ‖ ≤ δ * Real.exp (-(ξ^2 + ζ^2))

theorem measurableSet_square (r : ℝ) : MeasurableSet (square r) :=
  measurableSet_Icc.prod measurableSet_Icc

theorem measurableSet_outside (r : ℝ) : MeasurableSet (outside (E:=E) r) :=
  ((measurableSet_square r).preimage measurable_fst).compl

end LPP.FourierBox
