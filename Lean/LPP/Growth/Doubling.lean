module

public import LPP.Growth.WidthRatio

/-! # Uniform growth threshold for the normalized width, p. 70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
namespace LPP.Growth
open LowerTail

def RatioDoubling (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ : ℝ) : Prop :=
  ∃ L : ℝ, 1 < L ∧ ∀ p ∈ Icc p₀ p₁, ∀ {a N : ℤ} (ha : 0 < a) (hN : 0 < N),
    a ≤ N → L * costScale μ p ha ≤ costScale μ p hN →
    2 * widthRatio μ p ha ≤ widthRatio μ p hN

end LPP.Growth
