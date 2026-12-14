module

public import LPP.Targets.Events
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Resampling one connection preserves all earlier prescriptions -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

open RewardTubes ConnectionScale RewardTrial Routes
namespace Frame

variable {r : Frame} {zmin y₀ m b : ℝ} {P Q : ℤ → ℝ} {ω η ζ : ArrayEnv}
    {n j : ℕ} {U : Set Site} {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem Valid.splice_V0 (h : r.Valid zmin) (σ : ℝ) (P Q : ℤ → ℝ)
    (ω η : ArrayEnv) (n : ℕ) :
    r.p.V0 σ P Q r.d r.q (splice (r.stations n) (ω,η)) = r.p.V0 σ P Q r.d r.q ω := by
  apply Plan.V0_congr
  intro j _ z hz
  have he : z ∉ r.stations n := disjoint_left.mp (Successive.link_reward h.time n j).symm hz.2
  simp only [splice,he,ite_false]

theorem Valid.splice_target (h : r.Valid zmin) (P Q : ℤ → ℝ)
    (y₀ : ℝ) (ω η : ArrayEnv) (n : ℕ) :
    r.target P Q y₀ (splice (r.stations n) (ω,η)) = r.target P Q y₀ ω := by
  simp only [target,h.splice_V0]

theorem Valid.keep (h : r.Valid zmin) (he : ω ∈ r.early P Q y₀ n) (η : ArrayEnv) :
    splice (r.stations n) (ω,η) ∈ r.early P Q y₀ n := by
  constructor
  · intro j hj
    have hr : Reads (layers (r.p.start j) (r.p.stop j)) (r.reward j) :=
      Reward.reads_success ..
    apply (hr.2 ω _ ?_).mp (he.1 j hj)
    intro z hz
    have ho : z ∉ r.stations n := disjoint_left.mp (Successive.link_reward h.time n j).symm hz
    simp only [splice,ho,ite_false]
  intro j hj
  rw [h.splice_target]
  have hk : ∀ z ∈ r.stations j, ω z = splice (r.stations n) (ω,η) z := by
    intro z hz
    have ho : z ∉ r.stations n := disjoint_left.mp (Successive.link_disjoint h.time hj.ne) hz
    simp only [splice,ho,ite_false]
  obtain ⟨hl,hr,ha⟩ := he.2 j hj
  exact ⟨((r.reads_link j).2 _ _ hk).mp hl,
    ((reads_flat (r.p.side 1 j) _ _ r.d r.q (r.F j) r.ξ 0).2 _ _ hk).mp hr,
    ((reads_flat (r.p.side (-1) j) _ _ r.d r.q (r.F j) r.ξ (r.target P Q y₀ ω)).2 _ _ hk).mp ha⟩

end Frame
end LPP.Targets
