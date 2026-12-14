module

public import LPP.Connection.Joint

/-! # Conditional tests on two tubes -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Connection
open Layer Priced Shape Slab LowerTail Directional Contact BlockDensity LocalKernel RewardTubes RewardTrial

def Success (μ : Measure ℝ) [IsProbabilityMeasure μ] (s t : ℤ)
    (d q F ξ b : ℝ) (L R : Side) (U : Set Site) (G : Set ArrayEnv) (ω : ArrayEnv) : Prop :=
  ∀ y : ℝ, |y| ≤ F →
    (∀ z : ℝ, |z| ≤ F → b*ξ^2 ≤
      (iid μ).real (test U ω {η | η ∈ G ∧ L.Agree s t d q η ∧ R.Agree s t d q η ∧
         L.Flat s t d q F ξ y η ∧ R.Flat s t d q F ξ z η})) ∧
    (∀ (ℓ : ℝ), 0 < ℓ → ∀ Z : Set ArrayEnv, MeasurableSet Z →
      (∀ η : ArrayEnv, L.Restricted s t d q F ξ y η →
        ∃ (X : Prices) (E : Set ℝ), R.Lists X ∧ MeasurableSet E ∧ E ⊆ Icc (-2*F) (2*F) ∧
          ℓ ≤ volume.real E ∧
          ∀ ζ : ArrayEnv, (∀ a ∈ L.sites s t, ζ a = η a) →
            ζ ∈ G → L.Agree s t d q ζ → R.Agree s t d q ζ →
            L.Flat s t d q F ξ y ζ → R.PricedHit s t d q F ξ X E ζ → ζ ∈ Z) →
      b*ξ*(ℓ/F) ≤ (iid μ).real (test U ω Z))

theorem Side.measurableSet_agree (L : Side) (s t : ℤ) (d q : ℝ) :
    MeasurableSet {ω | L.Agree s t d q ω} := by
  simp only [Agree,ofPred_forall,ofPred_exists,ofPred_and]
  refine MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun j => MeasurableSet.iInter fun _ =>
    MeasurableSet.iUnion fun π => ?_
  exact (measurableSet_setOfPred.mpr measurable_const).inter
    (measurableSet_eq_fun (measurable_K d q π.le)
      ((π.measurable_arrival.sub measurable_const).sub measurable_const))

theorem Side.measurableSet_flat (L : Side) (s t : ℤ) (d q F ξ y : ℝ) :
    MeasurableSet {ω | L.Flat s t d q F ξ y ω} := by
  simp only [Flat,ofPred_forall]
  refine MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun j => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun h => ?_
  exact measurableSet_le (continuous_abs.measurable.comp
    ((measurable_K d q h).sub measurable_const)) measurable_const

end LPP.Connection
