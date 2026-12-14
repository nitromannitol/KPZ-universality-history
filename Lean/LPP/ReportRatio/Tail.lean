module

public import LPP.ReportRatio.Super
import Mathlib.Tactic.Linarith

/-! # Mean loss and the upper tail after stopping, p. 132 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

namespace Model

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (x : Model μ) {g p : Grid}
    {A B : Set Report} {y : Report} {M ε : ℝ}

def Control (g : Grid) (M ε : ℝ) : Prop :=
  ∀ A : Set Report, MeasurableSet A → (x.Q g).real A ≤ M * (x.P g).real A + ε

variable {x}

theorem Control.coarse (h : x.Control g M ε) (hg : g.Valid) (hp : p.Valid) (hn : g.Nested p) :
    x.Control p M ε := by
  intro A hA
  rw [← x.map_Q hg hp hn,← x.map_P hg hp hn,Measure.real_def,Measure.real_def,
    Measure.map_apply (measurable_forget ..) hA,Measure.map_apply (measurable_forget ..) hA]
  exact h _ (hA.preimage (measurable_forget ..))

theorem Control.loss (h : x.Control g M ε) (hg : x.Ready g) :
    (truncated μ x.r.ν x.root x.n x.k x.K).real univ -
      (∫ y, x.Y g y ∂x.P g) ∈ Icc (0:ℝ) ε := by
  rw [← x.Q_mass g,x.expected_loss hg]
  have hs := h _ (x.measurable_singular g)
  rw [Measure.real_def (x.P g),x.P_singular hg,ENNReal.toReal_zero,mul_zero,zero_add] at hs
  exact ⟨measureReal_nonneg,hs⟩

theorem Control.tail (h : x.Control g M ε) (hg : x.Ready g) :
    ∫ y, max (x.Y g y-M) 0 ∂x.P g ≤ ε := by
  let B := {y | M < x.Y g y}
  have hB : MeasurableSet B := measurableSet_lt measurable_const (x.measurable_Y g)
  have he : (fun y => max (x.Y g y-M) 0) = B.indicator (fun y => x.Y g y-M) := by
    funext y
    by_cases hy : y ∈ B
    · rw [indicator_of_mem hy,max_eq_left (sub_nonneg.mpr (le_of_lt hy))]
    rw [indicator_of_notMem hy,max_eq_right (sub_nonpos.mpr (le_of_not_gt hy))]
  rw [he,integral_indicator hB,integral_sub (x.integrable_Y hg).integrableOn (integrable_const M),
    setIntegral_const,smul_eq_mul]
  linarith only [h B hB,x.integral_le hg hB]

theorem Control.loss_obs (h : x.Control g M ε) (hg : x.Ready g) :
    (truncated μ x.r.ν x.root x.n x.k x.K).real univ -
      (∫ s, x.Y g (x.obs g s) ∂(x.r.ν : Measure State)) ∈ Icc (0:ℝ) ε := by
  have he := h.loss hg
  rwa [P,integral_map (x.measurable_obs g).aemeasurable
    (x.measurable_Y g).aestronglyMeasurable] at he

theorem Control.tail_obs (h : x.Control g M ε) (hg : x.Ready g) :
    ∫ s, max (x.Y g (x.obs g s)-M) 0 ∂(x.r.ν : Measure State) ≤ ε := by
  have he := h.tail hg
  have hm : Measurable (fun y => max (x.Y g y-M) 0) :=
    ((x.measurable_Y g).sub_const _).max measurable_const
  rwa [P,integral_map (x.measurable_obs g).aemeasurable hm.aestronglyMeasurable] at he

end Model
end LPP.ReportRatio
