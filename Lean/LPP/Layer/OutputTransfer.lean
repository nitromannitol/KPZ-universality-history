module

public import LPP.Layer.OutputMesh
public import LPP.Layer.OutputPower
public import LPP.Layer.SpatialControl

/-! # Transferring the output estimate to the original array, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape Stationary Directional Slab LowerTail Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {d q v c₀ W R σ M θ α : ℝ} {s₀ T : ℤ}

/-- The comparison uses the half-turned weights of the stationary field.
Only the event on the original array needs to be measurable. -/
theorem output_transfer (hν : RecoveringLaw (iidLaw μ) ν) (E : Set State)
    (h : ∀ s, (∀ z, Update z s) → s ∉ E →
      OutputControl (halfTurn 0 (weights s)) d q v c₀ W R s₀ T σ M θ) :
    (iid μ).real {ω | ¬ OutputControl ω d q v c₀ W R s₀ T σ M θ} ≤
      (ν : Measure State).real E := by
  have hp := (iid_halfTurn μ 0).comp (hν.weights_preserving rfl)
  have hm : MeasurableSet {ω | ¬ OutputControl ω d q v c₀ W R s₀ T σ M θ} :=
    (measurableSet_outputControl ..).compl
  rw [← hp.measureReal_preimage hm.nullMeasurableSet]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.localRule] with s hs
  intro hbad
  by_contra he
  exact hbad (h s hs he)

/-- On the good event the exponent can be reduced to the record exponent.
The slope adjustment is dealt with separately. -/
theorem window_comparison {s : State} {p' A : ℝ} (hT : 0 < T)
    (hR : 1 ≤ R) (hθ : 0 < θ) (hα : 0 < α) (hM : 0 ≤ M)
    (h : ¬ ∃ a, inWindow v c₀ W R s₀ T a ∧ ∃ z, inWindow v c₀ W R s₀ T z ∧
      M*(delta v c₀ W T a z)^θ < |Z μ p' A z s - Z μ p' A a s|) :
    ∀ a, inWindow v c₀ W R s₀ T a → ∀ z, inWindow v c₀ W R s₀ T z →
      |Z μ p' A z s - Z μ p' A a s| ≤ M*(3*R)^θ * (delta v c₀ W T a z)^(min θ α) := by
  intro a ha z hz
  rw [mul_assoc]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left
    (window_delta_power hT hR hθ hα ha hz) hM)
  exact le_of_not_gt fun hh => h ⟨a,ha,z,hz,hh⟩

end LPP.Layer
