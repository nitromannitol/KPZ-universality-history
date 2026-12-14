module
public import LPP.Growth.FreeLimitAffine
public import LPP.Density.Scales
public import LPP.Directional.Scale
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The logarithm of the number of window weights is negligible on the cost scale. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth.FreeLimit
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {m : ℤ} {p q A : ℝ} {N : ℕ}

variable {p₀ p₁ : ℝ}

/-- Combine the width lower bound in (4.1) with (5.2). -/
theorem quarter_power (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c : ℝ, 0 < c ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      c * (2 + (m : ℝ)) ^ (1 / 4 : ℝ) ≤
        costScale μ p hm * Real.log (2 + (m : ℝ)) ^ 27 := by
  obtain ⟨d,_,hd,_,hs⟩ := Density.width_scale_bounds hμ hp₀ hI
  obtain ⟨c,_,hc,_,hw⟩ := Directional.scale_estimates hμ hp₀ hI
  refine ⟨d * Real.sqrt c / 3 ^ (1 / 4 : ℝ), by positivity, ?_⟩
  intro p hp m hm
  have hm' : (1 : ℝ) ≤ m := by exact_mod_cast (show 1 ≤ m by omega)
  have hpos : (0 : ℝ) < m := Int.cast_pos.mpr hm
  have hl := Real.log_pos (show 1 < 2 + (m : ℝ) by linarith)
  refine le_trans ?_ ((div_le_iff₀ (pow_pos hl 27)).mp (hs p hp hm).1)
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (hw p hp hm).2) hd.le)
  rw [Real.sqrt_mul hc.le,
    show Real.sqrt (Real.sqrt (m : ℝ)) = (m : ℝ) ^ (1 / 4 : ℝ) by
      rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul hpos.le]
      norm_num]
  have hr : (2 + (m : ℝ)) ^ (1 / 4 : ℝ) ≤ 3 ^ (1 / 4 : ℝ) * (m : ℝ) ^ (1 / 4 : ℝ) := by
    rw [← Real.mul_rpow (by norm_num) hpos.le]
    exact Real.rpow_le_rpow (by positivity) (by linarith) (by norm_num)
  refine (mul_le_mul_of_nonneg_left hr (by positivity :
    0 ≤ d * Real.sqrt c / 3 ^ (1 / 4 : ℝ))).trans_eq ?_
  field_simp

def cutoff (C : ℝ) (m : ℤ) : ℕ := ⌈C * m⌉₊

theorem cutoff_le {C : ℝ} (hC : 0 < C) (hm : 0 < m) (h : C ≤ m) :
    2 + ((rectangle m (cutoff C m)).card : ℝ) ≤ (2 + (m : ℝ)) ^ 3 := by
  have hm' : (0 : ℝ) < m := Int.cast_pos.mpr hm
  have hu : (cutoff C m : ℝ) < C * m + 1 := Nat.ceil_lt_add_one (by positivity)
  have hmul := mul_le_mul_of_nonneg_right h hm'.le
  have he : ((m + 1).toNat : ℝ) = (m : ℝ) + 1 := by
    rw [← Int.cast_natCast, Int.toNat_of_nonneg (by omega), Int.cast_add, Int.cast_one]
  rw [rectangle_card, Nat.cast_mul, Nat.cast_add, Nat.cast_one, he]
  have hh : (cutoff C m : ℝ) + 1 ≤ (m : ℝ) ^ 2 + 2 := by nlinarith
  nlinarith only [hm', sq_nonneg (m : ℝ), mul_le_mul_of_nonneg_right hh (by positivity :
    0 ≤ (m : ℝ) + 1)]

theorem small_dimension (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁)
    {p : ℕ → ℝ} {m : ℕ → ℤ} (hp : ∀ n, p n ∈ Icc p₀ p₁) (hm : ∀ n, 0 < m n)
    (ht : Tendsto m atTop atTop) {C : ℝ} (hC : 0 < C) :
    Tendsto (fun n => (costScale μ (p n) (hm n))⁻¹ *
      Real.log (2 + ((rectangle (m n) (cutoff C (m n))).card : ℝ))) atTop (𝓝 0) := by
  obtain ⟨c,hc,h⟩ := quarter_power hμ hp₀ hI
  have ht' := (tendsto_intCast_atTop_atTop (R := ℝ)).comp ht
  have hl := (isLittleO_log_rpow_rpow_atTop ((28 : ℕ) : ℝ)
    (by norm_num : (0 : ℝ) < 1 / 4)).tendsto_div_nhds_zero
  have hlim := (hl.comp (tendsto_atTop_add_const_left _ 2 ht')).const_mul (3 / c)
  simp only [Real.rpow_natCast, Function.comp_def, mul_zero] at hlim
  refine squeeze_zero' ?_ ?_ hlim
  · refine .of_forall fun n => mul_nonneg (inv_nonneg.mpr
      (costScale_pos hμ (hp₀.trans_le (hp n).1) (hm n)).le) (Real.log_nonneg ?_)
    linarith [Nat.cast_nonneg (α := ℝ) (rectangle (m n) (cutoff C (m n))).card]
  filter_upwards [ht'.eventually (eventually_ge_atTop C)] with n hn
  have hm' : (0 : ℝ) < m n := Int.cast_pos.mpr (hm n)
  have hA := costScale_pos hμ (hp₀.trans_le (hp n).1) (hm n)
  have hlog := Real.log_le_log (by positivity) (cutoff_le hC (hm n) hn)
  rw [Real.log_pow, Nat.cast_ofNat] at hlog
  refine (mul_le_mul_of_nonneg_left hlog (inv_nonneg.mpr hA.le)).trans ?_
  have he := mul_le_mul_of_nonneg_left (h (p n) (hp n) (hm n))
    (Real.log_pos (show 1 < 2 + (m n : ℝ) by linarith)).le
  field_simp
  linarith only [he]

end LPP.Growth.FreeLimit

