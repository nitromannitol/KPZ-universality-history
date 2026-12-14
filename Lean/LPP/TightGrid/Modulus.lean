module

public import LPP.TightGrid.GridModulus
public import LPP.TightConnections.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Equicontinuity in probability of the four-parameter grid fields, p. 146 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b R θ ψ c B Y U δ η r : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a z a' z' k : Site} {t : ℤ}

theorem modulus (hμ : ConditionB μ)
    (hr : Curvature.LocalRatio (intercept (simplex μ))) (hα : 0 < α) (hβ : 0 < β)
    (d : ℝ) (hR : 2 ≤ R) {ε δ : ℝ} (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ η : ℝ, 0 < η ∧ ∀ᶠ N : ℕ in atTop,
      (iid μ).real {ω | ¬ Equicont N (velocity μ d) α β d (intercept (simplex μ) d)
        R η δ ω} ≤ ε := by
  obtain ⟨Y,hY,hc⟩ := connect hμ hr hα hβ d (show 2 ≤ 2*R by linarith)
    (show 0 < ε/2 by positivity)
  apply modulus_of_connect hμ hr hα hβ d hR hε hδ
  refine ⟨Y,hY,?_⟩
  filter_upwards [eventually_gt_atTop (0:ℕ)] with N hN
  exact hc N hN

end LPP.TightGrid
