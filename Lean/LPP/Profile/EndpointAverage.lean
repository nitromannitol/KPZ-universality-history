module

public import LPP.Profile.EndpointMoment

/-!
# The endpoint identity on p. 55

The two possible orders of a pair of independent noises have the same
law. Average the boundary identity, then use the coverage formula for KF.
The argument applies directly to the given distribution.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal

namespace LPP.Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {F J : ℝ × ℝ → ℝ} {L : ℝ≥0}

theorem integrable_squareIntegral (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hf : Integrable F noiseSquare) :
    Integrable (squareIntegral F) (μ.prod μ) := by
  have hi := ((hf.comp_snd (μ.prod μ)).indicator measurable_square_relation).integral_prod_left
  refine hi.congr (ae_of_all _ fun p => ?_)
  change (∫ z, (square p).indicator F z ∂noiseSquare) = _
  exact integral_indicator (measurableSet_square p)

theorem integral_add_swap {g : ℝ × ℝ → ℝ} (hg : Integrable g (μ.prod μ)) :
    (∫ p, g p + g p.swap ∂μ.prod μ) = 2 * ∫ p, g p ∂μ.prod μ := by
  have hs : Integrable (fun p => g p.swap) (μ.prod μ) := hg.swap
  rw [integral_add hg hs, integral_prod_swap, two_mul]

/-- The expected direct integral minus the expected replacement integral
at the two endpoints is the negative of the KF-weighted curl integral. -/
theorem endpoint_identity (hμ : ConditionB μ) (hf : LipschitzWith L F) (hj : MaxOutput J) :
    (∫ p, endGap F J p ∂μ.prod μ) =
      -(∫ z, KF μ z.1 z.2 * curl F J z ∂noiseSquare) := by
  have hg := integrable_endGap hμ hf.continuous hj.lipschitz
  have hc := integrable_curl hf hj.lipschitz noiseSquare
  have hs := integrable_squareIntegral μ hc
  have hpair : (∫ p, endGap F J p + endGap F J p.swap ∂μ.prod μ) =
      ∫ p, -(squareIntegral (curl F J) p + squareIntegral (curl F J) p.swap) ∂μ.prod μ := by
    apply integral_congr_ae
    filter_upwards [ae_noise_pair hμ] with p hp
    exact endGap_square hf hj hp.1 hp.2
  rw [integral_add_swap hg, integral_neg, integral_add_swap hs] at hpair
  have he : (∫ p, squareIntegral (curl F J) p ∂μ.prod μ) =
      ∫ z, KF μ z.1 z.2 * curl F J z ∂noiseSquare := integral_square μ hc
  rw [he] at hpair
  linarith only [hpair]

end LPP.Profile
