module

public import LPP.Frequency.Index
public import LPP.Growth.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Cost at the last dyadic record through m, (6.18), pp. 82–83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p a : ℝ}

theorem dyadic_ratio_eq (m n : ℕ) :
    (((2:ℤ)^n:ℤ) : ℝ) / ((2:ℤ)^m:ℤ) = (2:ℝ)^((n:ℝ)-m) := by
  rw [Real.rpow_sub (by norm_num : (0:ℝ) < 2), Real.rpow_natCast,Real.rpow_natCast]
  push_cast
  rfl

theorem gap_cast (μ : Measure ℝ) [IsProbabilityMeasure μ] (p a : ℝ) (m : ℕ) :
    (gap μ p a m:ℝ) = (m:ℝ) - lastIndex μ p a m :=
  Nat.cast_sub (lastIndex_le μ p a m)

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
include hμ hp₀ hI

/-- The entry at m need not itself be a record. -/
theorem F_ratio_last (ha : 0 ≤ a) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ m : ℕ,
      F μ p m / F μ p (lastIndex μ p a m) ≤ C * (W μ p m / W μ p (lastIndex μ p a m))^a := by
  obtain ⟨K,hK,h⟩ := Wbar_le hμ hp₀ hI
  have hK' := zero_lt_one.trans_le hK
  refine ⟨K^a,by positivity,?_⟩
  intro p hp m
  let j := lastIndex μ p a m
  have hp' := hp₀.trans_le hp.1
  have h₁ := W_pos hμ hp' m
  have h₂ := W_pos hμ hp' j
  have ht : Wbar μ p m / Wbar μ p j ≤ K * (W μ p m / W μ p j) := by
    rw [← mul_div_assoc]
    exact div_le_div₀ (by positivity) (h p hp m) h₂ (W_le_Wbar ..)
  refine (F_ratio_le_lastIndex hμ hp' a (le_refl m)).trans ?_
  rw [← Real.mul_rpow hK'.le (div_nonneg h₁.le h₂.le)]
  exact Real.rpow_le_rpow (div_nonneg (Wbar_pos hμ hp' m).le (Wbar_pos hμ hp' j).le) ht ha

/-- Both upper bounds at m relative to the preceding record. -/
theorem last_ratios (ha : 0 ≤ a) :
    ∃ D A : ℝ, 0 < D ∧ 0 < A ∧ ∀ p ∈ Icc p₀ p₁, ∀ m : ℕ,
      W μ p m / W μ p (lastIndex μ p a m) ≤ D * (2:ℝ)^(gap μ p a m:ℝ) ∧
      F μ p m / F μ p (lastIndex μ p a m) ≤ A * (2:ℝ)^(a*gap μ p a m) := by
  obtain ⟨D,hD,hd⟩ := Growth.width_linear_growth hμ hp₀ hI
  obtain ⟨K,hK,hk⟩ := F_ratio_last hμ hp₀ hI ha
  refine ⟨D,K*D^a,hD,by positivity,?_⟩
  intro p hp m
  have hp' := hp₀.trans_le hp.1
  let j := lastIndex μ p a m
  have hj := lastIndex_le μ p a m
  have ht : W μ p m / W μ p j ≤ D * (2:ℝ)^(gap μ p a m:ℝ) := by
    rw [gap_cast, ← dyadic_ratio_eq, div_le_iff₀ (W_pos hμ hp' j)]
    exact hd p hp (dyadic_pos j) (dyadic_pos m) (pow_le_pow_right₀ (by norm_num) hj)
  refine ⟨ht,(hk p hp m).trans ?_⟩
  have he := Real.rpow_le_rpow (div_nonneg (W_pos hμ hp' m).le (W_pos hμ hp' j).le) ht ha
  rw [Real.mul_rpow hD.le (by positivity),← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2),
    mul_comm _ a] at he
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left he hK.le

end LPP.Frequency

