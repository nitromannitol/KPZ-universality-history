module

public import LPP.FieldLimit.Moving
public import LPP.FieldLimit.Approximation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Finite-dimensional convergence along arbitrary lattice approximations -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.FieldLimit
open Landscape

open Layer LimitCut TightGrid
variable {ι : Type*} {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b : ℝ} {ν : ProbabilityMeasure Landscape.Field}
  {k : ℕ → ℕ} {a z : ℕ → ι → Site}

variable [Fintype ι]

abbrev environment (μ : Measure ℝ) [IsProbabilityMeasure μ] :
    ProbabilityMeasure (Site → ℝ) := ⟨iid μ,inferInstance⟩

theorem grid_limit_approx {ε : ℕ → ℝ} {g : ℕ → (Site → ℝ) → ι → ℝ}
    (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν)) (p : ι → Domain)
    (ha : ∀ i, Approaches k v β (fun n => a n i) (p i).val.1)
    (hz : ∀ i, Approaches k v β (fun n => z n i) (p i).val.2)
    (hg : ∀ n, Measurable (g n)) (hε₀ : ∀ᶠ n in atTop, 0 ≤ ε n) (hε : Tendsto ε atTop (𝓝 0))
    (he : ∀ᶠ n in atTop, ∀ᵐ ω ∂iid μ, ∀ i,
      |g n ω i - value (k n) α d b ω (a n i) (z n i)| ≤ ε n) :
    Tendsto (fun n => (environment μ).map (g n)) atTop (𝓝 (ν.map (sample p))) := by
  let F := fun x : Landscape.Field × (ι → Domain) => sample x.2 x.1
  have hF : Continuous F := continuous_pi fun i => continuous_fst.eval
    ((continuous_apply i).comp continuous_snd)
  refine moving_map (P:=environment μ) (f:=fun n => interpolant (k n) v α β d b)
    (fun n => (continuous_interpolant ..).measurable) hg hν hF (grid_points p ha hz) hε ?_
  filter_upwards [he,hε₀,ordered hk p ha hz,hk.eventually (eventually_gt_atTop 0)] with n he hε' hn hk'
  filter_upwards [he] with ω hω
  refine (dist_pi_le_iff hε').mpr fun i => ?_
  dsimp only [F,sample]
  rw [Real.dist_eq,interpolant_grid hk' hβ (hn i)]
  exact hω i

theorem grid_limit (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν)) (p : ι → Domain)
    (ha : ∀ i, Approaches k v β (fun n => a n i) (p i).val.1)
    (hz : ∀ i, Approaches k v β (fun n => z n i) (p i).val.2) :
    Tendsto (fun n => (environment μ).map
      (fun ω i => value (k n) α d b ω (a n i) (z n i))) atTop (𝓝 (ν.map (sample p))) := by
  refine grid_limit_approx (ε:=fun _ => 0) hk hβ hν p ha hz
    (fun _ => Measurable.of_eval fun _ => (continuous_value ..).measurable)
    (Eventually.of_forall fun _ => le_rfl) tendsto_const_nhds ?_
  exact Eventually.of_forall fun _ => ae_of_all _ fun _ _ => by simp

theorem snap_limit (hk : Tendsto k atTop atTop) (hβ : 0 < β)
    (hν : Tendsto (fun n => fieldLaw μ v α β d b (k n)) atTop (𝓝 ν)) (p : ι → Domain) :
    Tendsto (fun n => (environment μ).map (obs (k n) v α β d b p))
      atTop (𝓝 (ν.map (sample p))) :=
  grid_limit (a:=fun n i => start (k n) v β (p i)) (z:=fun n i => finish (k n) v β (p i))
    hk hβ hν p (fun _ => approaches_snap hk hβ v _) (fun _ => approaches_snap hk hβ v _)

end LPP.FieldLimit
