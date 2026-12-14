module

public import LPP.Record.RaiseComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Mean gain from a prescribed increase in the lower rows, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T : ℤ}
  {E A : Set Environment} {P : Environment → Prop} {X : Environment → ℝ}

/-- A deterministic gain on A gives a covariance lower bound. The
increase can be made anywhere below the terminal row T. No coupling
of conditional quantiles is required. -/
theorem gain_covariance (hE : MeasurableSet E) (hu : IsUpperSet E)
    (he : ∀ ω η, (∀ v : Site, v.2 < T → ω v = η v) → ω ∈ E → η ∈ E)
    (hA : MeasurableSet A) (hP : ∀ᵐ ω ∂iid μ, P ω)
    (hm : Measurable X) (hi : Integrable X (iid μ)) (a : ℝ)
    (h : ∀ ω η, P ω → P η → Raise T ω η → η ∈ E →
      X ω ≤ X η ∧ (ω ∈ A → X ω + a ≤ X η)) :
    (iid μ).real E * a * (iid μ).real A ≤
      ∫ ω, X ω * (E.indicator (fun _ => (1:ℝ)) ω - (iid μ).real E) ∂iid μ := by
  let Y := fun ω => X ω + A.indicator (fun _ => a) ω
  have hy : Integrable Y (iid μ) := hi.add ((integrable_const a).indicator hA)
  have hy' : Measurable Y := hm.add (measurable_const.indicator hA)
  have ho := mean_order hE hi hy (by
    intro t
    refine raise_comparison hE hu he (measurableSet_lt measurable_const hy') hP ?_
    intro ω η hω hη hr ht hη'
    obtain ⟨h₁,h₂⟩ := h ω η hω hη hr hη'
    refine lt_of_lt_of_le (show t < Y ω from ht) ?_
    by_cases hw : ω ∈ A
    · simpa only [Y,indicator_of_mem hw] using h₂ hw
    · simpa only [Y,indicator_of_notMem hw,add_zero] using h₁)
  unfold Y at ho
  rw [integral_add hi ((integrable_const a).indicator hA),
    integral_indicator_const a hA,smul_eq_mul] at ho
  have heq (ω : Environment) :
      X ω * (E.indicator (fun _ => (1:ℝ)) ω - (iid μ).real E) =
        E.indicator X ω - X ω * (iid μ).real E := by
    by_cases hω : ω ∈ E <;> simp [hω]; ring
  simp_rw [heq]
  rw [integral_sub (hi.indicator hE) (hi.mul_const _),integral_indicator hE,integral_mul_const]
  linarith only [ho]

end LPP.Record
