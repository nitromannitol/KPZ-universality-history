module

public import LPP.Density.Cone
public import LPP.Density.ConeMarked
public import LPP.Density.GraphDensity
public import LPP.Density.LocalLaw
public import LPP.Density.Reduction
import Mathlib.Tactic.Ring

/-! # The local comparison (5.3) and the two-site lower bound (5.1) -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Density
open Profile Stationary Shape HeightGraph

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v τ U a C D : ℝ}

namespace Cone

variable (d : Cone) (r : Realization μ v)

theorem realization_event :
    ∀ᵐ σ ∂(r.ν : Measure State), ∀ z : ℝ × ℝ,
      (triangularFamily d.graph.time d.base d.measurable_base
        (fun h => (d.valid h).earlier) (pinned d.T σ)).symm
          (replacePair d.graph.i d.graph.j z (finiteWeights d.graph.pos σ)) ∈ d.event ↔
        MarkedPair d.s d.x 0 d.k 0 z.1 z.2 σ := by
  filter_upwards [H_update r.law] with σ hs z
  apply Solves.event_iff _ hs
  intro u
  unfold triangularFamily
  rw [← triangularEquiv_apply d.graph.time (d.base (pinned d.T σ))
    (measurable_triangular_section d.base d.measurable_base (pinned d.T σ))
    (d.valid (pinned d.T σ)).earlier,MeasurableEquiv.apply_symm_apply]

/-- Comparison on the stationary field for arbitrary age and stations. -/
theorem comparison (hμ : ConditionB μ) (hp : Parameters μ τ U d.R a) :
    let B := 1*(d.R:ℝ)^(-9:ℝ)/8
    let A := comparisonConstant μ τ U
    boostedMass r.ν d.s d.x d.k B ≤ A * (piece μ r.ν 0 d.k d.s d.x).real univ +
      A * B^2 * Real.exp (-(1/2:ℝ)*d.R) := by
  have hA := comparisonConstant_pos μ τ U
  exact local_comparison_of_height r d.T d.graph.pos d.graph.inj (fun i => i.property.1)
    d.graph.time d.base d.measurable_base (fun h => (d.valid h).earlier) hμ
    d.graph.ne d.s d.x d.k d.measurableSet_event rfl rfl (d.realization_event r)
    (div_nonneg hp.scale.θ_mem.1.le (by norm_num)) hA.le
    (mul_nonneg (mul_nonneg hA.le (sq_nonneg _)) (Real.exp_pos _).le)
    fun h => (d.valid h).compare hμ hp d.measurableSet_event d.stable

end Cone

/-- Equation (5.3) with c₀ = 1 and c = 1/2. The threshold is uniform
in the stationary realization, the separation, the age and the site. -/
theorem local_comparison (hμ : ConditionB μ) :
    ∃ A : ℝ, 0 < A ∧ ∃ R₀ : ℕ, ∀ {v : ℝ} (r : Realization μ v),
      LocalComparison μ r.ν 1 (1/2) A R₀ := by
  obtain ⟨τ,U,_,R₀,h⟩ := exists_parameters hμ
  refine ⟨comparisonConstant μ τ U,comparisonConstant_pos μ τ U,R₀,?_⟩
  intro v r R hR k _ s x _
  obtain ⟨a,hp⟩ := h R hR
  dsimp only
  rw [show (1/8:ℝ)*(R:ℝ)^(-9:ℝ) = 1*(R:ℝ)^(-9:ℝ)/8 by ring]
  exact (Cone.mk s x k R).comparison r hμ hp

/-- Equation (5.1) on families with common maximal and slope bounds. -/
theorem two_site_lower (hμ : ConditionB μ) (hC : 0 < C) (hD : 0 ≤ D) :
    ∃ b : ℝ, 0 < b ∧ ∀ {v : ℝ} (r : Realization μ v), r.C ≤ C →
      |deriv (simplex μ) v| ≤ D → ∀ k : ℤ, 0 < k →
      b / Real.log (2+(k:ℝ))^18 ≤ (Dij μ r.ν 0 k (fun _ => 1)).toReal := by
  obtain ⟨A,hA,R₀,h⟩ := local_comparison hμ
  exact lower_of_comparison (R₀ := R₀) hμ hC hD ⟨zero_lt_one,le_rfl⟩
    (by norm_num : (0:ℝ) < 1/2) hA fun r _ _ => h r

end LPP.Density
