module

public import LPP.SeparationPosition.Cutoff
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Scales in the annulus iteration, pp. 112–113 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SeparationPosition

def rate (w : ℕ → ℝ) (j : ℕ) : ℝ := w j / 2^j

/-- Consequences of (5.4), (6.18), (6.20) and the deterministic gap test.
The map f takes an index to its most recent comparison record. -/
structure Scales (w : ℕ → ℝ) (f : ℕ → ℕ) (r : ℕ) (κ ξ M C : ℝ) : Prop where
  pos : ∀ p, 0 < w p
  le : ∀ u, f u ≤ u
  compare : ∀ p : ℕ, w r ≤ (2:ℝ)^(M+|(p:ℝ)-r|) * w p
  decay : ∀ u ≤ r, w u ≤ C * (2:ℝ)^(-κ*((r:ℝ)-u)) * w r
  ratio : ∀ u ≤ r, rate w (f u) ≤ C * (2:ℝ)^(ξ*((r:ℝ)-u)) * rate w u

variable {w : ℕ → ℝ} {f : ℕ → ℕ} {x : ℕ → ℝ} {κ ξ M C J : ℝ} {r p m n b j : ℕ}

theorem Scales.rate_pos (h : Scales w f r κ ξ M C) (j : ℕ) : 0 < rate w j :=
  div_pos (h.pos j) (by positivity)

theorem Scales.cost (h : Scales w f r κ ξ M C)
    (hM : 1 ≤ M) (hξ : 0 < ξ) (hξκ : 6*ξ ≤ κ) (hC : 0 < C) (m b : ℕ) :
    let u := cutoff M ξ r m b
    rate w (f u)*2^m ≤ (C^2 * (2:ℝ)^(M+1)) * 2^b * size (w r) (κ/2) r m := by
  intro u
  have hu : u ≤ r := (cutoff_le M ξ r m b).2
  have h₂ := h.decay u hu
  have h₃ := h.ratio u hu
  have hr : (0:ℝ) < 2 := by norm_num
  calc
    _ ≤ C * (2:ℝ)^(ξ*((r:ℝ)-u)) * (C * (2:ℝ)^(-κ*((r:ℝ)-u)) * w r / 2^u) * 2^m := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      exact h₃.trans (mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right h₂
        (by positivity)) (by positivity))
    _ = C^2 * (2:ℝ)^((m:ℝ)-u-(κ-ξ)*((r:ℝ)-u)) * w r := by
      rw [show (m:ℝ)-u-(κ-ξ)*((r:ℝ)-u) =
        ξ*((r:ℝ)-u) + -κ*((r:ℝ)-u) + m - u from by ring,
        Real.rpow_sub hr,Real.rpow_add hr,Real.rpow_add hr,Real.rpow_natCast,Real.rpow_natCast]
      ring
    _ ≤ C^2 * (2:ℝ)^(M+1+b+shape (κ/2) r m) * w r :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le (by norm_num)
          (cutoff_exponent hM hξ hξκ r m b)) (sq_nonneg _)) (h.pos _).le
    _ = _ := by
      rw [Real.rpow_add hr, Real.rpow_add hr, Real.rpow_natCast,size]
      ring

theorem Scales.radius (h : Scales w f r κ ξ M C)
    (hM : 1 ≤ M) (hξ : ξ ∈ Ioc (0:ℝ) 1) (hκ : κ ∈ Ioc (0:ℝ) 1)
    (hJ : 4 ≤ J) (hJξ : 2 ≤ J*ξ)
    (hj : j ≤ cutoff M ξ r m b) (hj' : 0 < j) (hmp : m ≤ p)
    (hb : Bound x (w r) (κ/2) r n (b+1)) (hp : p ≤ n)
    (i : ℕ) (hi : i ≤ 2*2^p) :
    |x i| ≤ (2:ℝ)^(J*((p:ℝ)-j)) * w p := by
  have hr : (0:ℝ) < 2 := by norm_num
  have h₁ : shape (κ/2) r p ≤ |(p:ℝ)-r| := by
    apply max_le _ (le_abs_self _)
    have ha := mul_le_mul_of_nonneg_left (le_abs_self ((p:ℝ)-r)) (half_pos hκ.1).le
    exact ha.trans (mul_le_of_le_one_left (abs_nonneg _) (by linarith only [hκ.2]))
  apply (hb p hp i hi).trans
  rw [size]
  apply le_trans (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_right (h.compare p) (by positivity)) (sq_nonneg _))
  have h₂ := cutoff_radius hM hξ hJ hJξ hj hj' hmp
  have h₃ : ((b:ℝ)+1)*2+(M+|(p:ℝ)-r|)+shape (κ/2) r p ≤ J*((p:ℝ)-j) :=
    by linarith only [h₁,h₂]
  apply le_trans _ (mul_le_mul_of_nonneg_right
    (Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2) h₃) (h.pos p).le)
  rw [Real.rpow_add hr _ (shape ..),Real.rpow_add hr _ (M+_),Real.rpow_mul hr.le,
    Real.rpow_two,Real.rpow_add hr (b:ℝ),Real.rpow_natCast,Real.rpow_one,pow_succ (2:ℝ) b]
  exact le_of_eq (by ac_rfl)

end LPP.SeparationPosition
