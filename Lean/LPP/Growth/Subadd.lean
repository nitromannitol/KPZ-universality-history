module

public import LPP.LowerTail.ScaleBounds
public import LPP.LowerTail.ScalesAdd
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Subadditive scales in the height, p. 67

The expected free loss and the minimum endpoint cost are already
subadditive by the concatenation estimates of §3. Their sum is comparable
to the original scale. Taking its running maximum preserves both estimates.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {m n r : ℤ}

/-- The sum `B_m = e_m + b_m`, where `b_m` is the expected negative part. -/
def lossScale (hm : 0 < m) : ℝ := minCost μ p hm + freeLoss μ p hm

/-- Running maximum `M_m` over positive integer heights through `m`. -/
def maxScale (_hm : 0 < m) : ℝ := ⨆ r : Ioc (0 : ℤ) m, lossScale μ p r.property.1

theorem maxScale_spec (hm : 0 < m) :
    ∃ (r : ℤ) (hr : 0 < r), r ≤ m ∧ lossScale μ p hr = maxScale μ p hm := by
  have : Nonempty (Ioc (0 : ℤ) m) := ⟨m, hm, le_rfl⟩
  obtain ⟨r, hr⟩ := exists_eq_ciSup_of_finite
    (f := fun r : Ioc (0 : ℤ) m => lossScale μ p r.property.1)
  exact ⟨r, r.property.1, r.property.2, hr⟩

theorem lossScale_le_maxScale (hr : 0 < r) (hm : 0 < m) (hrm : r ≤ m) :
    lossScale μ p hr ≤ maxScale μ p hm :=
  le_ciSup (Set.finite_range (fun r : Ioc (0 : ℤ) m => lossScale μ p r.property.1)).bddAbove
    (⟨r, hr, hrm⟩ : Ioc (0 : ℤ) m)

theorem maxScale_mono (hr : 0 < r) (hm : 0 < m) (hrm : r ≤ m) :
    maxScale μ p hr ≤ maxScale μ p hm := by
  obtain ⟨_, hk, hkr, he⟩ := maxScale_spec μ p hr
  exact he.ge.trans (lossScale_le_maxScale μ p hk hm (hkr.trans hrm))

