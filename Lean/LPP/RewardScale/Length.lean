module

public import LPP.RewardScale.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Slice count and duration of the reward interval, (8.4) -/

@[expose] public section
noncomputable section
open Set Real

namespace LPP.RewardScale

/-- Number of consecutive slices needed to ensure the target total score. -/
def J (F₀ A F : ℝ) : ℕ := ⌈F₀*A/F⌉₊

/-- The duration in layers. -/
def τ (F₀ A F : ℝ) (s : ℤ) : ℤ := (J F₀ A F:ℤ)*s

variable {A W F u N η c C F₀ M P : ℝ} {s T : ℤ}

theorem J_pos (hF₀ : 0 < F₀) (hA : 0 < A) (hF : 0 < F) : 0 < J F₀ A F :=
  Nat.ceil_pos.mpr (by positivity)

theorem τ_pos (hF₀ : 0 < F₀) (hA : 0 < A) (hF : 0 < F) (hs : 0 < s) :
    0 < τ F₀ A F s := mul_pos (Int.natCast_pos.mpr (J_pos hF₀ hA hF)) hs

theorem J_score (hF₀ : 0 < F₀) (hA : 0 < A) (hF : 0 < F) :
    F₀ ≤ (J F₀ A F:ℝ)*F/A ∧ (J F₀ A F:ℝ)*F/A ≤ F₀+F/A := by
  constructor
  · rw [le_div_iff₀ hA,← div_le_iff₀ hF]
    exact Nat.le_ceil _
  · have hj : (J F₀ A F:ℝ) < F₀*A/F+1 := Nat.ceil_lt_add_one (by positivity)
    exact (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hj.le hF.le) hA.le).trans_eq
      (by field_simp)

theorem Bounds.J_le (h : Bounds A W F u N η c C) (hN : 1 ≤ N) (hη : η ≤ 1)
    (hc : 0 < c) (hF₀ : 1 ≤ F₀) (hA : 0 < A) (hF : 0 < F) :
    (J F₀ A F:ℝ) ≤ (c⁻¹+1)*F₀*N^(1-η) := by
  have hF₀' := zero_lt_one.trans_le hF₀
  have hN' := zero_lt_one.trans_le hN
  have hl := inv_anti₀ (by positivity : 0 < c*N^(-1+η))
    (h.low.trans (min_le_left ..))
  rw [inv_div,mul_inv,← rpow_neg hN'.le, show -(-1+η) = 1-η by ring] at hl
  have h₁ := one_le_mul_of_one_le_of_one_le hF₀
    (one_le_rpow hN (sub_nonneg.mpr hη))
  have hj : (J F₀ A F:ℝ) < F₀*A/F+1 := Nat.ceil_lt_add_one (by positivity)
  rw [mul_div_assoc] at hj
  linarith only [hj,mul_le_mul_of_nonneg_left hl hF₀'.le,h₁]

theorem Bounds.J_le_power (h : Bounds A W F u N η c C) (hN : 1 ≤ N)
    (hup : N ≤ 2*M^P) (hη : η ∈ Ioo (0:ℝ) 1)
    (hc : 0 < c) (hF₀ : 1 ≤ F₀) (hA : 0 < A) (hF : 0 < F) :
    (J F₀ A F:ℝ) ≤ (2*(c⁻¹+1))*F₀*M^P := by
  have hF₀' := zero_lt_one.trans_le hF₀
  have h₁ : N^(1-η) ≤ N := by
    exact (rpow_le_rpow_of_exponent_le hN (sub_le_self 1 hη.1.le)).trans_eq (rpow_one N)
  refine (h.J_le hN hη.2.le hc hF₀ hA hF).trans ?_
  exact (mul_le_mul_of_nonneg_left (h₁.trans hup)
    (by positivity : 0 ≤ (c⁻¹+1)*F₀)).trans_eq (by ring)

theorem Bounds.τ_relative (h : Bounds A W F u ((T:ℝ)/s) η c C)
    (hs : 0 < s) (hT : 0 < T) (hM : 1 ≤ M) (hN : M ≤ (T:ℝ)/s)
    (hη : η ∈ Ioo (0:ℝ) 1) (hc : 0 < c)
    (hF₀ : 1 ≤ F₀) (hA : 0 < A) (hF : 0 < F) :
    (τ F₀ A F s:ℝ)/T ≤ (c⁻¹+1)*F₀*M^(-η) := by
  have hs' : 0 < (s:ℝ) := Int.cast_pos.mpr hs
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hN' := div_pos hT' hs'
  have hF₀' := zero_lt_one.trans_le hF₀
  have hj := h.J_le (hM.trans hN) hη.2.le hc hF₀ hA hF
  have he : (τ F₀ A F s:ℝ)/T = (J F₀ A F:ℝ)/((T:ℝ)/s) := by
    unfold τ
    push_cast
    field_simp
  rw [he]
  refine (div_le_div_of_nonneg_right hj hN'.le).trans ?_
  rw [mul_div_assoc,← rpow_sub_one hN'.ne', show (1-η)-1 = -η by ring]
  exact mul_le_mul_of_nonneg_left (rpow_le_rpow_of_nonpos
    (zero_lt_one.trans_le hM) hN (neg_nonpos.mpr hη.1.le)) (by positivity)

theorem Bounds.rel_width (h : Bounds A W F u N η c C)
    (hM : 0 < M) (hN : M ≤ N) (hη : 0 < η) (hC : 0 ≤ C) :
    u/W ≤ C*M^(-η) :=
  ((le_max_right ..).trans h.high).trans (mul_le_mul_of_nonneg_left
    (rpow_le_rpow_of_nonpos hM hN (neg_nonpos.mpr hη.le)) hC)

theorem Bounds.gain_at (h : Bounds A W F u N η c C)
    (hM : 0 ≤ M) (hN : M ≤ N) (hη : 0 < η) (hc : 0 ≤ c) :
    c*M^η ≤ F*W/(A*u) :=
  (mul_le_mul_of_nonneg_left (rpow_le_rpow hM hN hη.le) hc).trans h.gain

end LPP.RewardScale
