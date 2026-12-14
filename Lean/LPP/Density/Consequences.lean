module

public import LPP.Density.Comparison
public import LPP.Density.VarianceLower

/-! # Logarithmic lower bounds for the stationary profile, pp. 62–63 -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP
open Profile Stationary Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C D : ℝ}

/-- The bounds before splitting the stationary cocycle on p. 63. -/
theorem Density.profile_lower (hμ : ConditionB μ) (hC : 0 < C) (hD : 0 ≤ D) :
    ∃ c c' : ℝ, 0 < c ∧ 0 < c' ∧ ∀ {v : ℝ} (r : Realization μ v), r.C ≤ C →
      |deriv (simplex μ) v| ≤ D → ∀ k : ℤ, 0 < k →
        c*k / Real.log (2+(k:ℝ))^18 ≤ V r.ν (deriv (simplex μ) v) k ∧
        c' * Real.sqrt k / Real.log (2+(k:ℝ))^27 ≤
          ∫ σ, |Z (deriv (simplex μ) v) k σ| ∂(r.ν : Measure State) := by
  obtain ⟨b,hb,hq⟩ := two_site_lower hμ hC hD
  obtain ⟨c,c',hc,hc',h⟩ := variance_and_integral_lower hμ hb hC
  exact ⟨c,c',hc,hc',fun r hr hd => h r hr (hq r hr hd)⟩

/-- The logarithmic bound is supplied by (5.1). Only the constant-test
mass convergence estimate from (11.1) remains as input. -/
theorem Profile.Realization.rate_of_mass_convergence (r : Realization μ v)
    (hμ : ConditionB μ) {δ A ρ : ℝ} (hA : 0 < A) (hρ : 0 < ρ)
    (herror : ∀ l : ℕ, 1 ≤ l →
      |(Dij μ r.ν 0 l (fun _ => 1)).toReal - δ| ≤ A * (l : ℝ) ^ (-ρ)) :
    Landscape.DirectionalRate μ v (deriv (simplex μ) v ^ 2 + 2 * δ) := by
  obtain ⟨b,hb,h⟩ := Density.two_site_lower hμ r.constant_pos (abs_nonneg (deriv (simplex μ) v))
  refine r.rate hμ hb hA hρ ?_ herror
  intro l hl
  simpa only [Int.cast_natCast] using h r le_rfl le_rfl l (by omega)

end LPP
