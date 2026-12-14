module

public import LPP.ReportCoupling.Count
public import LPP.ReportCoupling.Charge

import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Conditional bounds at a report before choosing the jump -/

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

/-- The one-sided properties used at a jump. The last two bounds hold
almost surely under its prescribed marginal, including on success. -/
structure Move (x : Model μ) (G : ℕ → Grid) (V : ℕ → Set Report) (m : ℕ) (U : ℝ)
    (i j : ℕ) (y : Report) (D : Measure Report) : Prop where
  intY : Integrable (x.Y (G j)) D
  intV : Integrable (value x G V m U j) D
  tower : (∫ z, value x G V m U j z ∂D) = value x G V m U i y
  super : (∫ z, x.Y (G j) z ∂D) ≤ x.Y (G i) y
  cap : ∀ᵐ z ∂D, value x G V m U j z ≤ x.Y (G j) z
  count : ∀ᵐ z ∂D, past x G V i y + miss V i y ≤ past x G V j z

theorem Band.move (b : Band x G V m U ε δ) (hU : 0 ≤ U)
    (hij : i < j) (hj : j < m) :
    ∀ᵐ y ∂x.P (G i), Move x G V m U i j y (step x (G i) (G j) y) := by
  have hp := b.ready i (hij.trans hj)
  have hg := b.ready j hj
  have hn := b.nested i j hij hj
  have hv := b.value_le hj hU
  rw [← step_comp x hp hg.1 hn] at hv
  filter_upwards [step_integrable x hp hg.1 hn (x.integrable_Y hg),
    step_integrable x hp hg.1 hn (b.integrable_value hj),b.tower hij hj,
    step_super x hp hg hn,Measure.ae_ae_of_ae_comp hv,b.past_step hij hj] with y h₁ h₂ h₃ h₄ h₅ h₆
  exact ⟨h₁,h₂,h₃,h₄,h₅,h₆⟩

/-- Two marginal payoffs are paid from twice the smaller density ratio
and an allowance that charges earlier failed trials. -/
def Paid (x x' : Model μ) (G : ℕ → Grid) (V V' : ℕ → Set Report)
    (m l : ℕ) (τ U : ℝ) (i : ℕ) (h : History) : Prop :=
  value x G V m U i h.1 + value x' G V' m U i h.2 ≤
    2*min (x.Y (G i) h.1) (x'.Y (G i) h.2) + allowance x x' G V V' m l τ U i h

def increase (V V' : ℕ → Set Report) (m l i j : ℕ) (h : History) : ℝ :=
  (min j (m-l) : ℕ) - (min i (m-l) : ℕ) - miss V i h.1 - miss V' i h.2

theorem allowance_le {h z : History} (hl : 0 ≤ U) (ht : 0 < τ)
    (h₁ : past x G V i h.1 + miss V i h.1 ≤ past x G V j z.1)
    (h₂ : past x' G V' i h.2 + miss V' i h.2 ≤ past x' G V' j z.2) :
    allowance x x' G V V' m l τ U j z ≤
      Real.exp (τ*increase V V' m l i j h) * allowance x x' G V V' m l τ U i h := by
  unfold allowance increase
  rw [mul_left_comm,← Real.exp_add]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [Real.exp_le_exp,← mul_add]
  apply mul_le_mul_of_nonneg_left _ ht.le
  linarith only [h₁,h₂]

end LPP.ReportCoupling
