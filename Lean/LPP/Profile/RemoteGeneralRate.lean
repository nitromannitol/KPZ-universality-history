module

public import LPP.Profile.RemoteRateBasic
import Mathlib.Analysis.Asymptotics.SpecificAsymptotics
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Vanishing of the error for a fixed profile test, pp. 58–59

Choose the spatial window of order n^(1/72) as for the linear test. A local
approximation of order n^(1/144) then makes both the approximation error
and the square root of its relative range decay by a power.
-/

@[expose] public section
noncomputable section
open Filter Asymptotics Topology

namespace LPP.Profile

def remoteGeneralError (n m L : ℕ) : ℝ :=
  (n:ℝ)^(-1/36:ℝ) * Real.log (2+n) + L*(n:ℝ)^(-1/36:ℝ) +
    ((m:ℝ)^(-1/36:ℝ) + Real.sqrt ((m:ℝ)/L)) * Real.log (2+n)

theorem remote_general_window (N : ℕ) : ∀ᶠ n : ℕ in atTop,
    ∃ m L : ℕ, N ≤ m ∧ m ≤ L ∧ 8*L ≤ n ∧
      (n:ℝ)^(1/144:ℝ) ≤ m ∧ (m:ℝ) ≤ 2 * (n:ℝ)^(1/144:ℝ) ∧
      (n:ℝ)^(1/72:ℝ) ≤ L ∧ (L:ℝ) ≤ 2 * (n:ℝ)^(1/72:ℝ) := by
  have ht : Tendsto (fun n : ℕ => (n:ℝ)^(1/144:ℝ)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1/144)).comp tendsto_natCast_atTop_atTop
  filter_upwards [remote_window,eventually_ge_atTop (1:ℕ),
    ht.eventually (eventually_ge_atTop (N:ℝ))] with n hw hn hn'
  obtain ⟨L,_,hLn,hl,hL⟩ := hw
  have hu : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  have hx : 1 ≤ (n:ℝ)^(1/144:ℝ) := Real.one_le_rpow hu (by norm_num)
  let m := ⌈(n:ℝ)^(1/144:ℝ)⌉₊
  have hm : (n:ℝ)^(1/144:ℝ) ≤ m := Nat.le_ceil _
  refine ⟨m,L,by exact_mod_cast hn'.trans hm,?_,hLn,hm,?_,hl,hL⟩
  · exact Nat.ceil_le.mpr ((Real.rpow_le_rpow_of_exponent_le hu
      (by norm_num : (1:ℝ)/144 ≤ 1/72)).trans hl)
  · have hlt : (m:ℝ) < (n:ℝ)^(1/144:ℝ) + 1 := Nat.ceil_lt_add_one (by positivity)
    linarith only [hlt,hx]

