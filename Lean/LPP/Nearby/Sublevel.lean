module

public import LPP.Nearby.SublevelBasic
public import LPP.Directional.CostShape
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Uniform label radii for sublevel comparisons, (6.26), p. 85 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Shape Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ ε : ℝ}

/-- The power lower bound (4.2) makes the larger label radius small
simultaneously over the whole compact label interval. -/
theorem sublevel_radius (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hε : 0 < ε) :
    ∃ s₀ : ℝ, 0 < s₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ s ∈ Ioc (0:ℝ) s₀,
      4*s/sublevelLength μ p s ≤ ε := by
  obtain ⟨c,d,hc,hd,h⟩ := Directional.sublevel_estimates hμ hp₀ hI
  refine ⟨min d ((ε*c/4)^3),by positivity,?_⟩
  rintro p hp s ⟨hs,hs'⟩
  obtain ⟨hu,hv⟩ := le_min_iff.mp hs'
  have hr := Real.rpow_le_rpow hs.le hv (show (0:ℝ) ≤ 1/3 by norm_num)
  rw [← Real.rpow_natCast_mul (by positivity),show ((3:ℕ):ℝ) * (1/3) = 1 by norm_num,
    Real.rpow_one] at hr
  have he : s^(1/3:ℝ) * s^(2/3:ℝ) = s := by
    rw [← Real.rpow_add hs,show (1/3:ℝ) + 2/3 = 1 by norm_num,Real.rpow_one]
  rw [div_le_iff₀ (sublevel_pos hμ (hp₀.trans_le hp.1) hs)]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (h p hp s ⟨hs,hu⟩) hε.le)
  linarith only [he,mul_le_mul_of_nonneg_right hr
    (Real.rpow_nonneg hs.le (2/3:ℝ))]

/-- Both inequalities of (6.26), expressed as differences of contacts.
The larger label interval can be required to have arbitrarily small
radius and still lies entirely above the mean. -/
theorem sublevel_bounds (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hε : 0 < ε) :
    ∃ s₀ : ℝ, 0 < s₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ s ∈ Ioc (0:ℝ) s₀,
      let D := sublevelLength μ p s
      0 < D ∧ 4*s/D ≤ ε ∧ (∫ x, x ∂μ) < p - 4*s/D ∧
      ρ μ (p - s/(2*D)) - ρ μ (p + s/(2*D)) ≤ D ∧
      D/4 ≤ ρ μ (p - 4*s/D) - ρ μ (p + 4*s/D) := by
  obtain ⟨s₀,h₀,h⟩ := sublevel_radius hμ hp₀ hI (lt_min hε (half_pos (sub_pos.mpr hp₀)))
  refine ⟨s₀,h₀,?_⟩
  intro p hp s hs D
  have hp' := hp₀.trans_le hp.1
  have hD : 0 < D := sublevel_pos hμ hp' hs.1
  obtain ⟨hr,hu⟩ := le_min_iff.mp (h p hp s hs)
  have hl : (∫ x, x ∂μ) < p - 4*s/D := by
    change 4*s/D ≤ _ at hu
    linarith only [hu,hp₀,hp.1]
  have hle : s/(2*D) ≤ 4*s/D := by
    rw [div_le_div_iff₀ (by positivity) hD]
    linarith only [mul_pos hs.1 hD]
  exact ⟨hD,hr,hl,sublevel_small_radius hμ hp' hs.1
    (hl.trans_le (sub_le_sub_left hle p)),sublevel_large_radius hμ hp' hs.1 hl⟩

end LPP.Nearby
