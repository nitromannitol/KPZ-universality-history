module

public import LPP.Model.Power
public import LPP.Model.Step

/-! # Ordinary concavity of the example distribution functions, pp. 1–2 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set

namespace LPP.Examples

/-- Extending the concave primitive by the constant one preserves ordinary
concavity on the whole nonnegative half-line. -/
theorem Density.concaveOn_cdf {f F : ℝ → ℝ} [IsProbabilityMeasure (law f)]
    (h : Density f F) : ConcaveOn ℝ (Ici (0:ℝ)) (cdf (law f)) := by
  refine ⟨convex_Ici _,?_⟩
  intro x hx y hy a b ha hb hab
  have hu : min x 1 ∈ Icc (0:ℝ) 1 := ⟨le_min hx zero_le_one, min_le_right ..⟩
  have hv : min y 1 ∈ Icc (0:ℝ) 1 := ⟨le_min hy zero_le_one, min_le_right ..⟩
  have hw := h.concave.1 hu hv ha hb hab
  refine le_trans ?_ ((cdf (law f)).mono (add_le_add
    (smul_le_smul_of_nonneg_left (min_le_left x 1) ha)
    (smul_le_smul_of_nonneg_left (min_le_left y 1) hb)))
  rw [h.cdf_eq hx, h.cdf_eq hy, h.cdf_eq hw.1, min_eq_left hw.2]
  exact h.concave.2 hu hv ha hb hab

theorem power_concaveOn_cdf {a : ℝ} (ha : 0 < a) (ha' : a < 1) :
    letI := (power_density ha ha').probability
    ConcaveOn ℝ (Ici (0:ℝ)) (cdf (law (power a))) := by
  let := (power_density ha ha').probability
  exact (power_density ha ha').concaveOn_cdf

theorem step_concaveOn_cdf : ConcaveOn ℝ (Ici (0:ℝ)) (cdf (law step)) :=
  step_density.concaveOn_cdf

end LPP.Examples
