module

public import LPP.BlockMaximum.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Power bounds for the block and smoothing errors, p. 138 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.BlockMaximum
open Stationary Profile RecoveryBox GaussianMax

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {n k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

variable {m x y ρ ε : ℝ}

theorem block_error (hx : 1 ≤ x) (hs : 1 ≤ s) (hm : 0 ≤ m) (hm' : m ≤ 3*s)
    (hy' : y ≤ 2*x/s) (hB : 0 ≤ B) :
    m^((1:ℝ)/8) * (B*Real.sqrt y) ≤ Real.sqrt x * (6*B*s^(-(3/8:ℝ))) := by
  have hx0 : 0 < x := by linarith
  have hs0 : 0 < s := by linarith
  have hm₁ : m^((1:ℝ)/8) ≤ 3*s^((1:ℝ)/8) := by
    refine (Real.rpow_le_rpow hm hm' (by norm_num : (0:ℝ) ≤ 1/8)).trans ?_
    rw [Real.mul_rpow (by norm_num) hs0.le]
    exact mul_le_mul_of_nonneg_right (Real.rpow_le_self_of_one_le (by norm_num)
      (by norm_num)) (by positivity)
  have hy₁ : Real.sqrt y ≤ 2*Real.sqrt x / Real.sqrt s := by
    refine (Real.sqrt_le_sqrt hy').trans ?_
    rw [Real.sqrt_div (by positivity),Real.sqrt_mul (by norm_num)]
    have hh : Real.sqrt 2 ≤ 2 := Real.sqrt_le_iff.mpr ⟨by norm_num,by norm_num⟩
    gcongr
  refine (mul_le_mul hm₁ (mul_le_mul_of_nonneg_left hy₁ hB)
    (by positivity) (by positivity)).trans_eq ?_
  rw [Real.sqrt_eq_rpow s,show -(3/8:ℝ) = 1/8-1/2 by norm_num,Real.rpow_sub hs0]
  ring

theorem smoothing_error (hs : 1 ≤ s) (hm : 0 < m) (hm' : m ≤ 3*s) :
    2*Real.log m/s ≤ 8*s^(-(3/8:ℝ)) := by
  have hs0 : 0 < s := by linarith
  have hu : Real.sqrt m ≤ 2*Real.sqrt s := by
    refine (Real.sqrt_le_sqrt hm').trans ?_
    rw [Real.sqrt_mul (by norm_num)]
    have hh : Real.sqrt 3 ≤ 2 := Real.sqrt_le_iff.mpr ⟨by norm_num,by norm_num⟩
    gcongr
  have hl := Real.log_le_sub_one_of_pos (Real.sqrt_pos.mpr hm)
  rw [Real.log_sqrt hm.le] at hl
  calc
    _ ≤ 8*Real.sqrt s / s := div_le_div_of_nonneg_right (by linarith only [hu,hl]) hs0.le
    _ = 8 * s^(-(1/2:ℝ)) := by
      rw [Real.sqrt_eq_rpow,show -(1/2:ℝ) = 1/2-1 by norm_num,Real.rpow_sub hs0,Real.rpow_one]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le hs (by norm_num)) (by norm_num)

theorem scale_decay (hx : 1 ≤ x) (hρ : ρ ∈ Ioo (0:ℝ) (1/4))
    (hε : ε = ρ/16) (hs : s = x^ε) :
    s^3*x^(-ρ) ≤ s^(-(3/8:ℝ)) ∧ s^5*x^(-(7/16:ℝ)) ≤ s^(-(3/8:ℝ)) := by
  have hx0 : 0 < x := by linarith
  rw [hs,← Real.rpow_mul hx0.le,← Real.rpow_mul_natCast hx0.le,
    ← Real.rpow_mul_natCast hx0.le,← Real.rpow_add hx0,← Real.rpow_add hx0]
  constructor <;> apply Real.rpow_le_rpow_of_exponent_le hx <;> push_cast <;>
    linarith only [hρ.1,hρ.2,hε]

theorem selection_error (hx : 1 ≤ x) (hρ : ρ ∈ Ioo (0:ℝ) (1/4)) (hs : s = x^(ρ/16))
    (hm : 0 < m) (hm' : m ≤ 3*s) (hB : 0 ≤ B) :
    m*(B*(m*s*x^(-ρ)+m^2*s^2*x^(-(7/16:ℝ)))) + 2*Real.log m/s ≤
      (36*B + 8) * s^(-(3/8:ℝ)) := by
  have hs' : 1 ≤ s := hs.symm ▸ Real.one_le_rpow hx (by linarith [hρ.1])
  have hs0 : 0 < s := by linarith
  have hx0 : 0 < x := by linarith
  obtain ⟨ha,hb⟩ := scale_decay hx hρ rfl hs
  rw [add_mul]
  refine add_le_add ?_ (smoothing_error hs' hm hm')
  calc
    _ ≤ (3*s)*(B*((3*s)*s*x^(-ρ)+(3*s)^2*s^2*x^(-(7/16:ℝ)))) := by gcongr
    _ = 9*B*(s^3*x^(-ρ))+27*B*(s^5*x^(-(7/16:ℝ))) := by ring
    _ ≤ _ := by linarith only [mul_le_mul_of_nonneg_left ha hB,mul_le_mul_of_nonneg_left hb hB]

end LPP.BlockMaximum
