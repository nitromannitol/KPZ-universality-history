module

public import LPP.Slab.LocalizationUnion
public import LPP.Slab.Shell
public import LPP.Tube.Comparison
import Mathlib.Tactic.Ring

/-! # Uniform localization at the minimizing column, Lemma 6.3, p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Slab
open Stationary Directional Shape LowerTail Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}

/-- Bound the centered increment at the minimizing column and all
transverse deviations together, with constants uniform over the contact
and the stationary law. -/
theorem localization_firstMin (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {m : ℤ} (hm : 0 < m), ∀ ρ ∈ contacts μ p, ∀ z : ℝ, 1 ≤ z →
        (ν : Measure State).real {s | ¬ Localized p (price μ p) ρ m (firstMin μ p hm)
          (costScale μ p hm) (width μ p hm) z s} ≤ D * exp (-c * z^χ) := by
  obtain ⟨R,hR,hr⟩ := contacts_bounded hμ hp₀
  obtain ⟨B,c,D,hB,hc,hD,ht⟩ := contact_estimates hμ hp₀ hI
  obtain ⟨E,b,χ,hE,hb,hχ,hs⟩ := shell_tail hμ hp₀ hI hC (half_pos hc)
  let K := localizationFactor c R B
  let d := min c (min (1/32) b)
  let ξ := min 1 χ
  have hK : 0 < K := zero_lt_one.trans_le (localizationFactor_one_le hc hR.le hB.le)
  have hd : 0 < d := by unfold d; positivity
  have hξ : 0 < ξ := by unfold ξ; positivity
  refine ⟨max (D + (exp (1/4) + E)) (exp d),d / K^ξ,ξ,by positivity,by positivity,hξ,?_⟩
  intro p hp ν hν hdir hmax m hm ρ hρ z hz
  have hp' := hp₀.trans_le hp.1
  have hρ' : |ρ| ≤ R := by rw [abs_of_nonneg hρ.1]; exact (hr p hp.1 hρ).2
  obtain ⟨hj,hdev⟩ := (ht p hp hm le_rfl).2.2 ρ hρ
  let P (z : ℝ) := (ν : Measure State).real {s | ¬ Localized p (price μ p) ρ m
    (firstMin μ p hm) (costScale μ p hm) (width μ p hm) z s}
  refine rescale_stretched_tail hK hd hξ P (fun _ => measureReal_le_one) ?_ z
    (zero_le_one.trans hz)
  intro u hu
  have h₁ : exp (-c*u) ≤ exp (-d*u^ξ) := by
    simpa only [rpow_one] using exp_power_mono hd.le (show d ≤ c from min_le_left ..)
      (show ξ ≤ 1 from min_le_left ..) hu
  have h₂ : exp (-u/32) ≤ exp (-d*u^ξ) := by
    rw [show -u/32 = -(1/32:ℝ) * u^((1:ℝ)) by rw [rpow_one]; ring]
    exact exp_power_mono hd.le ((min_le_right ..).trans (min_le_left ..)) (min_le_left ..) hu
  have h₃ : exp (-b*u^χ) ≤ exp (-d*u^ξ) :=
    exp_power_mono hd.le ((min_le_right ..).trans (min_le_right ..)) (min_le_right ..) hu
  refine (localization_union hμ hp' hν hdir hm hc hu hρ' hB.le hj).trans ?_
  rw [add_mul,add_mul]
  exact add_le_add ((hdev 0 u (zero_le_one.trans hu)).trans
    (mul_le_mul_of_nonneg_left h₁ hD.le))
    (add_le_add (mul_le_mul_of_nonneg_left h₂ (exp_pos _).le)
      ((hs p hp hν hdir hmax hm (firstMin μ p hm) u hu).trans
        (mul_le_mul_of_nonneg_left h₃ hE.le)))

end LPP.Slab