theorem remote_general_local_error {n m L : ℕ} (hn : 1 ≤ n)
    (hm : (n:ℝ)^(1/144:ℝ) ≤ m) (hm' : (m:ℝ) ≤ 2 * (n:ℝ)^(1/144:ℝ))
    (hl : (n:ℝ)^(1/72:ℝ) ≤ L) :
    (m:ℝ)^(-1/36:ℝ) + Real.sqrt ((m:ℝ)/L) ≤ 3*(n:ℝ)^(-(1/5184:ℝ)) := by
  have hu : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  have hu' := zero_lt_one.trans_le hu
  have he := Real.rpow_le_rpow_of_nonpos (Real.rpow_pos_of_pos hu' _) hm
    (by norm_num : (-1:ℝ)/36 ≤ 0)
  rw [← Real.rpow_mul hu'.le,show (1:ℝ)/144*(-1/36) = -(1/5184) by norm_num] at he
  have hs : Real.sqrt ((m:ℝ)/L) ≤ 2*(n:ℝ)^(-remoteExponent) := by
    have hl' := lt_of_lt_of_le (Real.rpow_pos_of_pos hu' _) hl
    refine Real.sqrt_le_iff.mpr ⟨by positivity, (div_le_iff₀ hl').mpr ?_⟩
    refine hm'.trans (le_trans ?_ (mul_le_mul_of_nonneg_left hl (sq_nonneg _)))
    rw [mul_pow, sq ((n:ℝ)^(-remoteExponent)), ← Real.rpow_add hu',mul_assoc,
      ← Real.rpow_add hu', show -remoteExponent + -remoteExponent + (1:ℝ)/72 =
        1/144 by unfold remoteExponent; norm_num]
    exact mul_le_mul_of_nonneg_right (by norm_num) (by positivity)
  have hs' := Real.rpow_le_rpow_of_exponent_le hu
    (show -remoteExponent ≤ -(1/5184:ℝ) by unfold remoteExponent; norm_num)
  linarith only [he,hs,hs']

theorem remoteGeneralError_le {n m L : ℕ} (hn : 1 ≤ n)
    (hm : (n:ℝ)^(1/144:ℝ) ≤ m) (hm' : (m:ℝ) ≤ 2 * (n:ℝ)^(1/144:ℝ))
    (hl : (n:ℝ)^(1/72:ℝ) ≤ L) (hL : (L:ℝ) ≤ 2 * (n:ℝ)^(1/72:ℝ)) :
    remoteGeneralError n m L ≤ 578 * (n:ℝ)^(-remoteExponent) +
      3 * (Real.log (2+n) / (n:ℝ)^(1/5184:ℝ)) := by
  have hlog : 0 ≤ Real.log (2+(n:ℝ)) :=
    Real.log_nonneg (by linarith only [Nat.cast_nonneg (α := ℝ) n])
  refine add_le_add (le_trans ?_ (remoteError_le hn hl hL)) ?_
  · exact le_add_of_nonneg_right (div_nonneg hlog (Real.sqrt_nonneg _))
  · refine (mul_le_mul_of_nonneg_right (remote_general_local_error hn hm hm' hl) hlog).trans_eq ?_
    rw [Real.rpow_neg (Nat.cast_nonneg n),div_eq_mul_inv]
    ring

theorem remote_general_tendsto {A b : ℝ} {X : ℕ → ℝ} (hA : 0 < A) (N : ℕ)
    (h : ∀ n m L : ℕ, N ≤ n → N ≤ m → N ≤ L → m ≤ L → 8*L ≤ n →
      |X n - b| ≤ A * remoteGeneralError n m L) : Tendsto X atTop (𝓝 b) := by
  have h₁ : Tendsto (fun n : ℕ => (n:ℝ)^(-remoteExponent)) atTop (𝓝 0) :=
    (tendsto_rpow_neg_atTop remoteExponent_pos).comp tendsto_natCast_atTop_atTop
  have hshift : (fun x : ℝ => 2+x) ~[atTop] (fun x => x) :=
    IsEquivalent.refl.const_add_of_norm_tendsto_atTop tendsto_norm_atTop_atTop
  have h₂ : Tendsto (fun n : ℕ => Real.log (2+n) / (n:ℝ)^(1/5184:ℝ)) atTop (𝓝 0) :=
    ((hshift.log tendsto_id).trans_isLittleO
      (isLittleO_log_rpow_atTop (by norm_num : (0:ℝ) < 1/5184))).tendsto_div_nhds_zero.comp
        tendsto_natCast_atTop_atTop
  have hlim := ((h₁.const_mul 578).add (h₂.const_mul 3)).const_mul A
  simp only [mul_zero, add_zero] at hlim
  rw [tendsto_iff_norm_sub_tendsto_zero]
  simp only [Real.norm_eq_abs]
  refine squeeze_zero' (.of_forall fun _ => abs_nonneg _) ?_ hlim
  filter_upwards [eventually_ge_atTop N,eventually_ge_atTop (1:ℕ),remote_general_window N]
    with n hN hn hw
  obtain ⟨m,L,hNm,hmL,hLn,hm,hm',hl,hL⟩ := hw
  exact (h n m L hN hNm (hNm.trans hmL) hmL hLn).trans
    (mul_le_mul_of_nonneg_left (remoteGeneralError_le hn hm hm' hl hL) hA.le)

end LPP.Profile
