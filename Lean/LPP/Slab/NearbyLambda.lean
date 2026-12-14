module

public import LPP.Slab.NearbyScaleCompare
public import LPP.Growth.Width

/-! # Lemma 6.1 at every prescribed width, p. 71 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- Changing the label costs at most a constant times the scale at the
new label plus the change of label times the prescribed width. -/
theorem Λ_nearby (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ b ∈ Icc p₀ p₁, ∀ p ∈ Icc p₀ p₁, ∀ {r : ℝ}, 1 ≤ r →
      Λ μ b r ≤ C * (Λ μ p r + |p-b| * r) :=
  Λ_nearby_of_doubling hμ hp₀ hI (Growth.ratio_doubling hμ hp₀ hI)

end LPP.Slab
