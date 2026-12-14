module

public import LPP.ProfileTight.Blend
public import Mathlib.MeasureTheory.Function.LpSeminorm.ChebyshevMarkov
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform oscillation from one discrete block maximum -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileTight

open Landscape Directional

variable {Ω : Type*} {L t x y a C δ : ℝ}

def radius (L t : ℝ) := ⌈2*L*t+2⌉₊

def osc (L t a : ℝ) (X : ℤ → Ω → ℝ) (ω : Ω) :=
  2*min 1 (L*t) / Real.sqrt L * maximal (fun i => X (⌊L*a⌋+i)) (radius L t) ω

private theorem radius_floor (hL : 0 < L) (hx : |x-a| ≤ 2*t) :
    |⌊L*x⌋-⌊L*a⌋| ≤ (radius L t : ℤ) ∧
    |⌊L*x⌋+1-⌊L*a⌋| ≤ (radius L t : ℤ) := by
  have he := abs_le.mp hx
  have h₁ := mul_le_mul_of_nonneg_left he.1 hL.le
  have h₂ := mul_le_mul_of_nonneg_left he.2 hL.le
  have hk : 2*L*t+2 ≤ (radius L t:ℝ) := Nat.le_ceil _
  constructor <;> rw [← Int.cast_le (R:=ℝ)] <;> push_cast <;> rw [abs_le] <;>
    constructor <;> linarith only [h₁,h₂,hk,Int.floor_le (L*x),Int.floor_le (L*a),
      Int.lt_floor_add_one (L*x),Int.lt_floor_add_one (L*a)]

theorem path_sub_le (X : ℤ → Ω → ℝ) (ω : Ω) (hL : 0 < L)
    (hx : |x-a| ≤ 2*t) (hy : |y-a| ≤ 2*t) (hxy : |x-y| ≤ t) :
    |path L (fun i => X i ω) x - path L (fun i => X i ω) y| ≤ osc L t a X ω := by
  let B := maximal (fun i => X (⌊L*a⌋+i)) (radius L t) ω
  have hB : 0 ≤ B := intervalMax_nonneg ..
  have hb (i : ℤ) (hi : |i-⌊L*a⌋| ≤ (radius L t:ℤ)) : |X i ω - X ⌊L*a⌋ ω| ≤ B := by
    simpa only [show ⌊L*a⌋+(i-⌊L*a⌋) = i by omega,add_zero] using
      le_maximal (fun i => X (⌊L*a⌋+i)) hi ω
  obtain ⟨hx₁,hx₂⟩ := radius_floor hL hx
  obtain ⟨hy₁,hy₂⟩ := radius_floor hL hy
  have he := blend_sub (X:=fun i => X i ω) (u:=L*x) (v:=L*y)
    ⟨hb _ hx₁,hb _ hx₂⟩ ⟨hb _ hy₁,hb _ hy₂⟩
  rw [path_apply,path_apply,← sub_div,abs_div,abs_of_nonneg (Real.sqrt_nonneg _)]
  rw [← mul_sub,abs_mul,abs_of_pos hL] at he
  refine (div_le_div_of_nonneg_right (he.trans (mul_le_mul_of_nonneg_left
    (min_le_min le_rfl (mul_le_mul_of_nonneg_left hxy hL.le)) (by positivity)))
      (Real.sqrt_nonneg _)).trans_eq ?_
  change 2 * B * min 1 (L*t) / _ = _ * B
  ring

