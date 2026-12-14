module

public import LPP.Slab.RecordBasic
public import LPP.Growth.Proposition
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Stability of a record under bounded changes of height, p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B K : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
include hμ hp₀ hI

/-- A one-sided comparison of heights gives the same comparison of
widths and costs, without requiring a record. -/
theorem scales_of_height_le (K : ℝ) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H h : ℤ} (hH : 0 < H) (hh : 0 < h),
      (h:ℝ) ≤ K*H →
        (width μ p hh:ℝ) ≤ C * width μ p hH ∧ costScale μ p hh ≤ C * costScale μ p hH := by
  obtain ⟨c,D,η,β,hc,hD,hη,_,h⟩ := Growth.proposition_5_2 hμ hp₀ hI
  let C := max 1 (max c⁻¹ (D*K))
  have hc' : c⁻¹ ≤ C := le_trans (le_max_left ..) (le_max_right ..)
  have hD' : D*K ≤ C := le_trans (le_max_right ..) (le_max_right ..)
  refine ⟨C,le_max_left ..,?_⟩
  intro p hp H m hH hm hle
  have hp' := hp₀.trans_le hp.1
  have hw (k : ℤ) (hk : 0 < k) : 0 < (width μ p hk:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hA := costScale_pos hμ hp' hH
  rcases le_total m H with hmH | hmH
  · obtain ⟨hl,_,ha,_⟩ := h p hp hm hH hmH
    constructor
    · refine le_trans ?_ (mul_le_mul_of_nonneg_right hc' (hw H hH).le)
      rw [le_inv_mul_iff₀ hc]
      exact (le_div_iff₀ (hw m hm)).mp hl
    · refine le_trans ?_ (mul_le_mul_of_nonneg_right hc' hA.le)
      rw [le_inv_mul_iff₀ hc]
      exact (le_div_iff₀ (costScale_pos hμ hp' hm)).mp ha
  · obtain ⟨_,hu,_,ha⟩ := h p hp hH hm hmH
    have h₁ : 1 ≤ (m:ℝ)/H := (one_le_div (Int.cast_pos.mpr hH)).mpr (Int.cast_le.mpr hmH)
    have h₂ := (div_le_iff₀ (Int.cast_pos.mpr hH)).mpr hle
    have hr := Real.rpow_le_rpow_of_exponent_le h₁
      (show 1 - η ≤ 1 by linarith only [hη.1])
    rw [Real.rpow_one] at hr
    constructor
    · exact (div_le_iff₀ (hw H hH)).mp
        (hu.trans ((mul_le_mul_of_nonneg_left h₂ hD.le).trans hD'))
    · exact (div_le_iff₀ hA).mp (ha.trans
        ((mul_le_mul_of_nonneg_left ((min_le_left ..).trans (hr.trans h₂)) hD.le).trans hD'))

/-- Transport (6.8) using just the width of the new height from above
and the scale there from below. -/
theorem record_transfer (hα : 0 ≤ α) (hB : 1 ≤ B) (hK : 1 ≤ K) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H h : ℤ} (hH : 0 < H) (hh : 0 < h),
      IsRecord μ p hH α B → (width μ p hh:ℝ) ≤ K * width μ p hH →
        costScale μ p hH ≤ K * costScale μ p hh → IsRecord μ p hh α D := by
  obtain ⟨C,hC,h⟩ := record_extend hμ hp₀ hI hα hB hK
  refine ⟨C*K^α*K,one_le_mul_of_one_le_of_one_le
    (one_le_mul_of_one_le_of_one_le hC (Real.one_le_rpow hK hα)) hK,?_⟩
  intro p hp H m hH hm hrec hw ha r hr hu
  have hp' := hp₀.trans_le hp.1
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hw' : 0 < (width μ p hm:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hr' := zero_lt_one.trans_le hr
  have hK' := zero_lt_one.trans_le hK
  have hC' := zero_lt_one.trans_le hC
  have hu' : r / width μ p hH ≤ K * (r / width μ p hm) := by
    rw [← mul_div_assoc, div_le_div_iff₀ hW hw']
    exact (mul_le_mul_of_nonneg_left hw hr'.le).trans_eq (by ring)
  have hf := Real.rpow_le_rpow (by positivity) hu' hα
  rw [Real.mul_rpow hK'.le (by positivity)] at hf
  refine (h p hp hH hrec r hr (hu.trans hw)).trans ?_
  refine (mul_le_mul (mul_le_mul_of_nonneg_left hf hC'.le) ha
    (costScale_pos hμ hp' hH).le (by positivity)).trans_eq ?_
  ring

/-- A comparable height is a record with the same exponent and a
uniformly enlarged constant. -/
theorem record_comparable (hα : 0 ≤ α) (hB : 1 ≤ B) (K : ℝ) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H h : ℤ} (hH : 0 < H) (hh : 0 < h),
      IsRecord μ p hH α B → (h:ℝ) ≤ K * H → (H:ℝ) ≤ K * h → IsRecord μ p hh α D := by
  obtain ⟨C,hC,h⟩ := scales_of_height_le hμ hp₀ hI K
  obtain ⟨D,hD,hd⟩ := record_transfer hμ hp₀ hI hα hB hC
  exact ⟨D,hD,fun p hp _ _ hH hm hr h₁ h₂ =>
    hd p hp hH hm hr (h p hp hH hm h₁).1 (h p hp hm hH h₂).2⟩

end LPP.Slab
