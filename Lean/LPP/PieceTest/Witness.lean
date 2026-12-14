module

public import LPP.PieceTest.Stationary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # One array with stationary extensions in both orientations -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c R θ d η y δ : ℝ}
    {l U : ℤ} {hU : 0 < U} {ν : ProbabilityMeasure State}

/-- No independence of the two extensions is required. The tests and
their eventual exceptional events use the original array. -/
def Witness (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {U : ℤ} (hU : 0 < U)
    (l : ℤ) (c R θ d η y : ℝ) (ω : ArrayEnv) : Prop :=
  (∃ σ, environment σ = ω ∧ Input μ p hU l c R θ d η y σ) ∧
  (∃ σ', weights σ' = ω ∧ Input μ p hU (-(l+U)) (-c) R θ d η y σ')

theorem witness_bound (hν : RecoveringLaw (iidLaw μ) ν)
    (h : ∀ l c, (ν : Measure State).real {σ | ¬Input μ p hU l c R θ d η y σ} ≤ δ)
    (l : ℤ) (c : ℝ) :
    (iid μ).real {ω | ¬Witness μ p hU l c R θ d η y ω} ≤ 2*δ := by
  let E := {ω | ¬∃ σ, environment σ = ω ∧ Input μ p hU l c R θ d η y σ}
  let F := {ω | ¬∃ σ, weights σ = ω ∧ Input μ p hU (-(l+U)) (-c) R θ d η y σ}
  have he : (iid μ).real E ≤ δ :=
    (fiber_bound (environment_law hν) (Input μ p hU l c R θ d η y)).trans (h l c)
  have hh : MeasurePreserving weights (ν : Measure State) (iid μ) := hν.weights_preserving rfl
  have hf : (iid μ).real F ≤ δ :=
    (fiber_bound hh (Input μ p hU (-(l+U)) (-c) R θ d η y)).trans (h _ _)
  rw [two_mul]
  refine (measureReal_mono ?_ (measure_ne_top _ (E ∪ F))).trans
    ((measureReal_union_le _ _).trans (add_le_add he hf))
  intro ω hw
  by_cases ha : ω ∈ E
  · exact Or.inl ha
  exact Or.inr fun ht => hw ⟨not_not.mp ha,ht⟩

end LPP.PieceTest
