module

public import LPP.Slab.LocalizationEvents
public import LPP.Directional.EnvelopeBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Failure probabilities for the three localization tests, Lemma 6.3 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Slab
open Stationary Directional Shape LowerTail Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p ρ z c R B : ℝ} {m : ℤ}

/-- The two tests involving only weights can be evaluated under the product
law. The shell test is evaluated under the original joint law. -/
theorem localization_union (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hν : RecoveringLaw (iidLaw μ) ν) (hs : ∀ᵐ s ∂(ν : Measure State), DirectedState μ p s)
    (hm : 0 < m) (hc : 0 < c) (hz : 1 ≤ z)
    (hρ : |ρ| ≤ R) (hB : 0 ≤ B)
    (hj : |(firstMin μ p hm:ℝ) - m * ρ| ≤ B * width μ p hm) :
    let A := costScale μ p hm
    let w := width μ p hm
    let j := (firstMin μ p hm : ℤ)
    (ν : Measure State).real {s | ¬ Localized p (price μ p) ρ m j A w
        (localizationFactor c R B * z) s} ≤
      (iid μ).real (deviation m ρ 0 w p (price μ p) A c z) +
      (exp (1/4) * exp (-z/32) + (ν : Measure State).real {s | ∃ y : ℤ,
        z < centered p (price μ p) (y,m) (j,m) s / A - c/2 * |(y:ℝ)-j| / w}) := by
  intro A w j
  let E := deviation m ρ 0 w p (price μ p) A c z
  let F := {ω | z < minLoss μ p hm ω}
  let G := {s | ∃ y : ℤ,
    z < centered p (price μ p) (y,m) (j,m) s / A - c/2 * |(y:ℝ)-j| / w}
  have hw : 0 < w := widthAt_pos hμ hp le_rfl
  have hA : 0 < A := costScale_pos hμ hp hm
  have hE : MeasurableSet E := measurableSet_deviation ..
  have hF : MeasurableSet F := measurableSet_lt measurable_const (measurable_minLoss ..)
  have hu := (measureReal_union_le (μ := (ν:Measure State)) (weights ⁻¹' E)
    (weights ⁻¹' F ∪ G)).trans (add_le_add le_rfl (measureReal_union_le _ _))
  rw [(hν.weights_preserving rfl).measureReal_preimage hE.nullMeasurableSet,
    (hν.weights_preserving rfl).measureReal_preimage hF.nullMeasurableSet] at hu
  refine (le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)) hu).trans
    (add_le_add le_rfl (add_le_add (minLoss_tail hμ hp hm z (zero_le_one.trans hz)) le_rfl))
  filter_upwards [hs] with s h
  intro hbad
  by_contra he
  change ¬(weights s ∈ E ∨ z < minLoss μ p hm (weights s) ∨ s ∈ G) at he
  obtain ⟨ht,hen⟩ := not_or.mp he
  obtain ⟨hl,hg⟩ := not_or.mp hen
  refine hbad (localized_of_events h hm hw hA hc hz hρ hB ?_ ht ?_ ?_)
  · simpa only [j,Int.cast_natCast] using hj
  · refine (neg_le_neg (not_lt.mp hl)).trans ((neg_minLoss_le hμ hp hm (weights s)).trans ?_)
    exact div_le_div_of_nonneg_right (endpoint_le_centered h.1 p (price μ p) hm
      (Int.natCast_nonneg (firstMin μ p hm))) hA.le
  · exact fun y => le_of_not_gt (fun hy => hg ⟨y,hy⟩)

/-- Comparison of stretched exponential tails with possibly different powers. -/
theorem exp_power_mono {a b χ ξ z : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hχ : χ ≤ ξ)
    (hz : 1 ≤ z) : exp (-b * z^ξ) ≤ exp (-a * z^χ) := by
  have hz' := zero_le_one.trans hz
  rw [exp_le_exp,neg_mul,neg_mul,neg_le_neg_iff]
  exact mul_le_mul hab (rpow_le_rpow_of_exponent_le hz hχ) (by positivity) (ha.trans hab)

/-- Absorb a constant in the threshold. This also covers thresholds below one. -/
theorem rescale_stretched_tail {K D c χ : ℝ} (hK : 0 < K) (hc : 0 < c) (hχ : 0 < χ)
    (P : ℝ → ℝ) (hp : ∀ z, P z ≤ 1)
    (ht : ∀ z : ℝ, 1 ≤ z → P (K*z) ≤ D * exp (-c * z^χ)) (z : ℝ) (hz : 0 ≤ z) :
    P z ≤ max D (exp c) * exp (-(c / K^χ) * z^χ) := by
  rw [show -(c / K^χ) * z^χ = -c * (z/K)^χ by rw [div_rpow hz hK.le]; ring]
  rcases le_total 1 (z/K) with hu | hu
  · have h := ht (z/K) hu
    rw [mul_div_cancel₀ _ hK.ne'] at h
    exact h.trans (mul_le_mul_of_nonneg_right (le_max_left ..) (exp_pos _).le)
  · refine (hp z).trans (le_trans ?_
      (mul_le_mul_of_nonneg_right (le_max_right ..) (exp_pos _).le))
    rw [← exp_add,neg_mul,← sub_eq_add_neg,one_le_exp_iff]
    have hpow := rpow_le_rpow (div_nonneg hz hK.le) hu hχ.le
    rw [one_rpow] at hpow
    exact sub_nonneg.mpr (mul_le_of_le_one_right hc.le hpow)

end LPP.Slab