private theorem scaled_radius (hL : 0 < L) (ht : 0 < t) :
    min 1 (L*t) * Real.sqrt (radius L t) ≤ 3*Real.sqrt L*Real.sqrt t := by
  have h := mul_pos hL ht
  have hk : (radius L t : ℝ) < 2*L*t+2+1 := Nat.ceil_lt_add_one (by positivity)
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow,mul_pow (3 * _),mul_pow (3:ℝ),Real.sq_sqrt (by positivity),
    Real.sq_sqrt hL.le,Real.sq_sqrt ht.le]
  rcases le_total 1 (L*t) with h'|h'
  · rw [min_eq_left h',one_pow,one_mul]
    linarith only [h',hk]
  rw [min_eq_right h']
  refine (mul_le_mul_of_nonneg_left (show (radius L t : ℝ) ≤ 5 by linarith only [hk,h'])
    (sq_nonneg _)).trans ?_
  linarith only [mul_le_mul_of_nonneg_left h' h.le,h]

variable [MeasurableSpace Ω] {P : Measure Ω} {X : ℤ → Ω → ℝ}

def Blocks (P : Measure Ω) (X : ℤ → Ω → ℝ) (C : ℝ) :=
  ∀ (a : ℤ) (k : ℕ),
    eLpNorm (maximal (fun i => X (a+i)) k) (ENNReal.ofReal 8) P ≤
      ENNReal.ofReal (C * Real.sqrt k)

theorem Blocks.norm (h : Blocks P X C) (hC : 0 < C) (hL : 0 < L) (ht : 0 < t) (a : ℝ) :
    eLpNorm (osc L t a X) (ENNReal.ofReal 8) P ≤ ENNReal.ofReal (6*C*Real.sqrt t) := by
  let r := 2*min 1 (L*t) / Real.sqrt L
  have hr : 0 ≤ r := by dsimp [r]; positivity
  change eLpNorm (r • maximal (fun i => X (⌊L*a⌋+i)) (radius L t)) _ _ ≤ _
  rw [eLpNorm_const_smul,Real.eNorm_eq_ofReal_abs,abs_of_nonneg hr]
  refine (mul_le_mul_right (h _ _) _).trans ?_
  rw [← ENNReal.ofReal_mul hr]
  apply ENNReal.ofReal_le_ofReal
  rw [show r = 2*min 1 (L*t) / Real.sqrt L from rfl,div_mul_eq_mul_div]
  apply (div_le_iff₀ (Real.sqrt_pos.mpr hL)).mpr
  linarith only [mul_le_mul_of_nonneg_left (scaled_radius hL ht) hC.le]

theorem Blocks.tail [IsProbabilityMeasure P] (h : Blocks P X C) (hC : 0 < C)
    (hL : 0 < L) (ht : 0 < t) (a : ℝ) (hδ : 0 < δ) :
    P.real {ω | δ < osc L t a X ω} ≤ (6*C/δ)^8 * t^4 := by
  have h8 : (0:ℝ) < 8 := by norm_num
  have hm := meas_ge_le_mul_pow_eLpNorm_eNorm P (f := osc L t a X)
    (ENNReal.ofReal_pos.mpr h8).ne' ENNReal.ofReal_ne_top
    (ENNReal.ofReal_pos.mpr hδ).ne' (fun he => (ENNReal.ofReal_ne_top he).elim)
  rw [ENNReal.toReal_ofReal h8.le,← ENNReal.mul_rpow_of_nonneg _ _ h8.le] at hm
  have hv := hm.trans (ENNReal.rpow_le_rpow
    (mul_le_mul_right (h.norm hC hL ht a) _) h8.le)
  rw [mul_comm (ENNReal.ofReal δ)⁻¹,← div_eq_mul_inv,← ENNReal.ofReal_div_of_pos hδ,
    ENNReal.ofReal_rpow_of_nonneg (by positivity) h8.le] at hv
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((ENNReal.toReal_le_of_le_ofReal (by positivity) hv).trans_eq ?_)
  · intro ω hω
    rw [mem_ofPred,Real.eNorm_eq_ofReal_abs]
    exact ENNReal.ofReal_le_ofReal ((show δ < _ from hω).le.trans (le_abs_self _))
  rw [show (8:ℝ) = ((8:ℕ):ℝ) by norm_num,Real.rpow_natCast,
    show 6*C*Real.sqrt t/δ = (6*C/δ)*Real.sqrt t by ring,mul_pow,
    show Real.sqrt t ^ 8 = (Real.sqrt t ^ 2)^4 by ring,Real.sq_sqrt ht.le]

end LPP.ProfileTight
