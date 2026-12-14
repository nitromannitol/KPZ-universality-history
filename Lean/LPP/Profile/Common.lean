module

public import LPP.Profile.Realization
import Mathlib.Tactic.Linarith

/-!
# Three stationary fields on a common array, p. 56

The state at a new slope is a measurable function of the weights of
the reference state. Its law follows by recentering at zero, without
choosing a conditional distribution or a contact point.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary Directional Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {C e : ℝ}
  {ν : ProbabilityMeasure State}

/-- All slopes in the interval use a common maximal-inequality constant. -/
structure SlopeField (μ : Measure ℝ) [IsProbabilityMeasure μ] (C e : ℝ) where
  ν : ProbabilityMeasure State
  B : BusemannField
  law : RecoveringLaw (iidLaw μ) ν
  represents : Represents μ (label μ e) ν B
  maximal : MaxBound μ (label μ e) ν C
  mean : ∀ x y : Site, (∫ s, increment s x y ∂(ν : Measure State)) =
      label μ e * (y-x).1 + price μ (label μ e) * (y-x).2

theorem slopeFields (hμ : ConditionB μ) {d₀ d₁ : ℝ} (hd : d₀ ≤ d₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ e ∈ Icc d₀ d₁, Nonempty (SlopeField μ C e) := by
  have hm := (strictMono_label hμ).monotone
  obtain ⟨K,hK,h⟩ := directional_field hμ (mean_lt_label hμ _) (hm hd)
  refine ⟨K,hK,?_⟩
  intro d he
  obtain ⟨ν,B,hν,_,_,hmean,_,_,hr,hmax⟩ := h _ ⟨hm he.1,hm he.2⟩
  exact ⟨⟨ν,B,hν,hr,hmax,hmean⟩⟩

namespace SlopeField

variable (f : SlopeField μ C e)

def state (ω : Environment) : State := fun x => (f.B ω x 0, ω x)

def pull (σ : State) : State := f.state (weights σ)

@[simp] theorem weights_pull (σ : State) : weights (f.pull σ) = weights σ := rfl

@[fun_prop] theorem measurable_state : Measurable f.state := by
  exact Measurable.of_eval fun x =>
    ((measurable_pi_apply 0).comp ((measurable_pi_apply x).comp f.represents.1)).prodMk
      (measurable_pi_apply x)

theorem state_preserving : MeasurePreserving f.state (iid μ) (f.ν : Measure State) := by
  have hw := f.law.weights_preserving (μ := μ) rfl
  refine ⟨f.measurable_state, ?_⟩
  rw [← hw.map_eq, Measure.map_map f.measurable_state hw.measurable]
  refine Eq.trans (Measure.map_congr ?_) (f.law.preserving 0).map_eq
  filter_upwards [f.represents.2.1] with σ hσ
  funext x
  simp only [Function.comp_apply, state, shift, add_zero, hσ]

theorem pull_preserving (hν : RecoveringLaw (iidLaw μ) ν) :
    MeasurePreserving f.pull (ν : Measure State) (f.ν : Measure State) :=
  f.state_preserving.comp (hν.weights_preserving rfl)

theorem integral_pull_J (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν) (i : ℤ) :
    (∫ σ, J i (f.pull σ) ∂(ν : Measure State)) = e := by
  have hw := f.pull_preserving hν
  rw [← integral_map hw.measurable.aemeasurable (measurable_J i).aestronglyMeasurable,
    hw.map_eq]
  exact (integral_J f.mean i).trans (slope_label hμ e)

end SlopeField
end LPP.Profile
