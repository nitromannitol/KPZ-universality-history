module

public import LPP.Density.WeightMeshChange
public import LPP.Density.WeightMeshVolume
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Ring

/-! # The radius-dependent mesh estimates used on pp. 60–62 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Metric Filter Topology

namespace LPP.Density

/-- Selected cells for the spacing and threshold on p. 60. -/
abbrev badMesh (μ : Measure ℝ) (τ : ℝ) (R : ℕ) : Set ℝ :=
  badSet μ τ ((R:ℝ)^(-5:ℝ)) ((R:ℝ)^(-3:ℝ))

/-- The common conclusions used in the probability and compression
arguments. The constant multiplying the power of R depends only on the
fixed central window and the weight law. -/
structure MeshEstimates (μ : Measure ℝ) (τ : ℝ) (R : ℕ) : Prop where
  radius_pos : 0 < R
  spacing : 4 * (R:ℝ)^(-5:ℝ) ≤ τ
  count : ((selected μ τ ((R:ℝ)^(-5:ℝ)) ((R:ℝ)^(-3:ℝ))).card:ℝ) ≤
    meshBound μ τ * (R:ℝ)^3
  near : volume (thickening ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R)) ≤
    ENNReal.ofReal (3 * meshBound μ τ * (R:ℝ)^(-2:ℝ))
  edge : volume (edgeWindow τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R)) ≤
    ENNReal.ofReal (8 * τ + 3 * meshBound μ τ * (R:ℝ)^(-2:ℝ))
  change : ∀ {w w' : ℝ}, w ∈ Icc τ (1-τ) → w ∉ badMesh μ τ R →
    |w'-w| ≤ (R:ℝ)^(-5:ℝ) → Real.exp (-((R:ℝ)^(-3:ℝ))) * f₀ μ w ≤ f₀ μ w'

private theorem mesh_volume_factor {x : ℝ} (hx : 0 < x) (C : ℝ) :
    C / x^(-3:ℝ) * (3 * x^(-5:ℝ)) = 3 * C * x^(-2:ℝ) := by
  calc
    _ = 3 * C * (x^(-5:ℝ) / x^(-3:ℝ)) := by ring
    _ = _ := by rw [← Real.rpow_sub hx]; norm_num

theorem eventually_mesh_power {u δ : ℝ} (hu : 0 < u) (hδ : 0 < δ) (C : ℝ) :
    ∀ᶠ n : ℕ in atTop, C * (n:ℝ)^(-u) ≤ δ := by
  have h : Tendsto (fun n : ℕ => C * (n:ℝ)^(-u)) atTop (𝓝 0) := by
    simpa only [Function.comp_apply, mul_zero] using
      ((tendsto_rpow_neg_atTop hu).comp tendsto_natCast_atTop_atTop).const_mul C
  exact h.eventually (ge_mem_nhds hδ)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ)
  {τ : ℝ} {R : ℕ}

include hμ

theorem weightMesh (hτ : 0 < τ) (ht : τ ≤ 1) (hR : 0 < R)
    (hhτ : 4 * (R:ℝ)^(-5:ℝ) ≤ τ) : MeshEstimates μ τ R := by
  have hr : 0 < (R:ℝ) := Nat.cast_pos.mpr hR
  have hh : 0 < (R:ℝ)^(-5:ℝ) := by positivity
  have hε : 0 < (R:ℝ)^(-3:ℝ) := by positivity
  refine ⟨hR, hhτ, ?_, ?_, ?_, fun hw hg hd => f₀_of_notMem_badSet hμ hτ hh hhτ hw hg hd⟩
  · refine (selected_card_le hμ hτ ht hh hhτ hε).trans_eq ?_
    rw [Real.rpow_neg hr.le, div_inv_eq_mul]
    norm_cast
  · simpa only [badMesh,mesh_volume_factor hr] using volume_thickening_badSet hμ hτ ht hh hhτ hε
  · simpa only [badMesh,mesh_volume_factor hr] using volume_edgeWindow_badSet hμ hτ ht hh hhτ hε

theorem eventually_weightMesh (hτ : 0 < τ) (ht : τ ≤ 1) :
    ∀ᶠ R : ℕ in atTop, MeshEstimates μ τ R := by
  filter_upwards [eventually_gt_atTop (0:ℕ),
    eventually_mesh_power (by norm_num : (0:ℝ) < 5) hτ 4] with R hR hh
  exact weightMesh hμ hτ ht hR hh

theorem MeshEstimates.near_real (hτ : 0 < τ) (ht : τ ≤ 1) (he : MeshEstimates μ τ R) :
    volume.real (thickening ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R)) ≤
      3 * meshBound μ τ * (R:ℝ)^(-2:ℝ) := by
  have hb := meshBound_nonneg hμ hτ ht
  exact ENNReal.toReal_le_of_le_ofReal (by positivity) he.near

theorem MeshEstimates.edge_real (hτ : 0 < τ) (ht : τ ≤ 1) (he : MeshEstimates μ τ R) :
    volume.real (edgeWindow τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R)) ≤
      8 * τ + 3 * meshBound μ τ * (R:ℝ)^(-2:ℝ) := by
  have hb := meshBound_nonneg hμ hτ ht
  exact ENNReal.toReal_le_of_le_ofReal (by positivity) he.edge

end LPP.Density
