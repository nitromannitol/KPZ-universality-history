module

public import LPP.ReportCoupling.Charge

import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Mean comparison with the conditional terminal payoffs -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Classical ENNReal MeasureTheory ProbabilityTheory

namespace LPP.ReportCoupling
open ReportGrid Reports ReportRatio ReportLaw ReportAges Refinements
open BlockDensity (ArrayEnv)
open ReportMarks (Data)
open OrderedTests (many)


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ} {G : ℕ → Grid}
    {V V' : ℕ → Set Report} {m l i j : ℕ} {U δ ε c τ : ℝ}


namespace Band

variable (b : Band x G V m U ε δ)
include b

theorem mean_value (hm : 0 < m) :
    (∫ y, value x G V m U 0 y ∂x.P (G 0)) =
      ∫ y, payoff x G V m U y ∂x.P (G (m-1)) := by
  have h := b.setIntegral_value hm MeasurableSet.univ
  rw [preimage_univ,setIntegral_univ,setIntegral_univ] at h
  rw [h,Model.P,integral_map (x.measurable_obs _).aemeasurable
    (b.measurable_payoff hm).aestronglyMeasurable]

theorem mean_shortfall (hm : 0 < m) (hU : 0 ≤ U) :
    (∫ y, x.Y (G 0) y ∂x.P (G 0)) - (∫ y, value x G V m U 0 y ∂x.P (G 0)) ≤
      2*ε + U*δ := by
  have hg := b.ready (m-1) (by omega)
  have hi := x.integrable_Y hg
  have he (y : Report) : payoff x G V m U y =
      x.Y (G (m-1)) y - max (x.Y (G (m-1)) y - U) 0 -
      (rare x G V m).indicator (fun _ => U) y := by
    unfold payoff
    rcases le_total (x.Y (G (m-1)) y) U with h|h
    · rw [min_eq_left h,max_eq_right (sub_nonpos.mpr h),sub_zero]
    rw [min_eq_right h,max_eq_left (sub_nonneg.mpr h),sub_sub_cancel]
  have ht : Integrable (fun y => max (x.Y (G (m-1)) y - U) 0) (x.P (G (m-1))) :=
    (hi.sub (integrable_const _)).sup (integrable_const 0)
  rw [b.mean_value hm]
  simp_rw [he]
  erw [integral_sub (hi.sub ht) ((integrable_const _).indicator (b.measurable_rare hm)),
    integral_sub hi ht,integral_indicator (b.measurable_rare hm),setIntegral_const,smul_eq_mul]
  linarith only [x.mean_le (b.ready _ hm),(b.control.loss hg).2,b.control.tail hg,
    mul_le_mul_of_nonneg_right (b.prob_rare hm) hU]

end Band
end LPP.ReportCoupling
