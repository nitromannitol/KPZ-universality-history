module

public import LPP.Density.WeightMesh
public import LPP.Density.WeightSmall
import Mathlib.Tactic.Linarith

/-!
# Uniform small probabilities for a fresh weight on a short edge, p. 61

Choose τ from absolute continuity before taking R sufficiently large.
The threshold is uniform over all shifts, including those determined by
previously exposed heights. The horizontal short-edge interval lies in
the same window around zero.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Metric Filter

namespace LPP.Density

/-- All exceptional differences for a single edge at the prescribed
spacing and variation threshold. -/
abbrev shortWindow (μ : Measure ℝ) (τ : ℝ) (R : ℕ) : Set ℝ :=
  edgeWindow τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R)

theorem mem_shortWindow_of_abs_lt {μ : Measure ℝ} {τ x : ℝ} {R : ℕ}
    (hx : |x| < 2*τ) : x ∈ shortWindow μ τ R := by
  left
  exact mem_thickening_iff.mpr ⟨0, by simp, by simpa [Real.dist_eq] using hx⟩

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ) {p τ : ℝ}
include hμ

/-- The interval around one is also covered, regardless of the
selected cells. The estimate applies to all sufficiently small positive
τ, with the threshold on R allowed to depend on τ. -/
theorem eventually_small_shortWindow (hp : 0 < p) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ τ₀ < 1/10 ∧ ∀ τ ∈ Ioc (0:ℝ) τ₀,
      ∀ᶠ R : ℕ in atTop, MeshEstimates μ τ R ∧
        ∀ z : ℝ, μ {x | z+x ∈ shortWindow μ τ R} < ENNReal.ofReal p ∧
          μ {x | x+z ∈ shortWindow μ τ R} < ENNReal.ofReal p := by
  obtain ⟨δ,hδ,hsmall⟩ := exists_small_volume_shift hμ hp
  refine ⟨min (δ/16) (1/20), by positivity,
    (min_le_right ..).trans_lt (by norm_num), ?_⟩
  intro τ ht
  have hτ := ht.1
  have hτ₁ := ht.2.trans (min_le_left ..)
  have hτ₂ := ht.2.trans (min_le_right ..)
  filter_upwards [eventually_weightMesh hμ hτ (by linarith only [hτ₂]),
    eventually_mesh_power (by norm_num : (0:ℝ) < 2) (half_pos hδ)
      (3 * meshBound μ τ)] with R hR hv
  refine ⟨hR, hsmall _ (hR.edge.trans (ENNReal.ofReal_le_ofReal ?_))⟩
  linarith only [hτ₁, hv]

theorem exists_small_shortWindow (hp : 0 < p) :
    ∃ τ ∈ Ioo (0:ℝ) (1/10), ∀ᶠ R : ℕ in atTop, MeshEstimates μ τ R ∧
      ∀ z : ℝ, μ {x | z+x ∈ shortWindow μ τ R} < ENNReal.ofReal p ∧
        μ {x | |z+x| < 2*τ} < ENNReal.ofReal p := by
  obtain ⟨τ,hτ,ht,h⟩ := eventually_small_shortWindow hμ hp
  refine ⟨τ,⟨hτ,ht⟩,?_⟩
  filter_upwards [h τ ⟨hτ,le_rfl⟩] with R hR
  refine ⟨hR.1, fun z => ⟨(hR.2 z).1, ?_⟩⟩
  refine lt_of_le_of_lt (measure_mono ?_) (hR.2 z).1
  exact fun _ hx => mem_shortWindow_of_abs_lt hx

end LPP.Density
