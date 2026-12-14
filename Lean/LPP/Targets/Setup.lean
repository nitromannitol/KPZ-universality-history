module

public import LPP.Connection.Success
public import LPP.Routes.Control
public import LPP.Reward.Measurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The exterior conditions for Proposition 8.2 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

open Routes RewardTubes RewardTrial ConnectionScale

def rewards (p : Plan) (d q A β R F₀ Y : ℝ) (j : ℕ) : Set ArrayEnv :=
  Reward.success (p.start j) (p.stop j) d q A p.v p.c p.W
    (p.rewardOrigin (-1) j) (p.rewardOrigin 1 j) p.α β ((p.N:ℝ)^(-3:ℝ))
    R F₀ Y (1/((p.N:ℝ)+1))

/-- The first argument to Success is the right tube. The prescription on the
left may depend on the observed right-hand array on the final connection. -/
def Passed (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan) (U : Set Site)
    (d q A B β R F₀ Y C c L m b : ℝ) (F u : ℕ → ℝ) (ω : ArrayEnv) : Prop :=
  (∀ j ≤ p.N, m ≤ (iid μ).real (test U ω (rewards p d q A β R F₀ Y j))) ∧
  (∀ j < p.N, ∃ G : Set ArrayEnv, Reads (layers (p.stop j) (p.start (j+1))) G ∧
    (∀ η ∈ G, Control η (p.stop j) (p.start (j+1)) p.v p.c p.W d q A (F j) (u j)
      p.N C c B L p.g) ∧
    Success μ (p.stop j) (p.start (j+1)) d q (F j) ((p.N:ℝ)^(-3:ℝ)) b
      (p.side 1 j) (p.side (-1) j) U G ω)

end LPP.Targets
