module

public import LPP.Frequency.Power
public import LPP.Growth.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # The two scales in a reward interval, (8.2), p. 103 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.RewardScale
open LowerTail Slab

/-- Ratios of scores and widths, from the long height to the short height. -/
structure Bounds (A W F u N η c C : ℝ) : Prop where
  low : c*N^(-1+η) ≤ min (F/A) (u/W)
  high : max (F/A) (u/W) ≤ C*N^(-η)
  gain : c*N^η ≤ F*W/(A*u)
  width : W/u ≤ C*N

private theorem gain_aux {x y t C K κ β : ℝ} (hx : 0 < x) (hy : 0 < y) (ht : 0 < t)
    (hC : 0 < C) (hK : 0 < K) (hβ : β < 1)
    (hw : x⁻¹ ≤ C*t^κ) (ha : y ≤ K*x^β) :
    ((C⁻¹)^(1-β)/K)*(t⁻¹)^(κ*(1-β)) ≤ x/y := by
  have he := inv_anti₀ (by positivity : 0 < x⁻¹) hw
  rw [inv_inv,mul_inv,← inv_rpow ht.le] at he
  have hr := rpow_le_rpow (by positivity) he (sub_nonneg.mpr hβ.le)
  rw [mul_rpow (by positivity) (by positivity),← rpow_mul (by positivity),
    rpow_sub hx,rpow_one] at hr
  calc
    _ = C⁻¹ ^ (1-β) * (t⁻¹)^(κ*(1-β))/K := by ring
    _ ≤ x/x^β/K := div_le_div_of_nonneg_right hr hK.le
    _ = x/(K*x^β) := by rw [div_div,mul_comm _ K]
    _ ≤ x/y := div_le_div_of_nonneg_left hx.le hy ha

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Only the longer height needs to be a record for the comparisons. -/
theorem scale_bounds (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ η c C : ℝ, η ∈ Ioo (0:ℝ) 1 ∧ 0 < c ∧ 1 ≤ C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ {s : ℤ} (hs : 0 < s), s ≤ T →
        Bounds (costScale μ p hT) (width μ p hT) (costScale μ p hs) (width μ p hs)
          ((T:ℝ)/s) η c C := by
  obtain ⟨κ,c,C,hκ,hc,hC,hr⟩ := Frequency.record_height_power hμ hp₀ hI hα hB
  obtain ⟨_,K,_,β,_,hK,_,hβ,hg⟩ := Growth.proposition_5_2 hμ hp₀ hI
  let η := κ*(1-β)
  have hη : 0 < η := mul_pos hκ.1 (sub_pos.mpr hβ.2)
  have hηκ : η ≤ κ := mul_le_of_le_one_right hκ.1.le (by linarith only [hβ.1])
  refine ⟨η,min c ((C⁻¹)^(1-β)/K),max 1 (max C K),
    ⟨hη,by linarith only [hηκ,hκ.2]⟩,by positivity,le_max_left ..,?_⟩
  intro p hp T hT hrec s hs hst
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hT
  have hF := costScale_pos hμ hp' hs
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hu : 0 < (width μ p hs:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hs' : 0 < (s:ℝ) := Int.cast_pos.mpr hs
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have ht := div_pos hs' hT'
  have hN := div_pos hT' hs'
  have hN₁ := (one_le_div hs').mpr (Int.cast_le.mpr hst)
  obtain ⟨hl,hh⟩ := hr p hp hs hT hst hrec
  obtain ⟨_,hw,_,ha⟩ := hg p hp hs hT hst
  have hgain := gain_aux (div_pos hW hu) (div_pos hA hF) ht hC hK hβ.2
    (by rw [inv_div]; exact (le_max_left ..).trans hh)
    (ha.trans (mul_le_mul_of_nonneg_left (min_le_right ..) hK.le))
  rw [inv_div] at hgain
  rw [show (s:ℝ)/T = ((T:ℝ)/s)⁻¹ from (inv_div ..).symm,
      inv_rpow hN.le,← rpow_neg hN.le, min_comm] at hl
  rw [show (s:ℝ)/T = ((T:ℝ)/s)⁻¹ from (inv_div ..).symm,
      inv_rpow hN.le,← rpow_neg hN.le, max_comm] at hh
  refine ⟨le_trans ?_ hl,hh.trans ?_,?_,hw.trans ?_⟩
  · exact mul_le_mul (min_le_left ..)
      (rpow_le_rpow_of_exponent_le hN₁ (by linarith only [hηκ])) (by positivity) hc.le
  · exact mul_le_mul ((le_max_left ..).trans (le_max_right ..))
      (rpow_le_rpow_of_exponent_le hN₁ (neg_le_neg hηκ)) (by positivity) (by positivity)
  · refine (mul_le_mul_of_nonneg_right (min_le_right ..) (by positivity : 0 ≤ ((T:ℝ)/s)^η)).trans
      (hgain.trans_eq ?_)
    field_simp
  · exact mul_le_mul_of_nonneg_right ((le_max_right ..).trans (le_max_right ..)) hN.le

end LPP.RewardScale
