module

public import LPP.Priced.Oscillation
public import LPP.RewardTrial.Exterior
public import LPP.Comparison.Measurable

/-! # One connection and its two windows, pp. 106–107 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Connection
open Layer Priced BlockDensity LocalKernel RewardTubes

structure Side where
  input : Finset ℤ
  output : Finset ℤ
  tube : Set Site

namespace Side

def sites (L : Side) (s t : ℤ) := L.tube ∩ layers s t

def Lists (L : Side) (X : Prices) : Prop :=
  X.input ⊆ L.input ∧ X.output ⊆ L.output

/-- Both station windows are small on the connection scale and contained
in a fixed larger window. The intercept may differ between the two sides. -/
def Fits (L : Side) (s t : ℤ) (v u R ν : ℝ) : Prop :=
  L.input.Nonempty ∧ L.output.Nonempty ∧ ∃ c x₀ x₁ : ℝ,
    (∀ i ∈ L.input, |x v c u (site i s)| ≤ R ∧ |x v c u (site i s)-x₀| ≤ ν) ∧
    (∀ j ∈ L.output, |x v c u (site j t)| ≤ R ∧ |x v c u (site j t)-x₁| ≤ ν)

def Escape (L : Side) (s t : ℤ) (d q F : ℝ) (ω : ArrayEnv) : Prop :=
  ∀ i ∈ L.input, ∀ j ∈ L.output, ∀ π : Path (site i s) (site j t),
    ¬ Stays L.tube π → π.centeredArrival ω d q < -3*F

def Agree (L : Side) (s t : ℤ) (d q : ℝ) (ω : ArrayEnv) : Prop :=
  ∀ i ∈ L.input, ∀ j ∈ L.output, ∃ π : Path (site i s) (site j t),
    Stays L.tube π ∧ K ω d q π.le = π.centeredArrival ω d q

def Flat (L : Side) (s t : ℤ) (d q F ξ y : ℝ) (ω : ArrayEnv) : Prop :=
  ∀ i ∈ L.input, ∀ j ∈ L.output, ∀ h : site i s ≤ site j t,
    |K ω d q h - y| ≤ ξ*F

def Restricted (L : Side) (s t : ℤ) (d q F ξ y : ℝ) (ω : ArrayEnv) : Prop :=
  ∀ i ∈ L.input, ∀ j ∈ L.output, ∃ π : Path (site i s) (site j t), Stays L.tube π ∧
    |π.centeredArrival ω d q - y| ≤ ξ*F ∧
    ∀ τ : Path (site i s) (site j t), Stays L.tube τ →
      τ.centeredArrival ω d q ≤ π.centeredArrival ω d q

/-- Prescription (8.9), in unscaled units. -/
def PricedHit (L : Side) (s t : ℤ) (d q F ξ : ℝ) (X : Prices) (E : Set ℝ)
    (ω : ArrayEnv) : Prop :=
  value X s t L.tube d q ω - X.m ∈ E ∧
    L.Flat s t d q F ξ (value X s t L.tube d q ω - X.m) ω

end Side

end LPP.Connection
