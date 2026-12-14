module

public import LPP.Density.Consequences
public import LPP.Density.ScaleLower
public import LPP.Density.ScaleUpper

/-! # The two-sided width bound (5.2), pp. 59 and 63 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- One pair of constants works for every label in the compact interval
and every positive height. -/
theorem width_scale_bounds (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      c * Real.sqrt (width μ p hm) / Real.log (2+(m:ℝ))^27 ≤ costScale μ p hm ∧
      costScale μ p hm ≤ C * Real.sqrt (width μ p hm) := by
  obtain ⟨c,hc,h⟩ := scale_lower_of_log_bound hμ hp₀ hI (fun hC hD => two_site_lower hμ hC hD)
  obtain ⟨C,hC,h'⟩ := scale_upper hμ hp₀ hI
  exact ⟨c,C,hc,hC,fun p hp _ hm => ⟨h p hp hm,h' p hp hm⟩⟩

end LPP.Density
