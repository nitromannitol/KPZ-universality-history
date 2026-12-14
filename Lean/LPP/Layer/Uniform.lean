module

public import LPP.Layer.Spatial
public import LPP.Layer.UniformPairs
public import LPP.Layer.UniformCounted

/-! # Uniform control of all communicating scores, Proposition 7.1, p. 91 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Communication and both simultaneous estimates in (7.2). -/
theorem uniform_pairs (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ K P θ D c χ : ℝ, 1 ≤ K ∧ 1 ≤ P ∧ θ ∈ Ioc (0:ℝ) 1 ∧
      0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ R : ℝ, 2 ≤ R → K*R^P ≤ (T:ℝ) → ∀ (s : ℤ) (c₀ : ℝ),
        WindowCommunicates μ p hT s c₀ R ∧
        (iid μ).real {ω | ¬ UniformPairs μ p hT s c₀ R θ (K*R^P) ω} ≤
          D*Real.exp (-c*R^χ) :=
  uniform_pairs_of_spatial hμ hp₀ hI hα hB (spatial hμ hp₀ hI hα hB)

end LPP.Layer
