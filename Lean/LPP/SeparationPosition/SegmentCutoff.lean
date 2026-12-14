module

public import LPP.SeparationPosition.Actual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The last permitted annulus in a separation segment -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter

namespace LPP.SeparationPosition
open Frequency Layer

variable {K γ c : ℝ} {n r τ : ℕ}

theorem log_height_cap (hK : 1 ≤ K) (hn : 2 ≤ n) (hτ : τ ≤ ⌊(n:ℝ)^K⌋₊) (ht : 0 < τ) :
    Nat.log 2 τ ≤ ⌈2*K⌉₊ * Nat.log 2 n := by
  let N := Nat.log 2 n
  have hN : 1 ≤ N := Nat.le_log_of_pow_le (by decide) (by simpa using hn)
  have he : n ≤ 2^(2*N) := (Nat.lt_pow_succ_log_self (by decide : 1 < 2) n).le.trans
    (Nat.pow_le_pow_right (by decide) (by change N+1 ≤ 2*N; omega))
  have he' : (n:ℝ) ≤ (2:ℝ)^(2*N) := by exact_mod_cast he
  have hpow : (τ:ℝ) ≤ (2:ℝ)^(⌈2*K⌉₊ * N) := by
    apply (Nat.cast_le.mpr hτ).trans
    apply (Nat.floor_le (by positivity : 0 ≤ (n:ℝ)^K)).trans
    apply (Real.rpow_le_rpow (by positivity) he' (zero_le_one.trans hK)).trans
    rw [← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2)]
    apply Real.rpow_le_rpow_of_exponent_le (by norm_num)
    push_cast
    linarith only [mul_le_mul_of_nonneg_right (Nat.le_ceil (2*K)) (Nat.cast_nonneg N : (0:ℝ) ≤ N)]
  have hh : τ ≤ 2^(⌈2*K⌉₊ * N) := by exact_mod_cast hpow
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp ((Nat.pow_log_le_self 2 ht.ne').trans hh)

theorem segment_cutoff (hK : 1 ≤ K) (hγ : γ ∈ Ioo (0:ℝ) 1) (hn : 2^12 ≤ n)
    (hlo : n ≤ 4*τ) (hhi : τ ≤ ⌊(n:ℝ)^K⌋₊) (hr : (r:ℝ) ≤ γ*Nat.log 2 n/2) :
    ∃ k : ℕ, r+2 ≤ k ∧ k ≤ ⌈2*K⌉₊ * Nat.log 2 n ∧ 4*2^k ≤ τ ∧ τ < 8*2^k := by
  let N := Nat.log 2 n
  let m := Nat.log 2 τ
  have hN : 12 ≤ N := Nat.le_log_of_pow_le (by decide) hn
  have hτ : 0 < τ := by omega
  have hr' : 2*r ≤ N := by
    have hh : 2*(r:ℝ) ≤ N := by
      change (r:ℝ) ≤ γ*N/2 at hr
      linarith only [hr,mul_le_mul_of_nonneg_right hγ.2.le (Nat.cast_nonneg N : (0:ℝ) ≤ N)]
    exact_mod_cast hh
  have hm : N ≤ m+2 := by
    have he : 2^N < 2^(m+3) := by
      rw [show m+3 = m+1+2 by omega,pow_add,mul_comm]
      exact ((Nat.pow_log_le_self 2 (by omega : n ≠ 0)).trans hlo).trans_lt
        (Nat.mul_lt_mul_of_pos_left (Nat.lt_pow_succ_log_self (by decide : 1 < 2) τ) (by decide))
    have := (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp he
    omega
  have hh : m ≤ ⌈2*K⌉₊ * N := log_height_cap hK (by omega) hhi hτ
  refine ⟨m-2,by omega,le_trans (Nat.sub_le ..) hh,?_,?_⟩
  · rw [show 4*2^(m-2) = 2^m from by rw [show 4 = 2^2 by rfl, ← pow_add,
      show 2+(m-2) = m by omega]]
    exact Nat.pow_log_le_self 2 hτ.ne'
  · rw [show 8*2^(m-2) = 2^(m+1) from by rw [show 8 = 2^3 by rfl, ← pow_add,
      show 3+(m-2) = m+1 by omega]]
    exact Nat.lt_pow_succ_log_self (by decide) τ

end LPP.SeparationPosition
