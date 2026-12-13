module

public import LPP.Landscape.ActualShape
public import LPP.Landscape.Reference

/-!
# The diagonal law with the lattice shape

Conditional reductions of Theorem 1.1, pp. 3 and 171. Tightness and
representation of the subsequential limits are internal requirements.
The DOV and DV inputs and the Airy and GUE normalizations are those of
`Reference`. Both scales are positive. In the price parametrization
the conclusion needs only a supporting plane with slope zero.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Landscape
open Shape

/-- The actual diagonal law, with the arrival convention and centering
by `2 n f(1/2)`. -/
def diagonalLaw (μ : Measure ℝ) [IsProbabilityMeasure μ] (D lam : ℝ) (n : ℕ) :
    ProbabilityMeasure ℝ :=
  ProbabilityMeasure.map ⟨iid μ, inferInstance⟩
    (diagonalScore n (alpha D lam) (simplex μ (1/2)))

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p D lam : ℝ}
    {airy : ProbabilityMeasure Sheet} {GUE : ProbabilityMeasure ℝ}

/-- Positive scales and the diagonal conclusion for a given variance rate
and curvature. Identification of those parameters is a separate task. -/
structure DiagonalLimit (μ : Measure ℝ) [IsProbabilityMeasure μ] (D lam : ℝ)
    (GUE : ProbabilityMeasure ℝ) : Prop where
  variance_pos : 0 < D
  curvature_pos : 0 < lam
  height_pos : 0 < alpha D lam
  space_pos : 0 < beta D lam
  tendsto : Tendsto (diagonalLaw μ D lam) atTop (𝓝 GUE)

theorem diagonalLimit_of_price (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hd : Shape.slope μ p = 0) (hD : 0 < D) (hlam : 0 < lam)
    (hDOV : DOVInput airy) (hDV : DVOnePoint hDOV.reference GUE)
    (ht : IsTightMeasureSet (range fun n =>
      (fieldLaw μ (1/2) (alpha D lam) (beta D lam) (Shape.slope μ p) (price μ p) n
        : Measure Field)))
    (hrep : RepresentedLimits airy (fieldLaw μ (1/2) (alpha D lam) (beta D lam)
      (Shape.slope μ p) (price μ p))) :
    DiagonalLimit μ D lam GUE := by
  have hlim := hDOV.convergence ht hrep
  rw [hd, (slope_zero_iff hμ hp).mp hd, diagonal_price hμ] at hlim
  exact ⟨hD, hlam, alpha_pos hD hlam, beta_pos hD hlam, diagonalScore_tendsto hlim hDV⟩

theorem diagonalLimit_of_zero_slope (hμ : ConditionB μ) (hD : 0 < D) (hlam : 0 < lam)
    (hDOV : DOVInput airy) (hDV : DVOnePoint hDOV.reference GUE)
    (ht : IsTightMeasureSet (range fun n =>
      (fieldLaw μ (1/2) (alpha D lam) (beta D lam) 0 (intercept (simplex μ) 0) n
        : Measure Field)))
    (hrep : RepresentedLimits airy (fieldLaw μ (1/2) (alpha D lam) (beta D lam)
      0 (intercept (simplex μ) 0))) :
    DiagonalLimit μ D lam GUE := by
  apply diagonalLimit_of_price hμ (mean_lt_label hμ 0) (slope_label hμ 0)
    hD hlam hDOV hDV
  · simpa only [slope_label hμ, price_label hμ] using ht
  · simpa only [slope_label hμ, price_label hμ] using hrep

theorem diagonalLimit_of_convergence (hμ : ConditionB μ)
    (hdiff : DifferentiableAt ℝ (simplex μ) (1 / 2)) (hD : 0 < D) (hlam : 0 < lam)
    {reference : ProbabilityMeasure Field} (hDV : DVOnePoint reference GUE)
    (hlim : Tendsto (fieldLaw μ (1/2) (alpha D lam) (beta D lam)
      (deriv (simplex μ) (1/2)) (intercept (simplex μ) (deriv (simplex μ) (1/2))))
      atTop (𝓝 reference)) :
    DiagonalLimit μ D lam GUE := by
  rw [diagonal_deriv hμ hdiff, diagonal_intercept hμ] at hlim
  exact ⟨hD, hlam, alpha_pos hD hlam, beta_pos hD hlam, diagonalScore_tendsto hlim hDV⟩

/-- Specialization of the GUE implication to the actual simplex section. -/
theorem diagonalLimit_of_tight_represented (hμ : ConditionB μ)
    (hdiff : DifferentiableAt ℝ (simplex μ) (1 / 2)) (hD : 0 < D) (hlam : 0 < lam)
    (hDOV : DOVInput airy) (hDV : DVOnePoint hDOV.reference GUE)
    (ht : IsTightMeasureSet (range fun n =>
      (fieldLaw μ (1/2) (alpha D lam) (beta D lam) (deriv (simplex μ) (1/2))
        (intercept (simplex μ) (deriv (simplex μ) (1/2))) n : Measure Field)))
    (hrep : RepresentedLimits airy (fieldLaw μ (1/2) (alpha D lam) (beta D lam)
      (deriv (simplex μ) (1/2)) (intercept (simplex μ) (deriv (simplex μ) (1/2))))) :
    DiagonalLimit μ D lam GUE :=
  diagonalLimit_of_convergence hμ hdiff hD hlam hDV (hDOV.convergence ht hrep)

end LPP.Landscape
