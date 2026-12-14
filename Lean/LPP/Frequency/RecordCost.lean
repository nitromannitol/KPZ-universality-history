module

public import LPP.Frequency.Index
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Cost at earlier dyadic scales below a record, p. 83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Express the bound (6.8) in terms of the running maximum of dyadic widths. -/
theorem record_cost (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ},
      IsRecord μ p (dyadic_pos j) α B → ∀ i : ℕ, i ≤ j →
        F μ p i ≤ C * F μ p j * (Wbar μ p i / Wbar μ p j)^α := by
  obtain ⟨K,hK,h⟩ := Wbar_le hμ hp₀ hI
  obtain ⟨D,hD,hd⟩ := record_scale_le hμ hp₀ hI hα.1.le hB hK
  have hK' := zero_lt_one.trans_le hK
  have hD' := zero_lt_one.trans_le hD
  refine ⟨D*K^α,by positivity,?_⟩
  intro p hp j hrec i hi
  have hp' := hp₀.trans_le hp.1
  have hu := (W_le_Wbar_of_le μ p hi).trans (h p hp j)
  have ht : F μ p i / F μ p j ≤ D * (W μ p i / W μ p j)^α :=
    hd p hp (dyadic_pos j) (dyadic_pos i) hrec hu
  have hw : W μ p i / W μ p j ≤ K * (Wbar μ p i / Wbar μ p j) := by
    rw [← mul_div_assoc, div_le_div_iff₀ (W_pos hμ hp' j) (Wbar_pos hμ hp' j)]
    refine (mul_le_mul (W_le_Wbar μ p i) (h p hp j)
      (Wbar_pos hμ hp' j).le (Wbar_pos hμ hp' i).le).trans_eq ?_
    ring
  have he := Real.rpow_le_rpow (div_nonneg (W_pos hμ hp' i).le (W_pos hμ hp' j).le)
    hw hα.1.le
  rw [Real.mul_rpow hK'.le (div_nonneg (Wbar_pos hμ hp' i).le (Wbar_pos hμ hp' j).le)] at he
  refine ((div_le_iff₀ (F_pos hμ hp' j)).mp
    (ht.trans (mul_le_mul_of_nonneg_left he hD'.le))).trans_eq ?_
  ring

end LPP.Frequency
