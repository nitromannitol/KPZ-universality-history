module

public import LPP.Priced.Increments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Combining the far tail and the central range, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Priced
open LowerTail
open scoped Classical


open ProbabilityTheory

variable {ν : Measure ℝ} [IsProbabilityMeasure ν] {C N m : ℝ}

theorem combine_increments (hC : 0 ≤ C)
    (ht : ν.restrict (Iic m) ≤ ENNReal.ofReal C • (volume : Measure ℝ))
    (hc : ∀ a b : ℝ, m ≤ a → a < b → cdf ν b - cdf ν a ≤ N*(b-a)) :
    ν ≤ ENNReal.ofReal (max C N) • (volume : Measure ℝ) := by
  have hl (a b : ℝ) (hab : a < b) (hb : b ≤ m) :
      cdf ν b - cdf ν a ≤ C*(b-a) := by
    have h := ht (Ioc a b)
    have hsub : Ioc a b ⊆ Iic m := fun _ hx => hx.2.trans hb
    have he : ν (Ioc a b) = ENNReal.ofReal (cdf ν b - cdf ν a) := by
      rw [← StieltjesFunction.measure_Ioc,measure_cdf]
    rw [Measure.restrict_apply measurableSet_Ioc,inter_eq_self_of_subset_left hsub,
      he,smul_apply,smul_eq_mul,Real.volume_Ioc,← ENNReal.ofReal_mul hC] at h
    exact (ENNReal.ofReal_le_ofReal_iff (mul_nonneg hC (sub_nonneg.mpr hab.le))).mp h
  refine law_upper (le_max_of_le_left hC) ?_
  intro a b hab
  rcases le_or_gt b m with hb | hb
  · exact (hl a b hab hb).trans
      (mul_le_mul_of_nonneg_right (le_max_left ..) (sub_nonneg.mpr hab.le))
  rcases le_or_gt m a with ha | ha
  · exact (hc a b ha hab).trans
      (mul_le_mul_of_nonneg_right (le_max_right ..) (sub_nonneg.mpr hab.le))
  have h₁ := (hl a m ha le_rfl).trans
    (mul_le_mul_of_nonneg_right (le_max_left C N) (sub_nonneg.mpr ha.le))
  have h₂ := (hc m b le_rfl hb).trans
    (mul_le_mul_of_nonneg_right (le_max_right C N) (sub_nonneg.mpr hb.le))
  linarith only [h₁,h₂]

end LPP.Priced