variable {μ p} (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
include hμ hp

/-- Both summands are subadditive with constant one. -/
theorem lossScale_add (hm : 0 < m) (hn : 0 < n) :
    lossScale μ p (add_pos hm hn) ≤ lossScale μ p hm + lossScale μ p hn := by
  unfold lossScale
  rw [add_add_add_comm (minCost μ p hm)]
  exact add_le_add (minCost_add hμ hp hm hn) (freeLoss_add hμ hp hm hn)

theorem costScale_half_le_lossScale (hm : 0 < m) :
    costScale μ p hm / 2 ≤ lossScale μ p hm := by
  unfold lossScale costScale
  linarith only [minCost_nonneg hμ hp hm, freeAbsMean_le_loss hμ hp hm]

theorem lossScale_le_costScale (hm : 0 < m) : lossScale μ p hm ≤ costScale μ p hm :=
  add_le_add le_rfl (freeLoss_le hμ hp hm)

theorem lossScale_pos (hm : 0 < m) : 0 < lossScale μ p hm :=
  (half_pos (costScale_pos hμ hp hm)).trans_le (costScale_half_le_lossScale hμ hp hm)

theorem maxScale_pos (hm : 0 < m) : 0 < maxScale μ p hm :=
  (lossScale_pos hμ hp hm).trans_le (lossScale_le_maxScale μ p hm hm le_rfl)

theorem maxScale_le_costScale (hm : 0 < m) :
    maxScale μ p hm ≤ (shortCost + 2) * costScale μ p hm := by
  obtain ⟨_, hr, hrm, he⟩ := maxScale_spec μ p hm
  exact he.ge.trans ((lossScale_le_costScale hμ hp hr).trans (short_scale_le hμ hp hm hr hrm))

theorem scale_comparison (hm : 0 < m) :
    costScale μ p hm / 2 ≤ lossScale μ p hm ∧ lossScale μ p hm ≤ costScale μ p hm ∧
      lossScale μ p hm ≤ maxScale μ p hm ∧
      maxScale μ p hm ≤ (shortCost + 2) * costScale μ p hm :=
  ⟨costScale_half_le_lossScale hμ hp hm, lossScale_le_costScale hμ hp hm,
    lossScale_le_maxScale μ p hm hm le_rfl, maxScale_le_costScale hμ hp hm⟩

/-- If the maximizing height is beyond the first cut, charge the first
piece at its exact height, without taking a maximum there. -/
theorem maxScale_split (hm : 0 < m) (hn : 0 < n) :
    maxScale μ p (add_pos hm hn) ≤
      max (maxScale μ p hm) (lossScale μ p hm + maxScale μ p hn) := by
  obtain ⟨r, hr, hrmn, he⟩ := maxScale_spec μ p (add_pos hm hn)
  rw [← he]
  rcases le_or_gt r m with h | h
  · exact le_max_of_le_left (lossScale_le_maxScale μ p hr hm h)
  apply le_max_of_le_right
  have hd := sub_pos.mpr h
  have hs := (lossScale_add hμ hp hm hd).trans
    (add_le_add le_rfl (lossScale_le_maxScale μ p hd hn (by omega)))
  simpa only [show m + (r-m) = r by omega] using hs

theorem maxScale_add (hm : 0 < m) (hn : 0 < n) :
    maxScale μ p (add_pos hm hn) ≤ maxScale μ p hm + maxScale μ p hn :=
  (maxScale_split hμ hp hm hn).trans (max_le (le_add_of_nonneg_right (maxScale_pos hμ hp hn).le)
    (add_le_add (lossScale_le_maxScale μ p hm hm le_rfl) le_rfl))

theorem lossScale_mul (hm : 0 < m) {k : ℕ} (hk : 0 < k) :
    lossScale μ p (mul_pos (Int.natCast_pos.mpr hk) hm) ≤ k * lossScale μ p hm := by
  unfold lossScale
  rw [mul_add]
  exact add_le_add (minCost_mul hμ hp hm hk) (freeLoss_mul hμ hp hm hk)

theorem maxScale_mul (hm : 0 < m) {k : ℕ} (hk : 0 < k) :
    maxScale μ p (mul_pos (Int.natCast_pos.mpr hk) hm) ≤ k * maxScale μ p hm := by
  induction k, hk using Nat.le_induction with
  | base => simp
  | succ k hk ih =>
    have h := (maxScale_add hμ hp (mul_pos (Int.natCast_pos.mpr hk) hm) hm).trans
      (add_le_add ih le_rfl)
    simpa only [Nat.cast_succ, add_mul, one_mul] using h

/-- At most `k` full pieces and a remainder of height at most `m`. -/
theorem maxScale_tiling (hm : 0 < m) (hn : 0 < n) (k : ℕ) (h : n ≤ k * m + m) :
    maxScale μ p hn ≤ k * lossScale μ p hm + maxScale μ p hm := by
  induction k generalizing n with
  | zero =>
    simp only [Nat.cast_zero, zero_mul, zero_add] at h ⊢
    exact maxScale_mono μ p hn hm h
  | succ k ih =>
    have hB := (lossScale_pos hμ hp hm).le
    rcases le_or_gt n m with hnm | hmn
    · exact (maxScale_mono μ p hn hm hnm).trans (le_add_of_nonneg_left (by positivity))
    have hd := sub_pos.mpr hmn
    have ht : maxScale μ p hn ≤
        max (maxScale μ p hm) (lossScale μ p hm + maxScale μ p hd) := by
      simpa only [show m + (n-m) = n by omega] using maxScale_split hμ hp hm hd
    refine ht.trans (max_le (le_add_of_nonneg_left (by positivity)) ?_)
    rw [Nat.cast_succ, add_mul, one_mul] at h ⊢
    refine (add_le_add le_rfl (ih hd (by omega))).trans_eq ?_
    ring

end LPP.Growth
