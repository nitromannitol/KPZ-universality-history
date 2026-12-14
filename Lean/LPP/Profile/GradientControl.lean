module

public import LPP.Profile.MiddleSandwich

/-! # One measurable majorant for all middle inputs at a given edge -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Profile
open Stationary

/-- The majorant is chosen before the lift or the input. This avoids
measurability questions about suprema over families of profiles. -/
def GradientControl (ν : ProbabilityMeasure State) (d : ℝ) (n : ℕ) (R : ℝ) : Prop :=
  ∀ i : ℤ, 2 * |i| + 2 ≤ (n : ℤ) → ∃ E : State → ℝ, Measurable E ∧
    (∀ σ, 0 ≤ E σ) ∧ eLpNorm E 2 (ν : Measure State) ≤ ENNReal.ofReal R ∧
    ∀ᵐ σ ∂(ν : Measure State), ∀ a : ℝ, |a| ≤ 1/8 →
      ∀ m : Row, Middle d a (pinned (-(n:ℤ)) σ) m →
        |(Qs (later n σ) n m (i+1) - Qs (later n σ) n m i) - pinnedGradient n σ i| ≤ E σ

end LPP.Profile
