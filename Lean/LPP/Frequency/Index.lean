module

public import LPP.Frequency.IndexBasic
public import LPP.Growth.PositiveWidth
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! # From dyadic records to records at arbitrary widths, p. 82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p a b : ℝ} {i j m : ℕ}

theorem entry_le_iff (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) :
    entry μ p a i ≤ entry μ p a j ↔ F μ p i ≤ (Wbar μ p i / Wbar μ p j)^a * F μ p j := by
  have hi := Wbar_pos hμ hp i
  have hj := Wbar_pos hμ hp j
  rw [entry,entry,div_le_div_iff₀ (by positivity) (by positivity),
    Real.div_rpow hi.le hj.le,div_mul_eq_mul_div,le_div_iff₀ (by positivity),
    mul_comm _ (F μ p j)]

theorem F_ratio_le_lastIndex (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (a : ℝ)
    (hi : i ≤ m) :
    F μ p i / F μ p (lastIndex μ p a m) ≤ (Wbar μ p i / Wbar μ p (lastIndex μ p a m))^a :=
  (div_le_iff₀ (F_pos hμ hp _)).mpr
    ((entry_le_iff hμ hp).mp (entry_le_lastIndex μ p a hi))

/-- Decreasing the exponent enlarges the set of records. -/
theorem records_antitone (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) :
    Antitone (records μ p) := by
  intro a b hab j hj i hi
  have hj' := Wbar_pos hμ hp j
  apply (entry_le_iff hμ hp).mpr
  refine ((entry_le_iff hμ hp).mp (hj i hi)).trans ?_
  exact mul_le_mul_of_nonneg_right (Real.rpow_le_rpow_of_exponent_ge
    (div_pos (Wbar_pos hμ hp i) hj') ((div_le_one hj').mpr (Wbar_mono μ p hi)) hab)
    (F_pos hμ hp j).le

theorem gap_mono (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hab : a ≤ b) (m : ℕ) :
    gap μ p a m ≤ gap μ p b m :=
  Nat.sub_le_sub_left (le_lastIndex μ p a (lastIndex_le μ p b m)
    (records_antitone hμ hp hab (lastIndex_mem μ p b m))) _

theorem Wbar_le (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ p ∈ Icc p₀ p₁, ∀ j : ℕ, Wbar μ p j ≤ C * W μ p j := by
  obtain ⟨C,_,hw⟩ := Growth.short_width_le hμ hp₀ hI
  refine ⟨max 1 C,le_max_left ..,?_⟩
  intro p hp j
  refine Wbar_le_of_forall_le μ p fun i hi => ?_
  exact (hw p hp (dyadic_pos i) (dyadic_pos j)
    (pow_le_pow_right₀ (by norm_num) hi)).trans
    (mul_le_mul_of_nonneg_right (le_max_right ..) (W_pos hμ (hp₀.trans_le hp.1) j).le)

/-- Every dyadic record gives (6.8), with a single constant for all
exponents between zero and one. -/
theorem record_of_mem (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ B : ℝ, 1 ≤ B ∧ ∀ p ∈ Icc p₀ p₁, ∀ {a : ℝ}, a ∈ Icc (0:ℝ) 1 →
      ∀ {j : ℕ}, j ∈ records μ p a → IsRecord μ p (dyadic_pos j) a B := by
  obtain ⟨C,hC,hw⟩ := Wbar_le hμ hp₀ hI
  obtain ⟨D,hD,hh⟩ := height_bounds hμ hp₀ hI
  have hB := one_le_mul_of_one_le_of_one_le hC hD
  refine ⟨C*D,hB,?_⟩
  intro p hp a ha j hj r hr hrj
  have hp' := hp₀.trans_le hp.1
  let i := exponent μ p r
  have hi : i ≤ j := exponent_le hrj
  have hf := (entry_le_iff hμ hp').mp (hj i hi)
  have hc : Wbar μ p i ≤ C * D * r := by
    rw [mul_assoc]
    exact (hw p hp i).trans (mul_le_mul_of_nonneg_left
      (hh p hp r hr).2.2 (zero_le_one.trans hC))
  have hwi := Wbar_pos hμ hp' i
  have hwj := W_pos hμ hp' j
  have hr' := zero_lt_one.trans_le hr
  have he : Wbar μ p i / Wbar μ p j ≤ C * D * (r / W μ p j) := by
    rw [← mul_div_assoc]
    exact div_le_div₀ (hwi.le.trans hc) hc hwj (W_le_Wbar μ p j)
  refine hf.trans (mul_le_mul_of_nonneg_right ?_ (F_pos hμ hp' j).le)
  have ht := Real.rpow_le_rpow (div_nonneg hwi.le (Wbar_pos hμ hp' j).le) he ha.1
  rw [Real.mul_rpow (zero_le_one.trans hB) (by positivity)] at ht
  refine ht.trans (mul_le_mul_of_nonneg_right ?_ (by positivity))
  exact (Real.rpow_le_rpow_of_exponent_le hB ha.2).trans_eq (Real.rpow_one _)

end LPP.Frequency
