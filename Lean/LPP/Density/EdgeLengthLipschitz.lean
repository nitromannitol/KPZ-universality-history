module

public import LPP.Density.EdgeLengthBasic
import Mathlib.Algebra.Order.Group.MinMax
import Mathlib.Tactic.Ring

/-! # Uniform Lipschitz bounds for graph lengths, p. 61 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Metric

namespace LPP.Density

variable {τ h : ℝ}

private theorem scaled_sub (hτ : 0 < τ) (u v : ℝ) :
    |u/τ - v/τ| = τ⁻¹ * |u-v| := by
  rw [← sub_div, abs_div, abs_of_pos hτ, div_eq_mul_inv, mul_comm]

theorem abs_edgeRamp_sub_le (hτ : 0 < τ) (u v : ℝ) :
    |edgeRamp τ u - edgeRamp τ v| ≤ τ⁻¹ * |u-v| := by
  rw [edgeRamp, edgeRamp]
  refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le ?_ ?_)
  · refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le ?_ ?_)
    · rw [sub_sub_sub_cancel_right, scaled_sub hτ]
    · rw [sub_self, abs_zero]; positivity
  · rw [sub_self, abs_zero]; positivity

theorem abs_horizontalLen_sub_le (hτ : 0 < τ) (v w : ℝ) :
    |horizontalLen τ v - horizontalLen τ w| ≤ τ⁻¹ * |v-w| :=
  (abs_edgeRamp_sub_le hτ |v| |w|).trans
    (mul_le_mul_of_nonneg_left (abs_abs_sub_abs_le_abs_sub ..) (by positivity))

private theorem infDist_sub (E : Set ℝ) (v w : ℝ) :
    |infDist v E - infDist w E| ≤ |v-w| := by
  simpa only [Real.dist_eq, NNReal.coe_one, one_mul] using
    (lipschitz_infDist_pt E).dist_le_mul v w

theorem abs_parentLen_sub_le (hτ : 0 < τ) (hh : 0 < h) (E : Set ℝ) (v w : ℝ) :
    |parentLen τ h E v - parentLen τ h E w| ≤ (τ⁻¹ + h⁻¹) * |v-w| := by
  have hb : |edgeRamp τ (infDist v ({0,1} : Set ℝ)) -
      edgeRamp τ (infDist w ({0,1} : Set ℝ))| ≤ (τ⁻¹ + h⁻¹) * |v-w| :=
    (abs_edgeRamp_sub_le hτ _ _).trans (mul_le_mul (le_add_of_nonneg_right (by positivity))
      (infDist_sub _ _ _) (abs_nonneg _) (by positivity))
  rcases E.eq_empty_or_nonempty with rfl | he
  · simpa only [parentLen_empty] using hb
  · rw [parentLen, parentLen, ite_eq_left he, ite_eq_left he]
    refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le hb ?_)
    rw [scaled_sub hh]
    exact mul_le_mul (le_add_of_nonneg_left (by positivity)) (infDist_sub E v w)
      (abs_nonneg _) (by positivity)

theorem lipschitzWith_horizontalLen (hτ : 0 < τ) :
    LipschitzWith (τ⁻¹).toNNReal (horizontalLen τ) := by
  apply LipschitzWith.of_dist_le_mul
  intro v w
  rw [Real.dist_eq, Real.dist_eq, Real.coe_toNNReal _ (by positivity)]
  exact abs_horizontalLen_sub_le hτ v w

theorem lipschitzWith_parentLen (hτ : 0 < τ) (hh : 0 < h) (E : Set ℝ) :
    LipschitzWith (τ⁻¹ + h⁻¹).toNNReal (parentLen τ h E) := by
  apply LipschitzWith.of_dist_le_mul
  intro v w
  rw [Real.dist_eq, Real.dist_eq, Real.coe_toNNReal _ (by positivity)]
  exact abs_parentLen_sub_le hτ hh E v w

/-- Both kinds of edges have the same bound as functions of all the
heights in the sup norm. The 2 accounts for the two endpoints. -/
theorem horizontalLen_endpoints (hτ : 0 < τ) (hh : 0 < h)
    {u u' v v' δ : ℝ} (hu : |u-u'| ≤ δ) (hv : |v-v'| ≤ δ) :
    |horizontalLen τ (u-v) - horizontalLen τ (u'-v')| ≤ 2*(τ⁻¹+h⁻¹)*δ := by
  refine (abs_horizontalLen_sub_le hτ _ _).trans ?_
  rw [sub_sub_sub_comm]
  exact (mul_le_mul (le_add_of_nonneg_right (show 0 ≤ h⁻¹ by positivity))
    ((abs_sub _ _).trans (add_le_add hu hv)) (abs_nonneg _) (by positivity)).trans_eq (by ring)

theorem parentLen_endpoints (hτ : 0 < τ) (hh : 0 < h) (E : Set ℝ)
    {u u' v v' δ : ℝ} (hu : |u-u'| ≤ δ) (hv : |v-v'| ≤ δ) :
    |parentLen τ h E (u-v) - parentLen τ h E (u'-v')| ≤ 2*(τ⁻¹+h⁻¹)*δ := by
  refine (abs_parentLen_sub_le hτ hh E _ _).trans ?_
  rw [sub_sub_sub_comm]
  exact (mul_le_mul_of_nonneg_left ((abs_sub _ _).trans (add_le_add hu hv))
    (show 0 ≤ τ⁻¹+h⁻¹ by positivity)).trans_eq (by ring)

end LPP.Density
