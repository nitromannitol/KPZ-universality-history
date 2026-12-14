module

public import LPP.Profile.Oscillation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Choice of the spatial averaging length, pp. 58–59

The ceiling of n to the power 1/72 avoids a lower rounding error.
Its square root absorbs the logarithm with an explicit power to spare.
-/

@[expose] public section
noncomputable section
open Filter

namespace LPP.Profile

def remoteExponent : ℝ := 1 / 288

theorem remoteExponent_pos : 0 < remoteExponent := by
  unfold remoteExponent
  norm_num

def remoteError (n L : ℕ) : ℝ :=
  (n:ℝ)^(-1/36:ℝ) * Real.log (2+n) + L*(n:ℝ)^(-1/36:ℝ) +
    Real.log (2+n) / Real.sqrt L

theorem log_le_remote_power {u : ℝ} (hu : 1 ≤ u) :
    Real.log (2+u) ≤ 288 * u^remoteExponent := by
  have hu' := zero_lt_one.trans_le hu
  have hs : 0 < u^remoteExponent := Real.rpow_pos_of_pos hu' _
  have he := Real.log_le_sub_one_of_pos hs
  rw [Real.log_rpow hu'] at he
  have ht := Real.log_le_log (by positivity : 0 < 2+u)
    (show 2+u ≤ 3*u by linarith only [hu])
  rw [Real.log_mul (by norm_num) hu'.ne'] at ht
  have h₃ := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 3)
  unfold remoteExponent at *
  linarith only [he,ht,h₃]

theorem remote_window :
    ∀ᶠ n : ℕ in atTop, ∃ L : ℕ, 1 ≤ L ∧ 8*L ≤ n ∧
      (n:ℝ)^(1/72:ℝ) ≤ L ∧ (L:ℝ) ≤ 2 * (n:ℝ)^(1/72:ℝ) := by
  have ht : Tendsto (fun n : ℕ => (n:ℝ)^(71/72:ℝ)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num : (0:ℝ) < 71/72)).comp tendsto_natCast_atTop_atTop
  filter_upwards [eventually_ge_atTop (1:ℕ), ht.eventually (eventually_ge_atTop 16)]
    with n hn hn'
  have hu : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  have hu' := zero_lt_one.trans_le hu
  let L := ⌈(n:ℝ)^(1/72:ℝ)⌉₊
  have hx : 1 ≤ (n:ℝ)^(1/72:ℝ) :=
    Real.one_le_rpow hu (by norm_num)
  have hl : (n:ℝ)^(1/72:ℝ) ≤ L := Nat.le_ceil _
  have hb : (L:ℝ) ≤ 2 * (n:ℝ)^(1/72:ℝ) := by
    have hlt : (L:ℝ) < (n:ℝ)^(1/72:ℝ) + 1 := Nat.ceil_lt_add_one (by positivity)
    linarith only [hlt,hx]
  refine ⟨L,by exact_mod_cast hx.trans hl,?_,hl,hb⟩
  have he : (n:ℝ)^(71/72:ℝ) * (n:ℝ)^(1/72:ℝ) = n := by
    rw [← Real.rpow_add hu',show (71/72:ℝ) + 1/72 = 1 by norm_num,Real.rpow_one]
  have hc := mul_le_mul_of_nonneg_right hn' (zero_le_one.trans hx)
  have : 8 * (L:ℝ) ≤ n := by linarith only [hb,he,hc]
  exact_mod_cast this

theorem remoteError_le {n L : ℕ} (hn : 1 ≤ n)
    (hl : (n:ℝ)^(1/72:ℝ) ≤ L) (hb : (L:ℝ) ≤ 2 * (n:ℝ)^(1/72:ℝ)) :
    remoteError n L ≤ 578 * (n:ℝ)^(-remoteExponent) := by
  have hu : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  have hu' := zero_lt_one.trans_le hu
  have hlog := log_le_remote_power hu
  have h₁ : (n:ℝ)^(-1/36:ℝ) * Real.log (2+n) ≤ 288 * (n:ℝ)^(-remoteExponent) := by
    refine (mul_le_mul_of_nonneg_left hlog (by positivity : 0 ≤ (n:ℝ)^(-1/36:ℝ))).trans ?_
    rw [mul_left_comm,← Real.rpow_add hu']
    exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hu
      (by unfold remoteExponent; norm_num)) (by norm_num)
  have h₂ : (L:ℝ)*(n:ℝ)^(-1/36:ℝ) ≤ 2 * (n:ℝ)^(-remoteExponent) := by
    refine (mul_le_mul_of_nonneg_right hb (by positivity : 0 ≤ (n:ℝ)^(-1/36:ℝ))).trans ?_
    rw [mul_assoc,← Real.rpow_add hu']
    exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hu
      (by unfold remoteExponent; norm_num)) (by norm_num)
  have h₃ : Real.log (2+n) / Real.sqrt L ≤ 288 * (n:ℝ)^(-remoteExponent) := by
    have hs := Real.sqrt_le_sqrt hl
    rw [Real.sqrt_eq_rpow,← Real.rpow_mul hu'.le] at hs
    have hs' := lt_of_lt_of_le (Real.rpow_pos_of_pos hu' _) hs
    apply (div_le_iff₀ hs').mpr
    refine hlog.trans ?_
    refine le_trans ?_ (mul_le_mul_of_nonneg_left hs (by positivity))
    rw [mul_assoc,← Real.rpow_add hu',show -remoteExponent + (1/72:ℝ)*(1/2) =
      remoteExponent by unfold remoteExponent; norm_num]
  unfold remoteError
  linarith only [h₁,h₂,h₃]

theorem remote_optimize {A : ℝ} (hA : 0 < A) :
    ∃ B : ℝ, 0 < B ∧ ∀ᶠ n : ℕ in atTop, ∀ k : ℤ, 0 < k → ∀ m : ℝ,
      (∀ L : ℕ, 1 ≤ L → 8*L ≤ n → |m| ≤ A*k*remoteError n L) →
      |m| ≤ B*k*(n:ℝ)^(-remoteExponent) := by
  refine ⟨578*A,by positivity,?_⟩
  filter_upwards [remote_window,eventually_ge_atTop (1 : ℕ)] with n h hn
  obtain ⟨L,hL,hLn,hl,hb⟩ := h
  intro k hk m hm
  exact (hm L hL hLn).trans ((mul_le_mul_of_nonneg_left
    (remoteError_le hn hl hb) (by positivity : 0 ≤ A*k)).trans_eq (by ring))

end LPP.Profile
