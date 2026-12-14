module

public import LPP.Frequency.RecordDecayBound
public import LPP.Frequency.RecordCost

/-! # Running width decay before dyadic records, Lemma 6.9 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

theorem record_decay (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ},
      IsRecord μ p (dyadic_pos j) α B → ∀ m : ℕ, m ≤ j →
        Wbar μ p m / Wbar μ p j ≤ C * (2:ℝ)^(-c*((j:ℝ)-m)) := by
  obtain ⟨U,hU,h⟩ := record_cost hμ hp₀ hI hα hB
  exact record_decay_of_cost hμ hp₀ hI hα hU h

end LPP.Frequency
