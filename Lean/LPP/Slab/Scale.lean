module

public import LPP.Slab.ScalePower
public import LPP.Growth.Width

/-! # Scaling with the prescribed slab width, (6.1)–(6.3) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)

include hμ hp₀ hI

/-- A one-sided comparison of widths controls the costs even if the
heights are not given in increasing order. -/
theorem width_comparison :
    ∃ C β : ℝ, 1 ≤ C ∧ β ∈ Ioo (1/2 : ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {m M : ℤ} (hm : 0 < m) (hM : 0 < M), ∀ {X : ℝ},
        1 ≤ X → (width μ p hM : ℝ) ≤ X * width μ p hm →
        costScale μ p hM ≤ C * X^β * costScale μ p hm :=
  width_comparison_of_doubling hμ hp₀ hI (Growth.ratio_doubling hμ hp₀ hI)

/-- The first pair of inequalities in (6.2), in multiplicative form. -/
theorem Λ_power :
    ∃ c C β : ℝ, 0 < c ∧ 1 ≤ C ∧ β ∈ Ioo (1/2 : ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {n N : ℝ}, 1 ≤ n → n ≤ N →
        c * Λ μ p n ≤ Λ μ p N ∧ Λ μ p N ≤ C * (N/n)^β * Λ μ p n :=
  Λ_power_of_doubling hμ hp₀ hI (Growth.ratio_doubling hμ hp₀ hI)

/-- Ratio form of the first estimate in (6.2). -/
theorem Λ_ratio :
    ∃ c C β : ℝ, 0 < c ∧ 1 ≤ C ∧ β ∈ Ioo (1/2 : ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {n N : ℝ}, 1 ≤ n → n ≤ N →
        c ≤ Λ μ p N / Λ μ p n ∧ Λ μ p N / Λ μ p n ≤ C * (N/n)^β :=
  Λ_ratio_of_doubling hμ hp₀ hI (Growth.ratio_doubling hμ hp₀ hI)

/-- Recovering the original cost at the original width, (6.3). -/
theorem Λ_width :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      costScale μ p hm ≤ C * Λ μ p (width μ p hm) ∧
      Λ μ p (width μ p hm) ≤ C * costScale μ p hm :=
  Λ_width_of_doubling hμ hp₀ hI (Growth.ratio_doubling hμ hp₀ hI)

end LPP.Slab
