module

public import LPP.Profile.LinearLimit
public import LPP.Profile.MomentPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Variance and fourth moment of the centered profile, pp. 62–63

In the sum of (4.7), bound every logarithm by its value at the terminal
separation. The diagonal direction in (4.3) gives the fourth moment with
the same maximal constant as the realization.
-/

@[expose] public section
noncomputable section
open MeasureTheory
open scoped ENNReal

namespace LPP.Density
open Stationary Profile Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v b C : ℝ} {k : ℤ}

/-- Proved. Summing (4.7) under the lower bound (5.1). -/
theorem variance_lower (r : Realization μ v) (hμ : ConditionB μ) (hb : 0 < b)
    (hq : ∀ j : ℤ, 0 < j → b / Real.log (2+(j:ℝ))^18 ≤
      (Dij μ r.ν 0 j (fun _ => 1)).toReal) (hk : 0 < k) :
    2*b*k / Real.log (2+(k:ℝ))^18 ≤ V r.ν (deriv (simplex μ) v) k := by
  let d := deriv (simplex μ) v
  let u := 2*b / Real.log (2+(k:ℝ))^18
  have hstep (j : ℤ) (hj : 0 < j) (hjk : j ≤ k) :
      u ≤ V r.ν d j - V r.ν d (j-1) := by
    have hj' : 0 < (j:ℝ) := by exact_mod_cast hj
    have hl : 0 < Real.log (2+(j:ℝ)) := Real.log_pos (by linarith only [hj'])
    have hl' := Real.log_le_log (by positivity : 0 < 2+(j:ℝ))
      (add_le_add_right (Int.cast_le.mpr hjk) 2)
    have hq' := (div_le_div_of_nonneg_left hb.le (pow_pos hl 18)
      (pow_le_pow_left₀ hl.le hl' 18)).trans (hq j hj)
    have h := r.variance_recurrence hμ hj
    rw [sub_zero] at h
    unfold d u
    rw [h,mul_div_assoc]
    exact le_add_of_nonneg_of_le (sq_nonneg _) (mul_le_mul_of_nonneg_left hq' (by norm_num))
  have hs (n : ℕ) (hn : (n:ℤ) ≤ k) : u * n ≤ V r.ν d n := by
    induction n with
    | zero => simp
    | succ n ih =>
      have h := hstep (n.succ:ℤ) (by omega) hn
      rw [show (n.succ:ℤ)-1 = n by omega] at h
      rw [Nat.cast_succ (R := ℝ)]
      linarith only [h,ih (by omega)]
  have he := hs k.toNat (by omega)
  rw [Int.toNat_of_nonneg hk.le,
    show (k.toNat:ℝ) = k by exact_mod_cast Int.toNat_of_nonneg hk.le] at he
  simpa only [u,div_mul_eq_mul_div] using he

theorem integral_abs_Z_four (r : Realization μ v) (hr : r.C ≤ C) (hk : 0 < k) :
    Integrable (fun σ => |Z (deriv (simplex μ) v) k σ|^4) (r.ν : Measure State) ∧
    (∫ σ, |Z (deriv (simplex μ) v) k σ|^4 ∂(r.ν : Measure State)) ≤
      (4*C*Real.sqrt k)^4 := by
  have hC := r.constant_pos.trans_le hr
  have hk' : 0 < (k:ℝ) := Int.cast_pos.mpr hk
  have he := eLpNorm_Z r.maximal k (show (1:ℝ) ≤ 4 by norm_num)
  rw [r.slope_eq,abs_of_pos hk'] at he
  have he' : eLpNorm (fun σ => |Z (deriv (simplex μ) v) k σ|) (ENNReal.ofReal (4:ℝ))
      (r.ν : Measure State) ≤ ENNReal.ofReal (4*C*Real.sqrt k) := by
    simp only [← Real.norm_eq_abs]
    rw [eLpNorm_norm _ (measurable_Z ..).aestronglyMeasurable]
    refine he.trans (ENNReal.ofReal_le_ofReal ?_)
    rw [mul_comm r.C]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hr (by norm_num))
      (Real.sqrt_nonneg _)
  have h := integral_rpow_of_bound (show (1:ℝ) ≤ ((4:ℕ):ℝ) by norm_num)
    (show 0 ≤ 4*C*Real.sqrt k by positivity) (fun σ => abs_nonneg (Z (deriv (simplex μ) v) k σ))
    (P := (r.ν : Measure State)) (by simpa only [Nat.cast_ofNat] using he')
  simpa only [Real.rpow_natCast] using h

end LPP.Density
