module

public import LPP.Growth.FirstHeightRatio
public import LPP.Growth.Doubling
import Mathlib.Tactic.Linarith

/-!
# Iterating ratio doubling at geometric cost levels, p. 70

Use the first dyadic height reaching each level. The factor four
in the overshoot is absorbed by spacing the levels by 4L.
These heights may reach 2N, where the uniform comparison for Q
still applies.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p L D : ℝ} {a N : ℤ}

theorem widthRatio_firstHeight (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hL : 1 < L) (hd : ∀ {r m : ℤ} (hr : 0 < r) (hm : 0 < m), r ≤ m →
      L * costScale μ p hr ≤ costScale μ p hm → 2 * widthRatio μ p hr ≤ widthRatio μ p hm)
    (ha : 0 < a) (hN : 0 < N) (haN : a ≤ N) {j : ℕ}
    (hj : (4*L)^j * costScale μ p ha ≤ firstConstant * costScale μ p hN) :
    (2:ℝ)^j * widthRatio μ p ha ≤ widthRatio μ p (firstHeight_pos μ p ha (4*L) j) := by
  have hK : 1 < 4*L := by linarith only [hL]
  induction j with
  | zero =>
    rw [pow_zero, one_mul]
    exact le_of_eq (by congr 1; exact (firstHeight_zero μ p ha (4*L)).symm)
  | succ j ih =>
    have hi := ih (firstHeight_level hμ hp ha hN hK hj (Nat.le_succ j))
    have hmono := firstHeight_mono hμ hp ha hN haN hK hj (Nat.le_succ j)
    have hs := firstHeight_next_scale hμ hp ha hN haN hK hj
    rw [pow_succ', mul_assoc]
    refine (mul_le_mul_of_nonneg_left hi zero_le_two).trans (hd _ _ hmono ?_)
    linarith only [hs]

theorem widthRatio_levels (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hL : 1 < L) (hd : ∀ {r m : ℤ} (hr : 0 < r) (hm : 0 < m), r ≤ m →
      L * costScale μ p hr ≤ costScale μ p hm → 2 * widthRatio μ p hr ≤ widthRatio μ p hm)
    (ha : 0 < a) (hN : 0 < N) (haN : a ≤ N)
    (hmax : ∀ {m : ℤ} (hm : 0 < m), m ≤ 2*N → widthRatio μ p hm ≤ D * widthRatio μ p hN) :
    ∃ j : ℕ, costScale μ p hN / costScale μ p ha ≤ (4*L / firstConstant) * (4*L)^j ∧
      (2:ℝ)^j * widthRatio μ p ha ≤ D * widthRatio μ p hN := by
  have hK : 1 < 4*L := by linarith only [hL]
  have ha' := costScale_pos hμ hp ha
  have hbound (j : ℕ)
      (hj : firstConstant * costScale μ p hN / costScale μ p ha ≤ (4*L)^(j+1)) :
      costScale μ p hN / costScale μ p ha ≤ (4*L / firstConstant) * (4*L)^j := by
    rw [div_mul_eq_mul_div, le_div_iff₀' firstConstant_pos, ← mul_div_assoc, ← pow_succ']
    exact hj
  rcases le_or_gt 1 (firstConstant * costScale μ p hN / costScale μ p ha) with ht | ht
  · obtain ⟨j,hlo,hhi⟩ := exists_nat_pow_near ht hK
    have hj := (le_div_iff₀ ha').mp hlo
    have hm := (firstHeight_bounds hμ hp ha hN haN hK hj).2.1
    exact ⟨j,hbound j hhi.le,(widthRatio_firstHeight hμ hp hL hd ha hN haN hj).trans (hmax _ hm)⟩
  · exact ⟨0,hbound 0 (by simpa using (ht.trans hK).le),
      by simpa only [pow_zero,one_mul] using hmax ha (by omega)⟩

end LPP.Growth
