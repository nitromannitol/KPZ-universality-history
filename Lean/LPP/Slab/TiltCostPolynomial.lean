module

public import LPP.Slab.TiltCostBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Absorbing the number of tilted windows, (6.13), p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Slab

variable {c C d s η β D A V X : ℝ} {W w : ℕ}

/-- Absorb a power of X into the exponential of a positive power of X.
In the application, X is one plus the relative label displacement. -/
theorem tilt_polynomial (s : ℝ) (hη : 0 < η) (hd : 0 < d) :
    ∃ B : ℝ, 0 < B ∧ ∀ X : ℝ, 1 ≤ X → X^s ≤ B * exp (d * X^η) := by
  obtain ⟨k,hk⟩ := exists_nat_gt (s/η)
  refine ⟨k.factorial/d^k,by positivity,?_⟩
  intro X hX
  have hx := zero_lt_one.trans_le hX
  have hh := pow_div_factorial_le_exp (d * X^η) (by positivity) k
  have hp : X^s ≤ (X^η)^k := by
    rw [← rpow_mul_natCast hx.le]
    exact rpow_le_rpow_of_exponent_le hX ((div_lt_iff₀' hη).mp hk).le
  rw [mul_pow] at hh
  refine hp.trans ?_
  rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  exact (mul_comm _ _).trans_le (((div_le_iff₀ (by positivity)).mp hh).trans_eq (mul_comm _ _))

/-- The count of covering intervals grows at most polynomially in X. -/
theorem tilt_window_count (hβ : β < 1) (hc : 0 < c) (hX : 1 ≤ X)
    (hW : 0 < W) (hw : 0 < w)
    (h : c * X^(-1/(1-β)) ≤ (w:ℝ)/W) :
    (⌈(W:ℝ)/w⌉₊:ℝ) ≤ (1/c + 1) * X^(1/(1-β)) := by
  have hx := zero_lt_one.trans_le hX
  have hw' : (0:ℝ) < w := Nat.cast_pos.mpr hw
  have hW' : (0:ℝ) < W := Nat.cast_pos.mpr hW
  have hp : 0 < 1-β := sub_pos.mpr hβ
  have hn := (le_div_iff₀ hW').mp h
  rw [neg_div, rpow_neg hx.le, ← div_eq_mul_inv] at hn
  refine (Nat.ceil_lt_add_one (by positivity : 0 ≤ (W:ℝ)/w)).le.trans ?_
  rw [add_mul,one_mul]
  refine add_le_add ?_ (one_le_rpow hX (by positivity))
  field_simp at hn ⊢
  linarith only [hn]

/-- At the high-score threshold the exponent contains powers of D and X.
One half absorbs the polynomial, and the other gives the final tail. -/
theorem tilt_threshold (hβ : β < 1) (hη : 0 < η) (hC : 0 < C)
    (hD : 1 ≤ D) (hX : 1 ≤ X) (hA : 0 < A) (hV : 0 < V)
    (h : V/A ≤ C * D^β * X^(-η)) :
    (1/(16*C)) * X^η + (1/(16*C)) * D^(1-β) ≤ D*A/8/V := by
  have hx := zero_lt_one.trans_le hX
  have hd := zero_lt_one.trans_le hD
  have h₁ := one_le_rpow hX hη.le
  have h₂ := one_le_rpow hD (sub_pos.mpr hβ).le
  have ht : X^η + D^(1-β) ≤ 2*(X^η * D^(1-β)) := by
    linarith only [le_mul_of_one_le_right (zero_le_one.trans h₁) h₂,
      le_mul_of_one_le_left (zero_le_one.trans h₂) h₁]
  rw [← mul_add]
  refine (mul_le_mul_of_nonneg_left ht (by positivity : 0 ≤ 1/(16*C))).trans ?_
  rw [rpow_sub hd, rpow_one]
  rw [rpow_neg hx.le] at h
  field_simp at h ⊢
  linarith only [h]

end LPP.Slab
