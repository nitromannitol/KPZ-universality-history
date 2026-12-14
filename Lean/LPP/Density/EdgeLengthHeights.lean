module

public import LPP.Density.EdgeLength
public import LPP.Density.Weight

/-! # Varying the heights of a finite configuration, p. 61 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Density

variable {ι : Type*} [Fintype ι] {τ h : ℝ}

private theorem height_dist_le (x y : ι → ℝ) (i : ι) : |x i - y i| ≤ dist x y := by
  rw [← Real.dist_eq]
  exact dist_le_pi_dist x y i

theorem horizontalLen_dist_le (hτ : 0 < τ) (hh : 0 < h) (x y : ι → ℝ) (i j : ι) :
    |horizontalLen τ (x i - x j) - horizontalLen τ (y i - y j)| ≤
      2*(τ⁻¹+h⁻¹) * dist x y :=
  horizontalLen_endpoints hτ hh (height_dist_le x y i) (height_dist_le x y j)

theorem parentLen_dist_le (hτ : 0 < τ) (hh : 0 < h) (E : Set ℝ)
    (x y : ι → ℝ) (i j : ι) :
    |parentLen τ h E (x i - x j) - parentLen τ h E (y i - y j)| ≤
      2*(τ⁻¹+h⁻¹) * dist x y :=
  parentLen_endpoints hτ hh E (height_dist_le x y i) (height_dist_le x y j)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ}

/-- Uniform conditional bound for a single fresh weight. The shift z
may be any function of the heights already observed. -/
theorem eventually_short_edges (hμ : ConditionB μ) (hp : 0 < p) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ τ₀ < 1/10 ∧ ∀ τ ∈ Ioc (0:ℝ) τ₀,
      ∀ᶠ R : ℕ in atTop, MeshEstimates μ τ R ∧
        ∀ z : ℝ,
          μ {x | parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) (z+x) < 1} < ENNReal.ofReal p ∧
          μ {x | horizontalLen τ (z+x) < 1} < ENNReal.ofReal p := by
  obtain ⟨τ₀,hτ₀,hsmall,h⟩ := eventually_small_shortWindow hμ hp
  refine ⟨τ₀,hτ₀,hsmall,fun τ hτ => ?_⟩
  filter_upwards [h τ hτ] with R hR
  have hr := hR.1.radius_pos
  have hh : 0 < (R:ℝ)^(-5:ℝ) := by positivity
  refine ⟨hR.1,fun z => ?_⟩
  simp only [parentLen_lt_one_iff hτ.1 hh, horizontalLen_lt_one_iff hτ.1]
  refine ⟨(hR.2 z).1, lt_of_le_of_lt (measure_mono ?_) (hR.2 z).1⟩
  exact fun _ hx => mem_shortWindow_of_abs_lt hx

end LPP.Density
