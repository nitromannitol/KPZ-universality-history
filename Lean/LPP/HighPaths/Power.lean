module

public import LPP.HighPaths.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Choosing a power small enough for the time and space cover -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.HighPaths
open Layer Real

variable {C P L X U T W w b : ℝ} {k m : ℕ}

/-- Both the number of complete blocks and the width ratio are bounded by U.
We choose the power so that U grows like the twelfth root of k. -/
theorem choose_power (hC : 1 ≤ C) (hP : 1 ≤ P) (L : ℝ) :
    ∃ γ K : ℝ, 0 < γ ∧ 1 ≤ K ∧ ∀ k : ℝ, K ≤ k → ∀ T : ℝ, 0 < T → k ≤ L*T →
      let X := k^γ
      let U := C*(2*X)^P
      1 ≤ X ∧ 1 ≤ U ∧ U ≤ T ∧ 4*X*U^2 ≤ √k := by
  have hP' := zero_lt_one.trans_le hP
  let γ := 1/(12*P)
  let D := C*2^P
  let L' := max 1 L
  have hg : 0 < γ := by unfold γ; positivity
  obtain ⟨K,hK⟩ := eventually_atTop.1
    ((tendsto_rpow_atTop (by norm_num : 0 < (1/4:ℝ))).eventually
      (eventually_ge_atTop (4*D^3*L')))
  refine ⟨γ,max 1 K,hg,le_max_left ..,?_⟩
  intro k hk T hT hL X U
  have hk' := (le_max_left 1 K).trans hk
  have hk₀ := zero_lt_one.trans_le hk'
  have hx : 1 ≤ X := one_le_rpow hk' hg.le
  have hx' := zero_lt_one.trans_le hx
  have hu : X ≤ U := by
    have h : 1 ≤ 2*X := by linarith
    have h' := rpow_le_rpow_of_exponent_le h hP
    rw [rpow_one] at h'
    exact (show X ≤ 2*X by linarith).trans
      (h'.trans (le_mul_of_one_le_left (by positivity) hC))
  have hu' := hx.trans hu
  have hu₀ := zero_lt_one.trans_le hu'
  have hpow : U^3 = D^3*k^(1/4:ℝ) := by
    unfold U X D
    rw [mul_rpow (by norm_num : (0:ℝ) ≤ 2) hx'.le,← mul_assoc,mul_pow,← rpow_mul hk₀.le,
      ← rpow_mul_natCast hk₀.le,show γ*P*(↑(3:ℕ):ℝ) = 1/4 by unfold γ; norm_num; field_simp; norm_num]
  have hL' : 1 ≤ L' := le_max_left ..
  have h₁ : 4*U^3*L' ≤ √k := by
    rw [hpow,show 4*(D^3*k^(1/4:ℝ))*L' = 4*D^3*L'*k^(1/4:ℝ) by ring]
    refine (mul_le_mul_of_nonneg_right (hK k ((le_max_right ..).trans hk)) (by positivity)).trans ?_
    rw [← rpow_add hk₀,show (1/4:ℝ)+1/4=1/2 by norm_num,sqrt_eq_rpow]
  have h₂ : 4*X*U^2 ≤ 4*U^3 := by
    linarith only [mul_le_mul_of_nonneg_right hu (sq_nonneg U)]
  have h₃ : U ≤ 4*U^3 := (le_self_pow₀ hu' (by decide : (3:ℕ) ≠ 0)).trans
    (le_mul_of_one_le_left (by positivity) (by norm_num))
  refine ⟨hx,hu',?_,h₂.trans ((le_mul_of_one_le_right (by positivity) hL').trans h₁)⟩
  apply le_of_mul_le_mul_right _ (zero_lt_one.trans_le hL')
  exact (mul_le_mul_of_nonneg_right h₃ (zero_le_one.trans hL')).trans (h₁.trans
    ((sqrt_le_self_iff.mpr (.inr hk')).trans (hL.trans (by
      rw [mul_comm L]
      exact mul_le_mul_of_nonneg_left (le_max_right ..) hT.le))))

theorem bins (hx : 1 ≤ X) (hu : 1 ≤ U) (h : 4*X*U^2 ≤ √(k:ℝ))
    (hw : 0 < w) (hm : (m:ℝ) ≤ U) (hW : W ≤ U*w) :
    ∃ n : ℕ, 2*X*W < (n:ℝ)*w ∧ ((m*n:ℕ):ℝ) ≤ √(k:ℝ) ∧ m*n*⌊√(k:ℝ)⌋₊ ≤ k := by
  let n := ⌊2*X*U⌋₊+1
  have hx' := zero_lt_one.trans_le hx
  have hu' := zero_lt_one.trans_le hu
  have hn : 2*X*U < n := by
    simpa only [n,Nat.cast_add,Nat.cast_one] using Nat.lt_floor_add_one (2*X*U)
  have hn' : (n:ℝ) ≤ 4*X*U := by
    simp only [n,Nat.cast_add,Nat.cast_one]
    linarith only [Nat.floor_le (show 0 ≤ 2*X*U by positivity),one_le_mul_of_one_le_of_one_le hx hu]
  have hmn : ((m*n:ℕ):ℝ) ≤ √(k:ℝ) := by
    rw [Nat.cast_mul]
    refine (mul_le_mul hm hn' (Nat.cast_nonneg _) hu'.le).trans ?_
    linarith only [h]
  refine ⟨n,?_,hmn,?_⟩
  · rw [mul_assoc] at hn
    exact (mul_le_mul_of_nonneg_left hW (by positivity : 0 ≤ 2*X)).trans_lt
      (by simpa only [mul_assoc] using mul_lt_mul_of_pos_right hn hw)
  · exact_mod_cast (mul_le_mul hmn (Nat.floor_le (sqrt_nonneg (k:ℝ))) (Nat.cast_nonneg _)
      (sqrt_nonneg _)).trans (mul_self_sqrt (Nat.cast_nonneg k)).le

end LPP.HighPaths
