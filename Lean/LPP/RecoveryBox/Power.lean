module

public import LPP.RecoveryBox.Combine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The exponent 7/16 for the recovered profile -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.RecoveryBox
open BlockDensity ReportGrid Priced Layer Stationary Profile ReportMarks
open scoped Classical


open ReportAges Reports ReportLaw InitialRatio
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ t : ℤ} {D : Set Site} {z : Data} {σ : State}
    {K b v : ℝ} {n : ℕ}

open RecoveryShift (shift invariant)
open RecoveryError (Ustar)
open SeparationLaw (Sample observed displaced)
open ReportRatio (q δ)
open Shape (simplex)

variable {j l : ℤ} {k : ℕ} {B C M L Q : ℝ} {φ : Row → ℝ} {r : Realization μ v}

variable {ρ A : ℝ} {n₀ : ℕ}

private theorem small_power {x : ℝ} (hx : 0 ≤ x) (hx' : x ≤ 3*n) :
    x ^ ((1:ℝ)/16) ≤ 3*(n:ℝ)^((1:ℝ)/16) := by
  refine (Real.rpow_le_rpow hx hx' (by norm_num : (0:ℝ) ≤ 1/16)).trans ?_
  rw [Real.mul_rpow (by norm_num) (by positivity)]
  exact mul_le_mul_of_nonneg_right (Real.rpow_le_self_of_one_le (by norm_num) (by norm_num))
    (by positivity)

theorem window_power (hn : 1 ≤ n) (hk : k ≤ 2*n)
    (hT : (g.T:ℝ) ≤ (k:ℝ)^((1:ℝ)/16)) (hB : 0 ≤ B) (hQ : 0 ≤ Q) (hL : 0 ≤ L) :
    L / Real.sqrt n * (2*(B*Real.log (2+n:ℝ)) + 16*Q*g.T) ≤
      (96*B+48*Q) * ((n:ℝ)^(-(7/16:ℝ))*L) := by
  have hn' : (1:ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (0:ℝ) < n := by linarith
  have hk' : (k:ℝ) ≤ 2*n := by exact_mod_cast hk
  have ht := hT.trans (small_power (n:=n) (by positivity) (by linarith))
  have hl : Real.log (2+n:ℝ) ≤ 48*(n:ℝ)^((1:ℝ)/16) := by
    have h := Real.log_le_sub_one_of_pos
      (show (0:ℝ) < (2+n:ℝ)^((1:ℝ)/16) by positivity)
    rw [Real.log_rpow (by positivity)] at h
    linarith only [h,small_power (n:=n) (x:=2+n) (by positivity) (by linarith)]
  calc
    _ ≤ L / Real.sqrt n * ((96*B+48*Q) * (n:ℝ)^((1:ℝ)/16)) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      linarith only [mul_le_mul_of_nonneg_left ht hQ,mul_le_mul_of_nonneg_left hl hB]
    _ = _ := by
      rw [Real.sqrt_eq_rpow,show -(7/16:ℝ) = 1/16-1/2 by norm_num,
        Real.rpow_sub hn0]
      ring

theorem short_power (hk : 1 ≤ k) (hk' : k ≤ n₀) (hρ : 0 < ρ) (hQ : 0 ≤ Q)
    (hM : 0 ≤ M) :
    2*Q*M ≤ (2*Q*(n₀:ℝ)^ρ)*((k:ℝ)^(-ρ)*M) := by
  have hk0 : (0:ℝ) < k := by exact_mod_cast (show 0 < k by omega)
  have he : (k:ℝ)^ρ ≤ (n₀:ℝ)^ρ :=
    Real.rpow_le_rpow hk0.le (by exact_mod_cast hk') hρ.le
  rw [Real.rpow_neg hk0.le,← mul_assoc, mul_assoc (2*Q)]
  exact mul_le_mul_of_nonneg_right (le_mul_of_one_le_right (by positivity)
    (by rw [← div_eq_mul_inv]; exact (one_le_div (by positivity)).mpr he)) hM

end LPP.RecoveryBox
