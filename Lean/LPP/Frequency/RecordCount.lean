module

public import LPP.Frequency.RecordCountBasic
public import LPP.Frequency.RecordDecay
import Mathlib.Tactic.Positivity

/-! # The number of earlier records at exponent α/2, equation (6.21) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real
open scoped Classical

namespace LPP.Frequency
open Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}
variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
include hμ hp₀ hI hα hB

theorem record_count_Ioc :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ},
      IsRecord μ p (dyadic_pos j) α B → ∀ m : ℕ, m ≤ j →
        c*((j:ℝ)-m) - C ≤ ((((Finset.Ioc m j).filter (· ∈ records μ p (α/2))).card) : ℝ) := by
  obtain ⟨D,hD,hf⟩ := record_cost hμ hp₀ hI hα hB
  obtain ⟨d,K,hd,hK,hw⟩ := record_decay hμ hp₀ hI hα hB
  have h₂ := log_pos (by norm_num : (1:ℝ) < 2)
  have h₄ := log_pos (by norm_num : (1:ℝ) < 4)
  have ha := hα.1
  refine ⟨α/2*d*log 2 / log 4, (|log D| + α/2*|log K| + 1) / log 4,
    by positivity, by positivity, ?_⟩
  intro p hp j hrec m hm
  exact record_count_point hμ (hp₀.trans_le hp.1) ha hD hK hm
    (hf p hp hrec) (hw p hp hrec m hm)

/-- Equation (6.21), including both endpoints of the interval. -/
theorem record_count :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ},
      IsRecord μ p (dyadic_pos j) α B → ∀ m : ℕ, m ≤ j →
        c*((j:ℝ)-m) - C ≤ ((((Finset.Icc m j).filter (· ∈ records μ p (α/2))).card) : ℝ) := by
  obtain ⟨c,C,hc,hC,h⟩ := record_count_Ioc hμ hp₀ hI hα hB
  refine ⟨c,C,hc,hC,?_⟩
  intro p hp j hrec m hm
  refine (h p hp hrec m hm).trans (Nat.cast_le.mpr (Finset.card_le_card ?_))
  intro i hi
  obtain ⟨hi,hr⟩ := Finset.mem_filter.mp hi
  obtain ⟨h₁,h₂⟩ := Finset.mem_Ioc.mp hi
  exact Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨h₁.le,h₂⟩,hr⟩

end LPP.Frequency
