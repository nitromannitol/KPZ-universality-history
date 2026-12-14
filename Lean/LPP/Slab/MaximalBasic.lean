module

public import LPP.Slab.RowsSigned
import Mathlib.Tactic.Linarith

/-! # The one-sided maximal variable of (6.5), pp. 71–73 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Stationary Directional

/-- The centered horizontal increment from the origin. -/
def S₁ (p : ℝ) (i : ℤ) (s : State) : ℝ := centered p 0 0 (i,0) s

/-- The running maximum of the negative centered increments, including i = 0. -/
def rowDeficit (p : ℝ) (n : ℕ) (s : State) : ℝ :=
  ⨆ i : Icc (-(n:ℤ)) (n:ℤ), -S₁ p i s

/-- The normalized variable in (6.5), with a general positive scale L. -/
def rowMaximum (p : ℝ) (n : ℕ) (L : ℝ) (s : State) : ℝ :=
  (|S₁ p n s| + rowDeficit p n s) / L

theorem measurable_S₁ (p : ℝ) (i : ℤ) : Measurable (S₁ p i) := measurable_centered ..

theorem measurable_rowDeficit (p : ℝ) (n : ℕ) : Measurable (rowDeficit p n) :=
  Measurable.iSup fun i => (measurable_S₁ p i).neg

theorem measurable_rowMaximum (p : ℝ) (n : ℕ) (L : ℝ) : Measurable (rowMaximum p n L) :=
  ((measurable_S₁ p n).norm.add (measurable_rowDeficit p n)).div_const L

theorem S₁_eq (p q : ℝ) (i : ℤ) (s : State) :
    S₁ p i s = centered p q 0 (i,0) s := by simp [S₁,centered]

@[simp] theorem S₁_zero (p : ℝ) (s : State) : S₁ p 0 s = 0 :=
  centered_self p 0 0 s

theorem signedS_left (p : ℝ) (k : ℕ) (s : State) :
    signedS p (-1) 0 k s = -S₁ p k s := by
  rw [signedS, show movingEnd (-1) 0 k = ((k:ℤ),0) by norm_num [movingEnd]]
  exact centered_swap p 0 s 0 (k,0)

theorem signedS_right (p : ℝ) (k : ℕ) (s : State) :
    signedS p 1 0 k s = -S₁ p (-(k:ℤ)) s := by
  rw [signedS, show movingEnd 1 0 k = (-(k:ℤ),0) by simp [movingEnd]]
  exact centered_swap p 0 s 0 (-(k:ℤ),0)

theorem signedS_terminal (p : ℝ) (k : ℕ) (s : State) :
    signedS p 1 (k,0) k s = S₁ p k s := by
  rw [signedS, show movingEnd 1 (k,0) k = 0 by ext <;> simp [movingEnd]]
  rfl

variable {p L z : ℝ} {n : ℕ} {s : State}

theorem neg_S₁_le_rowDeficit (p : ℝ) {i : ℤ} (hi : |i| ≤ (n:ℤ)) (s : State) :
    -S₁ p i s ≤ rowDeficit p n s := by
  let J := Icc (-(n:ℤ)) (n:ℤ)
  have : Finite J := (finite_Icc _ _).to_subtype
  exact le_ciSup (Finite.bddAbove_range (fun j : J => -S₁ p j s)) ⟨i,abs_le.mp hi⟩

theorem rowDeficit_nonneg (p : ℝ) (n : ℕ) (s : State) : 0 ≤ rowDeficit p n s := by
  simpa only [S₁_zero,neg_zero] using
    neg_S₁_le_rowDeficit p (show |(0:ℤ)| ≤ (n:ℤ) by simp) s

theorem rowMaximum_nonneg (p : ℝ) (n : ℕ) (hL : 0 < L) (s : State) :
    0 ≤ rowMaximum p n L s :=
  div_nonneg (add_nonneg (abs_nonneg _) (rowDeficit_nonneg p n s)) hL.le

theorem abs_S₁_le_rowMaximum (p : ℝ) (n : ℕ) (hL : 0 < L) (s : State) :
    |S₁ p n s| ≤ rowMaximum p n L s * L := by
  rw [rowMaximum, div_mul_cancel₀ _ hL.ne']
  exact le_add_of_nonneg_right (rowDeficit_nonneg p n s)

theorem neg_S₁_le_rowMaximum (p : ℝ) {i : ℤ} (hi : |i| ≤ (n:ℤ)) (hL : 0 < L) (s : State) :
    -S₁ p i s ≤ rowMaximum p n L s * L := by
  rw [rowMaximum, div_mul_cancel₀ _ hL.ne']
  exact (neg_S₁_le_rowDeficit p hi s).trans (le_add_of_nonneg_left (abs_nonneg _))

/-- The three specified endpoints of p. 73 control all terms, including the
positive part of the increment at n, which is absent from the running maximum. -/
theorem rowMaximum_le (hL : 0 < L) (hz : 0 ≤ z)
    (hl : ∀ k : ℕ, k ≤ n → signedS p (-1) 0 k s ≤ z * L)
    (hr : ∀ k : ℕ, k ≤ n → signedS p 1 0 k s ≤ z * L)
    (ht : signedS p 1 (n,0) n s ≤ z * L) :
    |rowMaximum p n L s| ≤ 2*z := by
  have ha : |S₁ p n s| ≤ z*L := by
    rw [abs_le, ← neg_le, ← signedS_left, ← signedS_terminal]
    exact ⟨hl n le_rfl,ht⟩
  have hd : rowDeficit p n s ≤ z*L := by
    refine Real.iSup_le (fun i => ?_) (mul_nonneg hz hL.le)
    obtain ⟨i,hi,hi'⟩ := i
    rcases le_total 0 i with h | h
    · simpa only [signedS_left, Int.toNat_of_nonneg h] using hl i.toNat (by omega)
    · simpa only [signedS_right, Int.toNat_of_nonneg (neg_nonneg.mpr h), neg_neg] using
        hr (-i).toNat (by omega)
  rw [abs_of_nonneg (rowMaximum_nonneg p n hL s),rowMaximum,div_le_iff₀ hL]
  linarith only [ha,hd]

end LPP.Slab
