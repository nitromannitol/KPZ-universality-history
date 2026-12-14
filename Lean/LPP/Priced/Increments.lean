module

public import LPP.LowerTail.Secant
public import Mathlib.Probability.CDF
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # From bounds on increments to inequalities of measures, Lemma 7.2 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Priced
open LowerTail
open scoped Classical


open ProbabilityTheory

/-- A nonnegative difference of increments is itself a Stieltjes measure. -/
theorem measure_le_of_increments {f g : StieltjesFunction ℝ}
    (h : ∀ a b : ℝ, a < b → f b - f a ≤ g b - g a) : f.measure ≤ g.measure := by
  let k : StieltjesFunction ℝ := {
    toFun := fun x => g x - f x
    mono' := by
      intro a b hab
      rcases hab.eq_or_lt with rfl | hh
      · exact le_rfl
      · dsimp
        linarith only [h a b hh]
    right_continuous' := fun x => (g.right_continuous x).sub (f.right_continuous x) }
  have he : g = f + k := by
    ext x
    change g x = f x + (g x - f x)
    ring
  rw [he,StieltjesFunction.measure_add]
  exact le_add_of_nonneg_right (bot_le : (0 : Measure ℝ) ≤ k.measure)

variable {ν : Measure ℝ} [IsProbabilityMeasure ν] {C l r : ℝ}

theorem law_upper (hC : 0 ≤ C)
    (h : ∀ a b : ℝ, a < b → cdf ν b - cdf ν a ≤ C*(b-a)) :
    ν ≤ ENNReal.ofReal C • (volume : Measure ℝ) := by
  let f : StieltjesFunction ℝ := {
    toFun := fun x => C*x
    mono' := fun _ _ h => mul_le_mul_of_nonneg_left h hC
    right_continuous' := fun _ => continuousWithinAt_const.mul continuousWithinAt_id }
  have he : f.measure = ENNReal.ofReal C • (volume : Measure ℝ) := by
    refine Measure.ext_of_Ioc _ _ ?_
    intro a b _
    rw [StieltjesFunction.measure_Ioc,smul_apply,smul_eq_mul,Real.volume_Ioc,
      ← ENNReal.ofReal_mul hC,mul_sub]
  rw [← he,← measure_cdf ν]
  apply measure_le_of_increments
  intro a b hab
  simpa only [mul_sub] using h a b hab

/-- Only increments inside the comparison interval are needed. -/
theorem law_lower (hC : 0 ≤ C) (hl : l ≤ r)
    (h : ∀ a b : ℝ, l ≤ a → a < b → b ≤ r → C*(b-a) ≤ cdf ν b - cdf ν a) :
    ENNReal.ofReal C • (volume : Measure ℝ).restrict (Icc l r) ≤ ν := by
  let f : StieltjesFunction ℝ := {
    toFun := fun x => C*min (max x l) r
    mono' := fun _ _ h => mul_le_mul_of_nonneg_left (min_le_min (max_le_max h le_rfl) le_rfl) hC
    right_continuous' := fun _ => (continuous_const.mul
      ((continuous_id.max continuous_const).min continuous_const)).continuousWithinAt }
  have he : f.measure = ENNReal.ofReal C • (volume : Measure ℝ).restrict (Icc l r) := by
    rw [← restrict_Ioc_eq_restrict_Icc]
    refine Measure.ext_of_Ioc _ _ ?_
    intro a b hab
    rw [StieltjesFunction.measure_Ioc,smul_apply,smul_eq_mul,
      Measure.restrict_apply measurableSet_Ioc,Ioc_inter_Ioc,Real.volume_Ioc,
      ← ENNReal.ofReal_mul hC]
    change ENNReal.ofReal (C*min (max b l) r - C*min (max a l) r) = _
    rw [← mul_sub]
    rcases le_or_gt b l with hb | hb
    · rw [max_eq_right hb,max_eq_right (hab.le.trans hb),sub_self,mul_zero,
        ENNReal.ofReal_zero, ENNReal.ofReal_eq_zero.mpr
          (mul_nonpos_of_nonneg_of_nonpos hC (sub_nonpos.mpr ((min_le_left b r).trans hb)))]
    rw [max_eq_left hb.le]
    rcases le_or_gt (max a l) r with ha | ha
    · rw [min_eq_left ha]
    have hr : r ≤ b := ha.le.trans (max_le hab.le hb.le)
    rw [min_eq_right hr,min_eq_right ha.le,sub_self,mul_zero,ENNReal.ofReal_zero,
      ENNReal.ofReal_eq_zero.mpr (mul_nonpos_of_nonneg_of_nonpos hC (sub_nonpos.mpr ha.le))]
  rw [← he,← measure_cdf ν]
  apply measure_le_of_increments
  intro a b hab
  change C*min (max b l) r - C*min (max a l) r ≤ _
  rcases le_or_gt (min (max b l) r) (min (max a l) r) with hz | hz
  · exact (sub_nonpos.mpr (mul_le_mul_of_nonneg_left hz hC)).trans
      (sub_nonneg.mpr (monotone_cdf ν hab.le))
  have h₁ := le_min (le_max_right a l) hl
  have h₂ := min_le_right (max b l) r
  have h₃ : a ≤ min (max a l) r := le_min (le_max_left ..) (by
    exact ((min_lt_iff.mp (hz.trans_le h₂)).resolve_right (lt_irrefl _)).le.trans'
      (le_max_left ..))
  have h₄ : min (max b l) r ≤ b := (min_le_left ..).trans
    (max_le le_rfl (lt_of_le_of_lt h₁ hz |>.trans_le (min_le_left ..) |>
      lt_max_iff.mp |>.resolve_right (lt_irrefl _) |>.le))
  rw [← mul_sub]
  exact (h _ _ h₁ hz h₂).trans
    (sub_le_sub (monotone_cdf ν h₄) (monotone_cdf ν h₃))

end LPP.Priced
