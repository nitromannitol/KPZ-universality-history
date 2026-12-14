module

public import LPP.Nearby.Measure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Intervals of labels with gaps at consecutive scales, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Nearby

/-- The intervals are indexed starting at zero. Their length and the
gap to the next one have the same exponential rate. -/
structure Intervals (p σ γ Δ θ k : ℝ) where
  left : ℕ → ℝ
  right : ℕ → ℝ
  length : ∀ l : ℕ, k*(2:ℝ)^(-θ*(l:ℝ))*Δ ≤ right l - left l
  near : ∀ l : ℕ, ∀ z ∈ Icc (left l) (right l), |z-p| ≤ 4*γ*Δ
  side : ∀ l : ℕ, ∀ z ∈ Icc (left l) (right l), 2*k*Δ ≤ σ*(p-z)
  gap : ∀ l : ℕ, ∀ z ∈ Icc (left l) (right l), ∀ y ∈ Icc (left (l+1)) (right (l+1)),
    2*(k*(2:ℝ)^(-θ*(l:ℝ)))*Δ ≤ σ*(y-z)

variable {p σ γ Δ θ k : ℝ}

private theorem signed_interval (hσ : |σ| = 1) (p x y : ℝ) :
    ∃ a b : ℝ, b-a = y-x ∧ ∀ z ∈ Icc a b, σ*(p-z) ∈ Icc x y := by
  rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with rfl|rfl
  · refine ⟨p-y,p-x,by ring,?_⟩
    rintro z ⟨hl,hu⟩
    constructor <;> linarith
  refine ⟨p+x,p+y,by ring,?_⟩
  rintro z ⟨hl,hu⟩
  constructor <;> linarith

/-- Take a quarter of each difference between successive geometric
distances for the interval, leaving three quarters for the gap. -/
theorem exists_intervals (hγ : 0 < γ) (hθ : 0 < θ) :
    ∃ k : ℝ, 0 < k ∧ k ≤ γ ∧ ∀ p σ Δ : ℝ, |σ| = 1 → 0 < Δ →
      Nonempty (Intervals p σ γ Δ θ k) := by
  let r := (2:ℝ)^(-θ)
  have hr : 0 < r := by unfold r; positivity
  have hr' : r < 1 := by
    have h := rpow_lt_rpow_of_exponent_lt (by norm_num : 1 < (2:ℝ)) (neg_lt_zero.mpr hθ)
    rwa [rpow_zero] at h
  let k := γ * (1-r) / 4
  have hk : 0 < k := div_pos (mul_pos hγ (sub_pos.mpr hr')) (by norm_num)
  have hk' : 2*k ≤ γ := by unfold k; linarith only [hγ,mul_pos hγ hr]
  refine ⟨k,hk,by linarith only [hk',hk],?_⟩
  intro p σ Δ hσ hΔ
  let d (l : ℕ) := (2:ℝ)^(-θ*(l:ℝ))
  have hd (l) : 0 < d l := by unfold d; positivity
  have hd' (l) : d l ≤ 1 :=
    rpow_le_one_of_one_le_of_nonpos (by norm_num) (mul_nonpos_of_nonpos_of_nonneg
      (neg_nonpos.mpr hθ.le) (Nat.cast_nonneg _))
  have hstep (l : ℕ) : d (l+1) = r * d l := by
    unfold d r
    rw [Nat.cast_add,Nat.cast_one,mul_add,mul_one,rpow_add (by norm_num),mul_comm]
  let x (l : ℕ) := (γ+(γ-k)*d l)*Δ
  let y (l : ℕ) := (γ+γ*d l)*Δ
  choose a b he hi using fun l => signed_interval hσ p (x l) (y l)
  have hl (l : ℕ) (z : ℝ) (hz : z ∈ Icc (a l) (b l)) : 2*k*Δ ≤ σ*(p-z) := by
    refine le_trans ?_ (hi l z hz).1
    refine mul_le_mul_of_nonneg_right (hk'.trans (le_add_of_nonneg_right ?_)) hΔ.le
    exact mul_nonneg (by linarith only [hk',hk]) (hd l).le
  refine ⟨a,b,?_,?_,hl,?_⟩
  · intro l
    rw [he]
    exact le_of_eq (by unfold x y d; ring)
  · intro l z hz
    rw [abs_sub_comm,← one_mul |p-z|,← hσ,← abs_mul,
      abs_of_nonneg ((by positivity : 0 ≤ 2*k*Δ).trans (hl l z hz))]
    refine (hi l z hz).2.trans (mul_le_mul_of_nonneg_right ?_ hΔ.le)
    linarith only [hγ,mul_le_of_le_one_right hγ.le (hd' l)]
  · intro l z hz u hu
    have h := sub_le_sub (hi l z hz).1 (hi (l+1) u hu).2
    rw [show σ*(p-z) - σ*(p-u) = σ*(u-z) by ring] at h
    refine le_trans ?_ h
    unfold x y
    rw [hstep]
    change 2 * (k*d l) * Δ ≤ _
    have hs : 0 < k * d l * Δ := mul_pos (mul_pos hk (hd l)) hΔ
    unfold k at *
    linarith only [hs]

end LPP.Nearby
