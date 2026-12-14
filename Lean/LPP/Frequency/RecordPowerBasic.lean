module

public import LPP.Frequency.RecordDecay
public import LPP.Frequency.RatioBasic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Cost and width estimates at dyadic heights below a record, p. 83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The height form of (5.4) gives the lower bound on the cost ratio without a record. -/
theorem dyadic_cost_lower (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ η c : ℝ, η ∈ Ioo (0:ℝ) 1 ∧ 0 < c ∧ ∀ p ∈ Icc p₀ p₁, ∀ m j : ℕ, m ≤ j →
      c * (2:ℝ)^(-(1-η)*((j:ℝ)-m)) ≤ F μ p m / F μ p j := by
  obtain ⟨C,η,hC,hη,h⟩ := Growth.height_power hμ hp₀ hI
  refine ⟨η,C⁻¹,hη,by positivity,?_⟩
  intro p hp m j hmj
  have hp' := hp₀.trans_le hp.1
  have hf : F μ p j / F μ p m ≤ C * ((2:ℝ)^((j:ℝ)-m))^(1-η) := by
    rw [← dyadic_ratio_eq, div_le_iff₀ (F_pos hμ hp' m)]
    exact h p hp (dyadic_pos m) (dyadic_pos j) (pow_le_pow_right₀ (by norm_num) hmj)
  have hh := inv_anti₀ (div_pos (F_pos hμ hp' j) (F_pos hμ hp' m)) hf
  rw [inv_div, mul_inv, ← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2),
    mul_comm _ (1 - η)] at hh
  rw [neg_mul, Real.rpow_neg (by norm_num : (0:ℝ) ≤ 2)]
  exact hh

/-- Undo the running width maximum and use the record bound to estimate costs. -/
theorem dyadic_record_upper (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ d C : ℝ, 0 < d ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ},
      IsRecord μ p (dyadic_pos j) α B → ∀ m : ℕ, m ≤ j →
        F μ p m / F μ p j ≤ C * (2:ℝ)^(-(d*α)*((j:ℝ)-m)) ∧
        W μ p m / W μ p j ≤ C * (2:ℝ)^(-d*((j:ℝ)-m)) := by
  obtain ⟨d,D,hd,hD,hw⟩ := record_decay hμ hp₀ hI hα hB
  obtain ⟨U,hU,hf⟩ := record_cost hμ hp₀ hI hα hB
  obtain ⟨K,hK,hk⟩ := Wbar_le hμ hp₀ hI
  have hK' := zero_lt_one.trans_le hK
  refine ⟨d,max (U*D^α) (K*D),hd,by positivity,?_⟩
  intro p hp j hrec m hm
  have hp' := hp₀.trans_le hp.1
  have ht := hw p hp hrec m hm
  constructor
  · have ha := Real.rpow_le_rpow
      (div_nonneg (Wbar_pos hμ hp' m).le (Wbar_pos hμ hp' j).le) ht hα.1.le
    rw [Real.mul_rpow hD.le (by positivity), ← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2),
      show -d*((j:ℝ)-m)*α = -(d*α)*((j:ℝ)-m) by ring] at ha
    have hx : F μ p m / F μ p j ≤ U * (Wbar μ p m / Wbar μ p j)^α := by
      rw [div_le_iff₀ (F_pos hμ hp' j), mul_right_comm]
      exact hf p hp hrec m hm
    refine (hx.trans (mul_le_mul_of_nonneg_left ha hU.le)).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity)
  · have hx : W μ p m / W μ p j ≤ K * (Wbar μ p m / Wbar μ p j) := by
      rw [← mul_div_assoc, div_le_div_iff₀ (W_pos hμ hp' j) (Wbar_pos hμ hp' j)]
      refine (mul_le_mul (W_le_Wbar μ p m) (hk p hp j)
        (Wbar_pos hμ hp' j).le (Wbar_pos hμ hp' m).le).trans_eq ?_
      ring
    refine (hx.trans (mul_le_mul_of_nonneg_left ht hK'.le)).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity)

end LPP.Frequency
