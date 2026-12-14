module

public import LPP.Directional.Scale
import Mathlib.Tactic.Linarith

/-!
# Endpoint first moments and the upper bound in (5.2), pp. 59 and 63

The free optimum has nonpositive expectation. Keeping its expectation
in the two pointwise comparisons saves a factor two in the first bound
over the earlier estimate used for the construction of the scales.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density
open Shape LowerTail

private theorem absMean_of_majorant {Ω : Type*} [MeasurableSpace Ω]
    {ρ : Measure Ω} {X Y : Ω → ℝ} (hi : Integrable X ρ) (hj : Integrable Y ρ)
    (hm : X ≤ᵐ[ρ] Y) (hn : (∫ ω, Y ω ∂ρ) ≤ 0) :
    absMean ρ X ≤ -(∫ ω, X ω ∂ρ) + absMean ρ Y ∧
    -(∫ ω, X ω ∂ρ) ≤ absMean ρ X ∧ absMean ρ Y ≤ 2 * absMean ρ X := by
  have hu : (∫ ω, |X ω| + X ω ∂ρ) ≤ ∫ ω, |Y ω| + Y ω ∂ρ := by
    refine integral_mono_ae (hi.abs.add hi) (hj.abs.add hj) ?_
    filter_upwards [hm] with ω h
    change |X ω| + X ω ≤ |Y ω| + Y ω
    rw [← le_sub_iff_add_le, abs_le]
    constructor <;> linarith only [h, le_abs_self (Y ω), neg_le_abs (Y ω)]
  have hv : (∫ ω, |Y ω| ∂ρ) ≤ ∫ ω, 2*|X ω| + Y ω ∂ρ := by
    refine integral_mono_ae hj.abs ((hi.abs.const_mul _).add hj) ?_
    filter_upwards [hm] with ω h
    change |Y ω| ≤ 2*|X ω| + Y ω
    rw [abs_le]
    constructor <;> linarith only [h, neg_le_abs (X ω), abs_nonneg (X ω)]
  rw [integral_add hi.abs hi, integral_add hj.abs hj] at hu
  rw [integral_add (hi.abs.const_mul _) hj, integral_const_mul] at hv
  unfold absMean
  refine ⟨by linarith only [hu,hn], ?_, by linarith only [hv,hn]⟩
  exact (neg_le_abs _).trans abs_integral_le_integral_abs

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ : ℝ} {m : ℤ}

/-- The two uniform fixed-endpoint comparisons at the start of §5. -/
theorem endpoint_absMean_bounds (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) (j : ℕ) :
    let M := absMean (iid μ) (fun ω => endpointValue ω p (price μ p) hm (Int.natCast_nonneg j))
    M ≤ endpointCost μ p hm j + freeAbsMean μ p hm ∧ costScale μ p hm ≤ 3*M := by
  obtain ⟨he,hu,hn,-⟩ := freeScore_spec hμ hp hm
  obtain ⟨h₁,h₂,h₃⟩ := absMean_of_majorant
    (integrable_endpoint hμ p (price μ p) hm (Int.natCast_nonneg j)) hu
    (endpoint_le_free_ae he _) hn
  exact ⟨h₁, (add_le_add ((minCost_le hμ hp hm j).trans h₂) h₃).trans_eq
    (by rw [show (3:ℝ) = 1+2 by norm_num, add_mul, one_mul])⟩

/-- In particular the first absolute moment at the first minimizing
displacement is sandwiched between a third of the scale and the scale. -/
theorem firstMin_absMean_bounds (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hm : 0 < m) :
    let M := absMean (iid μ) (fun ω => endpointValue ω p (price μ p) hm
      (Int.natCast_nonneg (firstMin μ p hm)))
    costScale μ p hm / 3 ≤ M ∧ M ≤ costScale μ p hm := by
  obtain ⟨hu,hl⟩ := endpoint_absMean_bounds hμ hp hm (firstMin μ p hm)
  rw [firstMin_spec hμ hp] at hu
  exact ⟨by linarith only [hl],hu⟩

/-- The right side of (5.2), uniformly on the full compact label interval. -/
theorem scale_upper (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      costScale μ p hm ≤ C * Real.sqrt (width μ p hm) :=
  Directional.cost_upper hμ hp₀ hI

end LPP.Density
