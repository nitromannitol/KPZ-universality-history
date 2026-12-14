module

public import LPP.Frequency.Selection
public import LPP.Frequency.Index
public import LPP.Growth.Height
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A short record for approximating nearly optimal paths, p. 99 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ApproxScale
open Slab Frequency LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The record constant at the new exponent is fixed before the choice
of L or any threshold for the short height. -/
theorem select_record (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ B' P C η : ℝ, 1 ≤ B' ∧ 0 < P ∧ 1 ≤ C ∧ η ∈ Ioo (0:ℝ) 1 ∧
      ∀ L : ℝ, 2 ≤ L → ∀ H₀ : ℤ, 0 < H₀ → ∃ T₀ : ℤ, 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ (H : ℤ) (hH : 0 < H) (M : ℕ), H₀ ≤ H ∧ IsRecord μ p hH (α/2) B' ∧
        0 < M ∧ (M:ℤ)*H ≤ T ∧ T < ((M:ℤ)+1)*H ∧ L-1 ≤ (M:ℝ) ∧
        (M:ℝ) ≤ 2*L^P ∧ (T:ℝ)/(2*L^P) ≤ H ∧
        (width μ p hT:ℝ) ≤ 2*(M:ℝ)*width μ p hH ∧
        costScale μ p hT ≤ C*(M:ℝ)^(1-η)*costScale μ p hH := by
  obtain ⟨B',hB',hrec⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨P,hP,hsel⟩ := select_height hμ hp₀ hI hα hB
  obtain ⟨K,η,hK,hη,hpow⟩ := Growth.height_power hμ hp₀ hI
  refine ⟨B',P,max 1 (K*2^(1-η)),η,hB',hP,le_max_left ..,hη,?_⟩
  intro L hL H₀ hH₀
  have hL₁ := one_le_two.trans hL
  have hL' := zero_lt_one.trans_le hL₁
  have h₀ : (1:ℝ) ≤ H₀ := by exact_mod_cast (show 1 ≤ H₀ from hH₀)
  let T₀ := ⌈(H₀:ℝ)*(2*L^P)⌉
  have hs : 2*L^P ≤ (H₀:ℝ)*(2*L^P) :=
    le_mul_of_one_le_left (by positivity) h₀
  refine ⟨T₀,Int.ceil_pos.mpr (lt_of_lt_of_le (by positivity) hs),?_⟩
  intro p hp T hT ht hr
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have ht' : (H₀:ℝ)*(2*L^P) ≤ T := Int.ceil_le.mp ht
  obtain ⟨l,hl,hlo,hhi,hw⟩ := hsel p hp hT hr L hL (hs.trans ht')
  let H : ℤ := 2^l
  have hH : 0 < H := dyadic_pos l
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hα' : α/2 ∈ Icc (0:ℝ) 1 :=
    ⟨(half_pos hα.1).le,by linarith only [hα.2]⟩
  have hh : (H:ℝ) = 2^l := by simp [H]
  rw [← hh] at hlo hhi hw
  have hg : (H₀:ℝ) ≤ H := ((le_div_iff₀ (by positivity)).mpr ht').trans hlo
  have hHT : H ≤ T := by exact_mod_cast hhi.trans (div_le_self hT'.le hL₁)
  let M := ⌊(T:ℝ)/H⌋₊
  have hm : (M:ℝ) ≤ (T:ℝ)/H := Nat.floor_le (by positivity)
  have hm' : (T:ℝ)/H < (M:ℝ)+1 := Nat.lt_floor_add_one _
  have hlow : L ≤ (T:ℝ)/H := (le_div_iff₀' hH').mpr ((le_div_iff₀ hL').mp hhi)
  have hm₁ : 1 ≤ (M:ℝ) := by linarith only [hL,hm',hlow]
  have hm₂ : (T:ℝ)/H ≤ 2*(M:ℝ) := by linarith only [hm',hm₁]
  refine ⟨H,hH,M,by exact_mod_cast hg,hrec p hp hα' hl,
    Nat.cast_pos.mp (zero_lt_one.trans_le hm₁),?_,?_,?_,?_,hlo,?_,?_⟩
  · exact_mod_cast (le_div_iff₀ hH').mp hm
  · exact_mod_cast (div_lt_iff₀ hH').mp hm'
  · linarith only [hlow,hm']
  · refine hm.trans ?_
    rw [div_le_iff₀' hH']
    exact (div_le_iff₀ (by positivity)).mp hlo
  · have hw' : (width μ p hT:ℝ)/T ≤ (width μ p hH:ℝ)/H :=
      (le_mul_of_one_le_left (by positivity) hL₁).trans hw
    refine le_trans ?_ (mul_le_mul_of_nonneg_right hm₂ (Nat.cast_nonneg _))
    rw [div_le_div_iff₀ hT' hH'] at hw'
    rw [div_mul_eq_mul_div,le_div_iff₀ hH']
    exact hw'.trans_eq (mul_comm ..)
  · refine (hpow p hp hH hT hHT).trans
      (mul_le_mul_of_nonneg_right ?_ (costScale_pos hμ (hp₀.trans_le hp.1) hH).le)
    refine le_trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (by positivity) hm₂
      (sub_nonneg.mpr hη.2.le)) hK.le) ?_
    rw [Real.mul_rpow (by norm_num : (0:ℝ) ≤ 2) (Nat.cast_nonneg _),← mul_assoc]
    exact mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity)

end LPP.ApproxScale
