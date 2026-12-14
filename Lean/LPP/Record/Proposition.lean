module

public import LPP.Record.Gain
public import LPP.Record.Multiple
public import LPP.Record.Growth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Growth above a record, Proposition 6.7, pp. 79–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary Directional Shape Profile LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The comparison at integer multiples of a sufficiently large record. -/
theorem multiple_growth (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    MultipleGrowth μ p₀ p₁ α B := by
  apply multiple_growth_of_gain hμ hp₀ hI hα hB
  intro C p D F ρ R c H q hp r hH hq hT hc hi hh
  exact test_gain hμ hp r hH hq hT hc hi hh

/-- The same exponent works for all record parameters. -/
theorem proposition_6_7_uniform (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ β : ℝ, β ∈ Ioo (1/2:ℝ) 1 ∧ ∀ α ∈ Ioo (0:ℝ) 1, ∀ B ≥ 1,
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H T : ℤ} (hH : 0 < H) (hT : 0 < T), H ≤ T →
      IsRecord μ p hH α B →
        let w := (width μ p hT:ℝ) / width μ p hH
        let a := costScale μ p hT / costScale μ p hH
        (T:ℝ)/H ≤ C*w*a^2 ∧ c*((T:ℝ)/H)^(1/(1+2*β)) ≤ w := by
  obtain ⟨β,hβ,h⟩ := growth_uniform hμ hp₀ hI
  exact ⟨β,hβ,fun α ha B hb => h α B (multiple_growth hμ hp₀ hI ha hb)⟩

/-- Proposition 6.7, both inequalities in (6.15) for every T ≥ H. -/
theorem proposition_6_7 (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ c C β : ℝ, 0 < c ∧ 0 < C ∧ β ∈ Ioo (1/2:ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H T : ℤ} (hH : 0 < H) (hT : 0 < T), H ≤ T →
      IsRecord μ p hH α B →
        let w := (width μ p hT:ℝ) / width μ p hH
        let a := costScale μ p hT / costScale μ p hH
        (T:ℝ)/H ≤ C*w*a^2 ∧ c*((T:ℝ)/H)^(1/(1+2*β)) ≤ w :=
  growth_of_multiple hμ hp₀ hI (multiple_growth hμ hp₀ hI hα hB)

end LPP.Record
