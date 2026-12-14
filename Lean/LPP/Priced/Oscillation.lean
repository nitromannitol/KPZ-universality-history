module

public import LPP.Priced.OscillationWindows
public import LPP.Priced.Strip

/-! # Conditional oscillation of all kernel entries, Lemma 7.2, (7.7) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer BlockDensity Shape LowerTail Directional Contact Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R D ξ ε : ℝ}

/-- Simultaneous comparison with all stations close to the listed ones. -/
theorem oscillation (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hD : 2 ≤ D) (hξ : 0 < ξ) (hε : 0 < ε) :
    ∃ (ν : ℝ) (T₀ : ℤ), 0 < ν ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s →
        ∀ {E : Set ℝ}, MeasurableSet E → E ⊆ Icc (-D) D → 0 < volume E →
        let H := X.hit s t (Shape.slope μ p) (price μ p) (costScale μ p hT) E
        0 < (iid μ).real H ∧
          (iid μ).real ({ω | ¬ X.Oscillation μ p hT s₀ s t c R ν ξ ω} ∩ H) /
            (iid μ).real H ≤ ε :=
  oscillation_of_half hμ hp₀ hI hα hB hR hξ hε (half_conditional hμ hp₀ hI hα hB hR hD)

/-- Equation (7.7) for windows of radius at most ν, with independently
chosen centers u and z. All stations are covered, even those omitted
from the lists. The threshold and radius do not depend on the prices. -/
theorem oscillation_windows (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hR : 2 ≤ R) (hD : 2 ≤ D) (hξ : 0 < ξ) (hε : 0 < ε) :
    ∃ (ν : ℝ) (T₀ : ℤ), 0 < ν ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {s₀ s t : ℤ} {c : ℝ} {X : Prices},
        X.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t →
        (T:ℝ)/R ≤ (t:ℝ)-s →
        ∀ {E : Set ℝ}, MeasurableSet E → E ⊆ Icc (-D) D → 0 < volume E →
        ∀ u z : ℝ,
        (∀ i ∈ X.input, |x (fraction (ρ μ p)) c (width μ p hT) (site i s)-u| ≤ ν) →
        (∀ j ∈ X.output, |x (fraction (ρ μ p)) c (width μ p hT) (site j t)-z| ≤ ν) →
        let H := X.hit s t (Shape.slope μ p) (price μ p) (costScale μ p hT) E
        0 < (iid μ).real H ∧ 1-ε ≤
          (iid μ).real ({ω | X.CloseOnWindows μ p hT s₀ s t c R ν ξ u z ω} ∩ H) /
            (iid μ).real H :=
  oscillation_windows_of hμ hp₀ hI hα hB hR (oscillation hμ hp₀ hI hα hB hR hD hξ hε)

end LPP.Priced
