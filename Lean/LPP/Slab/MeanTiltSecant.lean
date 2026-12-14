module

public import LPP.LowerTail.ScalesWidth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Secants of the mean cost beyond a high-cost column, p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p d : ℝ} {H : ℤ} {j y : ℕ}

/-- Away from the minimizer the secant continues with slope at least
2d. On the opposite side nonnegativity suffices. -/
theorem mean_cost_sign (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p) (hH : 0 < H)
    (h : 2*d*|(y:ℝ)-j| < endpointCost μ p hH y - endpointCost μ p hH j) :
    ∃ σ : ℝ, |σ| = 1 ∧ ∀ z : ℕ, d * |(z:ℝ)-y| ≤
      endpointCost μ p hH z - σ*d*((z:ℝ)-y) := by
  have hy := endpointCost_nonneg hμ hp hH y
  rcases lt_trichotomy j y with hj | rfl | hj
  · refine ⟨1,by norm_num,?_⟩
    intro z
    have hj' : (j:ℝ) < y := Nat.cast_lt.mpr hj
    rw [abs_of_pos (sub_pos.mpr hj')] at h
    rcases le_total z y with hz | hz
    · rw [abs_of_nonpos (sub_nonpos.mpr (Nat.cast_le.mpr hz))]
      linarith only [endpointCost_nonneg hμ hp hH z]
    rw [abs_of_nonneg (sub_nonneg.mpr (Nat.cast_le.mpr hz))]
    have hw : 0 ≤ (z:ℝ)-y := sub_nonneg.mpr (Nat.cast_le.mpr hz)
    have he := endpointCost_secant hμ p hH hj.le hz
    apply le_of_mul_le_mul_left _ (sub_pos.mpr hj')
    linarith only [he,mul_le_mul_of_nonneg_left h.le hw,
      mul_nonneg (sub_nonneg.mpr hj'.le) hy]
  · simp at h
  · refine ⟨-1,by norm_num,?_⟩
    intro z
    have hj' : (y:ℝ) < j := Nat.cast_lt.mpr hj
    rw [abs_of_neg (sub_neg.mpr hj')] at h
    rcases le_total y z with hz | hz
    · rw [abs_of_nonneg (sub_nonneg.mpr (Nat.cast_le.mpr hz))]
      linarith only [endpointCost_nonneg hμ hp hH z]
    rw [abs_of_nonpos (sub_nonpos.mpr (Nat.cast_le.mpr hz))]
    have hw : 0 ≤ (y:ℝ)-z := sub_nonneg.mpr (Nat.cast_le.mpr hz)
    have he := endpointCost_secant hμ p hH hz hj.le
    apply le_of_mul_le_mul_left _ (sub_pos.mpr hj')
    linarith only [he,mul_le_mul_of_nonneg_left h.le hw,
      mul_nonneg (sub_nonneg.mpr hj'.le) hy]

end LPP.Slab
