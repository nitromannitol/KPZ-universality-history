module

public import LPP.Nearby.LowerMassScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Choosing an integer height for the mass lower bound, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Shape LowerTail Growth Slab Frequency

private theorem choose_larger_height {η K u : ℝ} {H : ℤ}
    (hη : 0 < η) (hK : 1 ≤ K) (hu : u ∈ Ioc (0:ℝ) 1) (hH : 0 < H) :
    ∃ U : ℤ, H ≤ U ∧ K / ((U:ℝ)/H)^η ≤ u ∧
      (U:ℝ) * u^(1/η) ≤ 2*K^(1/η)*H := by
  let P := 1/η
  let t := (K/u)^P
  have hu' := hu.1
  have ht : 1 ≤ t := Real.one_le_rpow ((one_le_div hu').mpr (hu.2.trans hK))
    (by unfold P; positivity)
  have hh : 1 ≤ (H:ℝ) := by exact_mod_cast (show (1:ℤ) ≤ H from hH)
  have hpos := zero_lt_one.trans_le hh
  let U := ⌈(H:ℝ)*t⌉
  have hlo : (H:ℝ)*t ≤ U := Int.le_ceil _
  have hh' := (le_mul_of_one_le_right hpos.le ht).trans hlo
  have hhi : (U:ℝ) ≤ 2*(H*t) := by
    have h' : (U:ℝ) < (H:ℝ)*t+1 := Int.ceil_lt_add_one _
    linarith only [h',one_le_mul_of_one_le_of_one_le hh ht]
  refine ⟨U,Int.cast_le.mp hh',?_,?_⟩
  · have ht' := (le_div_iff₀' hpos).mpr hlo
    have hp := Real.rpow_le_rpow (zero_le_one.trans ht) ht' hη.le
    have hk := zero_lt_one.trans_le hK
    unfold t P at hp
    rw [← Real.rpow_mul (by positivity),one_div, inv_mul_cancel₀ hη.ne',Real.rpow_one] at hp
    have hU := hpos.trans_le hh'
    rw [div_le_iff₀ (by positivity)]
    exact (div_le_iff₀' hu').mp hp
  · have huP : 0 < u^P := Real.rpow_pos_of_pos hu' P
    refine (mul_le_mul_of_nonneg_right hhi huP.le).trans_eq ?_
    unfold t
    rw [Real.div_rpow (zero_le_one.trans hK) hu'.le]
    change 2*((H:ℝ)*(K^P/u^P))*u^P = 2*K^P*H
    field_simp

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- Choose a sublevel with enough length whose larger label interval
in (6.26) fits into the prescribed interval. -/
theorem lower_mass_level (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ c P : ℝ, 0 < c ∧ 0 < P ∧
      ∀ z ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), IsRecord μ z hH α B →
      ∀ u ∈ Ioc (0:ℝ) 1, ∃ s : ℝ, 0 < s ∧
        4*s/sublevelLength μ z s ≤ u*costPerWidth μ z hH ∧
        c*u^P*((width μ z hH:ℝ)/H) ≤ sublevelLength μ z s / 4 := by
  obtain ⟨K,d,η,hK,hd,hη,h⟩ := radius_above_record hμ hp₀ hI hα hB
  let P := 1/η
  have hP : 0 < P := by unfold P; positivity
  have hK' := zero_lt_one.trans_le hK
  refine ⟨d/(2*K^P),P,by positivity,hP,?_⟩
  intro z hz H hH hr u hu
  obtain ⟨U,hle,ht,hu'⟩ := choose_larger_height hη hK hu hH
  have hU := hH.trans_le hle
  obtain ⟨hl,hhi⟩ := h z hz hH hU hle hr
  have hz' := hp₀.trans_le hz.1
  have hW : 0 < (width μ z hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hz' le_rfl)
  have hA : 0 < costPerWidth μ z hH := div_pos (costScale_pos hμ hz' hH) hW
  refine ⟨_,scaleSlope_pos hμ hz' hU,hhi.trans (mul_le_mul_of_nonneg_right ht hA.le),?_⟩
  refine le_trans ?_ hl
  rw [div_mul_eq_mul_div,div_mul_div_comm,← mul_div_assoc d,div_le_div_iff₀
    (by positivity) (by positivity)]
  linarith only [mul_le_mul_of_nonneg_left hu' (mul_pos hd hW).le]

end LPP.Nearby
