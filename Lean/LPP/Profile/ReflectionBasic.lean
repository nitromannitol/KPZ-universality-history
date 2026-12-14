module

public import LPP.Profile.Realization
import Mathlib.Tactic.Linarith

/-!
# Reflection of the joint stationary law, p. 62

A state is recovered in distribution from the array and the Busemann
field, with the height pinned at the origin. Uniqueness of directional
limits therefore identifies the reflected law, even for two realizations
chosen independently.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Profile
open Stationary Directional Shape Landscape

/-- The state with heights measured from the origin. -/
def stateFromField (B : BusemannField) (ω : Environment) : State :=
  fun x => (B ω x 0, ω x)

/-- Reflect both height and weight coordinates across the diagonal. -/
def transposeState (σ : State) : State := fun x => σ x.swap

@[fun_prop] theorem measurable_transposeState : Measurable transposeState := by
  unfold transposeState
  fun_prop

@[fun_prop] theorem measurable_stateFromField {B : BusemannField} (hB : Measurable B) :
    Measurable (stateFromField B) := by
  exact Measurable.of_eval fun x => ((measurable_pi_apply 0).comp
    ((measurable_pi_apply x).comp hB)).prodMk (measurable_pi_apply x)

namespace Realization

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ} (r : Realization μ v)

theorem field_preserving :
    MeasurePreserving (stateFromField r.B) (iid μ) (r.ν : Measure State) := by
  have hm := measurable_stateFromField r.represents.1
  have hw : MeasurePreserving weights (r.ν : Measure State) (iid μ) :=
    r.law.weights_preserving rfl
  have he : stateFromField r.B ∘ weights =ᵐ[(r.ν : Measure State)] shift 0 := by
    filter_upwards [r.represents.2.1] with σ hσ
    funext x
    simp only [Function.comp_apply,stateFromField,shift,hσ,add_zero]
  refine ⟨hm,?_⟩
  rw [← hw.map_eq,Measure.map_map hm hw.measurable,Measure.map_congr he,
    (r.law.preserving 0).map_eq]

theorem field_reflection (s : Realization μ (1-v)) :
    r.B =ᵐ[iid μ] fun ω x y => s.B (transposeWeights ω) x.swap y.swap := by
  apply r.busemann.unique _ r.interior
  filter_upwards [(iid_transpose μ).quasiMeasurePreserving.ae s.busemann] with ω hω
  intro x y z hz
  simpa only [passageTo_transpose,Prod.swap_swap] using
    hω x.swap y.swap _ (swap_direction hz)

theorem transpose_preserving (s : Realization μ (1-v)) :
    MeasurePreserving transposeState (r.ν : Measure State) (s.ν : Measure State) := by
  have he : transposeState ∘ stateFromField r.B =ᵐ[iid μ]
      stateFromField s.B ∘ transposeWeights := by
    filter_upwards [r.field_reflection s] with ω hω
    funext x
    simp only [Function.comp_apply,transposeState,stateFromField,hω,Prod.swap_swap]
    rfl
  refine ⟨measurable_transposeState, ?_⟩
  rw [← r.field_preserving.map_eq, Measure.map_map measurable_transposeState
    r.field_preserving.measurable, Measure.map_congr he,
    (s.field_preserving.comp (iid_transpose μ)).map_eq]

include r

theorem reflected_interior : 1-v ∈ Ioo (0:ℝ) 1 :=
  ⟨sub_pos.mpr r.interior.2, sub_lt_self _ r.interior.1⟩

theorem slope_price (hμ : ConditionB μ) :
    Shape.slope μ (price μ r.p) = - Shape.slope μ r.p := by
  unfold Shape.slope
  rw [price_price hμ r.label_gt, neg_sub]

theorem deriv_reflect (hμ : ConditionB μ) :
    deriv (simplex μ) (1-v) = - deriv (simplex μ) v := by
  have hc := deriv_contact hμ r.interior ((simplex_regular hμ).1 v r.interior)
  have hs : 1-v ∈ simplexContacts μ (Shape.slope μ (price μ r.p)) := by
    rw [r.slope_price hμ, r.slope_eq]
    exact reflect_simplex_contact hμ hc
  rw [deriv_simplex_contact hμ (mean_lt_price hμ r.label_gt) hs
    ((simplex_regular hμ).1 _ r.reflected_interior), r.slope_price hμ,r.slope_eq]

theorem label_reflection (hμ : ConditionB μ) (s : Realization μ (1-v)) :
    s.p = price μ r.p := by
  have hs : Shape.slope μ s.p = Shape.slope μ (price μ r.p) := by
    rw [s.slope_eq,r.deriv_reflect hμ,r.slope_price hμ,r.slope_eq]
  exact (label_slope hμ s.label_gt).symm.trans
    ((congrArg (label μ) hs).trans (label_slope hμ (mean_lt_price hμ r.label_gt)))

end Realization
end LPP.Profile
