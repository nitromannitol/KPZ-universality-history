module

public import LPP.SeparationPosition.Tilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Deterministic annulus iteration of Lemma 9.1, pp. 112–113 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SeparationPosition

variable {w : ℕ → ℝ} {f : ℕ → ℕ} {x : ℕ → ℝ} {κ ξ M c C J D : ℝ} {r m n b j₀ : ℕ}

theorem Scales.osc (hs : Scales w f r κ ξ M C) (hf : ∀ u, f (f u) = f u)
    (hM : 1 ≤ M) (hξ : ξ ∈ Ioc (0:ℝ) 1) (hκ : κ ∈ Ioc (0:ℝ) 1)
    (hξκ : 6*ξ ≤ κ) (hJ : 4 ≤ J) (hJξ : 2 ≤ J*ξ) (h₀ : 0 < j₀)
    (hc : 0 < c) (hC : 0 < C) (hsmall : ∀ j < j₀, 1 ≤ C*rate w j)
    (hD : ∀ i ≤ 2*2^n, |x i| ≤ D)
    (hsep : ∀ j ≤ r, 4*D < (c*rate w j)*2^n)
    (hlip : ∀ l u : ℕ, l ≤ u → |x u-x l| ≤ (u:ℝ)-l)
    (ht : Annuli x w f r n j₀ ξ M J c C)
    (hb : Bound x (w r) (κ/2) r n (b+1))
    (hm : m ∈ Icc 1 n) (i : ℕ) (hi : i ∈ Icc (2^m) (2*2^m)) :
    |x i-x (2^m)| ≤ (2*C * (C^2 * (2:ℝ)^(M+1))) * 2^b * size (w r) (κ/2) r m := by
  let j := f (cutoff M ξ r m b)
  have hjr : j ≤ r := (hs.le _).trans (cutoff_le M ξ r m b).2
  have hjp := hs.rate_pos j
  have hosc : |x i-x (2^m)| ≤ 2*(C*rate w j)*2^m := by
    rcases lt_or_ge j j₀ with hj|hj
    · have h : (i:ℝ) ≤ 2*2^m := by exact_mod_cast hi.2
      have hx := hlip _ _ hi.1
      rw [Nat.cast_pow,Nat.cast_ofNat] at hx
      have hp := mul_le_mul_of_nonneg_right (hsmall j hj) (by positivity : (0:ℝ) ≤ 2^m)
      linarith only [hp,hx,h,show (0:ℝ) ≤ 2^m by positivity]
    exact chain_oscillation (hs.chain hf hM hξ hκ hJ hJξ h₀ hm rfl hj hb ht)
      hm.2 (mul_pos hc hjp).le (mul_pos hC hjp).le hD (hsep j hjr) hi
  apply hosc.trans
  have hv := mul_le_mul_of_nonneg_left (hs.cost hM hξ.1 hξκ hC m b)
    (by positivity : (0:ℝ) ≤ 2*C)
  simp only [mul_assoc] at hv ⊢
  exact hv

/-- A common deterministic constant in (9.1). Here n is the index of
the last dyadic annulus, not the separation parameter. -/
theorem retained_bound (hM : 1 ≤ M) (hξ : ξ ∈ Ioc (0:ℝ) 1) (hκ : κ ∈ Ioc (0:ℝ) 1)
    (hξκ : 6*ξ ≤ κ) (hJ : 4 ≤ J) (hJξ : 2 ≤ J*ξ) (h₀ : 0 < j₀)
    (hc : 0 < c) (hC : 0 < C) :
    ∃ K : ℝ, 0 < K ∧ ∀ {w : ℕ → ℝ} {f : ℕ → ℕ} {x : ℕ → ℝ} {r n : ℕ} {D : ℝ},
      r+2 ≤ n → Scales w f r κ ξ M C → (∀ u, f (f u) = f u) →
      (∀ j < j₀, 1 ≤ C*rate w j) → 2 ≤ C*size (w r) (κ/2) r 0 →
      (∀ i ≤ 2*2^n, |x i| ≤ D) → (∀ j ≤ r, 4*D < (c*rate w j)*2^n) →
      x 0 = 0 → (∀ l u : ℕ, l ≤ u → |x u-x l| ≤ (u:ℝ)-l) →
      Annuli x w f r n j₀ ξ M J c C → ∀ i ≤ 8*2^r, |x i| ≤ K*w r := by
  let C' := max C (2*C * (C^2 * (2:ℝ)^(M+1)))
  obtain ⟨K,hK,h⟩ := envelope_bound
    (show κ/2 ∈ Ioc (0:ℝ) 1 from ⟨half_pos hκ.1,by linarith only [hκ.2]⟩) C'
  refine ⟨K,hK,?_⟩
  intro w f x r n D hr hs hf hsmall hstart hD hsep hzero hlip ht
  apply h (hs.pos _) x r n hr
  · intro i hi
    have h₁ := hlip 0 i (Nat.zero_le _)
    rw [hzero,sub_zero,Nat.cast_zero,sub_zero] at h₁
    exact (h₁.trans (show (i:ℝ) ≤ 2 by exact_mod_cast hi)).trans
      (hstart.trans (mul_le_mul_of_nonneg_right (le_max_left ..) (size_pos (hs.pos _) _ _ _).le))
  intro b hb m hm i hi
  exact (hs.osc hf hM hξ hκ hξκ hJ hJξ h₀ hc hC hsmall hD hsep hlip ht hb hm i hi).trans
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_right ..)
      (by positivity)) (size_pos (hs.pos _) _ _ _).le)

end LPP.SeparationPosition
