module

public import LPP.ReportCoupling.Band

import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Paying the exceptional marginal histories at the terminal level -/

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


/-- A bounded terminal payoff. On an exceptional history one pays the full cap,
so one exceptional side pays for the other as well. -/
def payoff (x : Model μ) (G : ℕ → Grid) (V : ℕ → Set Report) (m : ℕ) (U : ℝ)
    (y : Report) : ℝ :=
  min (x.Y (G (m-1)) y) U - (rare x G V m).indicator (fun _ => U) y

def value (x : Model μ) (G : ℕ → Grid) (V : ℕ → Set Report) (m : ℕ) (U : ℝ) (i : ℕ) :
    Report → ℝ :=
  if i = m-1 then payoff x G V m U
  else expect x (G i) (G (m-1)) (payoff x G V m U)

namespace Band

variable (b : Band x G V m U ε δ)
include b

theorem measurable_payoff (hm : 0 < m) : Measurable (payoff x G V m U) :=
  ((x.measurable_Y _).min measurable_const).sub
    (measurable_const.indicator (b.measurable_rare hm))

theorem integrable_payoff (hm : 0 < m) :
    Integrable (payoff x G V m U) (x.P (G (m-1))) :=
  ((x.integrable_Y (b.ready _ (by omega : m-1 < m))).inf (integrable_const U)).sub
    ((integrable_const _).indicator (b.measurable_rare hm))

theorem measurable_value (hi : i < m) : Measurable (value x G V m U i) := by
  unfold value
  split
  · exact b.measurable_payoff (by omega)
  exact measurable_expect x _ _ (b.measurable_payoff (by omega))

theorem integrable_value (hi : i < m) : Integrable (value x G V m U i) (x.P (G i)) := by
  unfold value
  split
  · rename_i he
    rw [he]
    exact b.integrable_payoff (by omega)
  exact integrable_expect x (b.ready _ hi) (b.ready _ (by omega : m-1 < m)).1
    (b.nested _ _ (by omega) (by omega)) (b.measurable_payoff (by omega))
      (b.integrable_payoff (by omega))

theorem setIntegral_value (hi : i < m) {S : Set Report} (hs : MeasurableSet S) :
    ∫ y in S, value x G V m U i y ∂x.P (G i) =
      ∫ s in x.obs (G i) ⁻¹' S, payoff x G V m U (x.obs (G (m-1)) s) ∂(x.r.ν : Measure Stationary.State) := by
  have hm : 0 < m := by omega
  have ht := (b.measurable_payoff hm).aestronglyMeasurable (μ:=x.P (G (m-1)))
  by_cases he : i = m-1
  · subst i
    rw [value,ite_eq_left rfl,Model.P,setIntegral_map hs ht (x.measurable_obs _).aemeasurable]
  have hn := b.nested i (m-1) (by omega) (by omega)
  have hg := b.ready (m-1) (by omega)
  rw [value,ite_eq_right he,setIntegral_expect x (b.ready i hi) hg.1 hn
    (b.measurable_payoff hm) (b.integrable_payoff hm) hs,Model.P,
    setIntegral_map (hs.preimage (measurable_forget ..)) ht (x.measurable_obs _).aemeasurable,
    ← preimage_comp,x.forget_obs hg.1 (b.ready i hi).1 hn]

theorem tower (hij : i < j) (hj : j < m) :
    expect x (G i) (G j) (value x G V m U j) =ᵐ[x.P (G i)] value x G V m U i := by
  have hp := b.ready i (hij.trans hj)
  have hg := b.ready j hj
  have hn := b.nested i j hij hj
  apply ae_eq_of_forall_setIntegral_eq_of_sigmaFinite
    (fun _ _ _ => (integrable_expect x hp hg.1 hn (b.measurable_value hj)
      (b.integrable_value hj)).integrableOn)
    (fun _ _ _ => (b.integrable_value (hij.trans hj)).integrableOn)
  intro S hs _
  rw [setIntegral_expect x hp hg.1 hn (b.measurable_value hj) (b.integrable_value hj) hs,
    b.setIntegral_value hj (hs.preimage (measurable_forget ..)),
    b.setIntegral_value (hij.trans hj) hs,← preimage_comp,x.forget_obs hg.1 hp.1 hn]

theorem value_le (hi : i < m) (hU : 0 ≤ U) :
    value x G V m U i ≤ᵐ[x.P (G i)] x.Y (G i) := by
  have hm : 0 < m := by omega
  have hg := b.ready (m-1) (by omega)
  have he (z : Report) : payoff x G V m U z ≤ x.Y (G (m-1)) z :=
    (sub_le_self _ (indicator_nonneg (fun _ _ => hU) z)).trans (min_le_left _ _)
  by_cases h : i = m-1
  · subst i
    rw [value,ite_eq_left rfl]
    exact ae_of_all _ he
  have hn := b.nested i (m-1) (by omega) (by omega)
  have hp := b.ready i hi
  rw [value,ite_eq_right h]
  filter_upwards [step_super x hp hg hn,step_integrable x hp hg.1 hn (b.integrable_payoff hm),
    step_integrable x hp hg.1 hn (x.integrable_Y hg)] with y h₁ h₂ h₃
  exact (integral_mono h₂ h₃ he).trans h₁

end Band
end LPP.ReportCoupling
