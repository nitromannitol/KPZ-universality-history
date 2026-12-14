module

public import LPP.Profile.TranslationVariation
public import LPP.Profile.TranslationIntegrable

/-! # Freezing a test during translation, p. 58 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Interval NNReal

namespace LPP.Profile
open Stationary

/-- The error in replacing a test by a constant along one monotone output
is bounded by its maximum change times the absolute output displacement. -/
theorem abs_lineIntegral_sub_mul_le {F J : ℝ → ℝ} {L : ℝ≥0}
    (hf : Continuous F) (hj : LipschitzWith L J) (hm : Monotone J)
    {a b c E : ℝ} (hb : ∀ z ∈ [[a,b]], |F z - c| ≤ E) :
    |lineIntegral F J a b - c * (J b - J a)| ≤ E * |J b - J a| := by
  have h {l r : ℝ} (hlr : l ≤ r) (ht : ∀ z ∈ [[l,r]], |F z - c| ≤ E) :
      |lineIntegral F J l r - c * (J r - J l)| ≤ E * |J r - J l| := by
    have ha : AbsolutelyContinuousOnInterval J l r :=
      hj.lipschitzOnWith.absolutelyContinuousOnInterval
    have he : lineIntegral F J l r - c * (J r - J l) =
        ∫ z in l..r, (F z - c) * deriv J z := by
      simp_rw [sub_mul]
      rw [intervalIntegral.integral_sub (lineIntegrable hf hj _ _)
        (ha.intervalIntegrable_deriv.const_mul _), intervalIntegral.integral_const_mul,
        ha.integral_deriv_eq_sub]
      rfl
    rw [he, ← Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr (hm hlr))]
    refine (intervalIntegral.norm_integral_le_of_norm_le hlr ?_
      (ha.intervalIntegrable_deriv.const_mul E)).trans_eq ?_
    · filter_upwards with z hz
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg hm.deriv_nonneg]
      exact mul_le_mul_of_nonneg_right (ht z (by
        rw [uIcc_of_le hlr]; exact Ioc_subset_Icc_self hz)) hm.deriv_nonneg
    · rw [intervalIntegral.integral_const_mul, ha.integral_deriv_eq_sub]
  rcases le_total a b with hab | hba
  · exact h hab hb
  rw [lineIntegral_symm, ← neg_sub (J a), mul_neg, neg_sub_neg, abs_neg, abs_sub_comm]
  exact h hba (by rwa [uIcc_comm])

theorem sum_cutOutput_step (w : ℕ → Row) (h : Row) (j : ℤ) (s : ℕ) (a : ℝ) :
    ∑ x ∈ Finset.Icc (j - s) j,
      (cutOutput w h j s a (x+1) - cutOutput w h j s a x) =
      Qs w s (lifted h a) j - Qs w s h j := by
  have he : Finset.Icc (j - s) j = Finset.Ico (j - s) (j + 1) := by
    ext; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega
  rw [he, sum_Ico_step _ (by omega), cutOutput_finish, cutOutput_start]

theorem abs_segmentIntegral_sub_mul_le (w : ℕ → Row) (h : Row) (j : ℤ) (s : ℕ) (x : ℤ) (a : ℝ)
    {T : Row → ℝ} (ht : Continuous T) {c E : ℝ}
    (hb : ∀ z ∈ [[h x, h (x+1) + a]], |T (Qs w s (segment h x a z)) - c| ≤ E) :
    |segmentIntegral w h j s x a T - c *
      (cutOutput w h j s a (x+1) - cutOutput w h j s a x)| ≤
      E * |cutOutput w h j s a (x+1) - cutOutput w h j s a x| := by
  have hf : Continuous (fun z => T (Qs w s (segment h x a z))) :=
    ht.comp (continuous_Qs_comp continuous_const
      (continuous_segment x continuous_const continuous_const continuous_id) s)
  have he := abs_lineIntegral_sub_mul_le hf (segment_Qs_lipschitz w h s x j a)
    (segment_Qs_monotone w h s x j a) hb
  rw [segment_end] at he
  exact he

theorem abs_sum_segmentIntegral_sub_le (w : ℕ → Row) (h : Row) (j : ℤ) (s : ℕ) (a : ℝ)
    {T : Row → ℝ} (ht : Continuous T) {c U E : ℝ} (hE : 0 ≤ E)
    (hU : ∀ x ∈ Icc (j - s) j, |h (x+1) + a - h x| ≤ U)
    (hT : ∀ x ∈ Icc (j - s) j, ∀ z ∈ [[h x, h (x+1) + a]],
      |T (Qs w s (segment h x a z)) - c| ≤ E) :
    |(∑ x ∈ Finset.Icc (j - s) j, segmentIntegral w h j s x a T) -
      c * (Qs w s (lifted h a) j - Qs w s h j)| ≤ E * (4 * U) := by
  rw [← sum_cutOutput_step, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine (Finset.abs_sum_le_sum_abs ..).trans ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (translationVariation_le w h j s a hU) hE)
  rw [translationVariation, Finset.mul_sum]
  exact Finset.sum_le_sum fun x hx => abs_segmentIntegral_sub_mul_le w h j s x a ht
    (hT x (Finset.mem_Icc.mp hx))

theorem abs_translateIntegral_sub_le (j : ℤ) (s : ℕ) (a : ℝ) (σ : State)
    {T : Row → ℝ} (ht : Continuous T) {U E : ℝ} (hE : 0 ≤ E)
    (hU : let h := pinned (-(s : ℤ)) σ
          ∀ x ∈ Icc (j - s) j, |h (x+1) + a - h x| ≤ U)
    (hT : let h := pinned (-(s : ℤ)) σ
          ∀ x ∈ Icc (j - s) j, ∀ z ∈ [[h x, h (x+1) + a]],
            |T (Qs (later s σ) s (segment h x a z)) - T (Qs (later s σ) s h)| ≤ E) :
    |translateIntegral j s a T σ -
      T (Qs (later s σ) s (pinned (-(s : ℤ)) σ)) * Dstar j s a σ| ≤ E * (4 * U) :=
  abs_sum_segmentIntegral_sub_le _ _ j s a ht hE hU hT

end LPP.Profile
