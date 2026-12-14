module

public import LPP.Slab.DeficitScore
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Lower bound for the label change at a boundary point, (6.13), p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Shape LowerTail Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b x ρ D z : ℝ} {H : ℤ}

/-- The tangent at x, evaluated at a contact of p. -/
theorem tilt_at_contact (hμ : ConditionB μ) (hx : 0 < x)
    (hmid : b = (p + deriv (crossSection μ) x)/2) (hρ : ρ ∈ contacts μ p) :
    deficit μ p x ≤ 2 * (p-b) * (x-ρ) := by
  rw [show 2 * (p-b) = p - deriv (crossSection μ) x by linarith only [hmid]]
  linarith only [deficit_tangent_deriv hμ hx p hρ.1,hρ.2]

/-- Outward of the boundary point, the gain is at least half its deficit. -/
theorem tilt_gain (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hx : 0 < x) (hmid : b = (p + deriv (crossSection μ) x)/2) (hz : 0 ≤ (p-b)*(z-x)) :
    deficit μ p x / 2 ≤ deficit μ p z - deficit μ b z := by
  obtain ⟨y,hy⟩ := contacts_nonempty hμ (mean_lt_tilt hμ hp hx hmid)
  linarith only [Growth.deficit_label_change hy p z,(tilt_bracket hμ hp hx hmid hy).2,
    deficit_nonneg hμ hp hy.1,hz]

/-- Distance to a contact in units of the width for D at least one. -/
theorem deficit_distance (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p,
      ∀ {D x : ℝ}, 1 ≤ D → 0 ≤ x → ∀ {H : ℤ} (hH : 0 < H),
        H * deficit μ p x ≤ D * costScale μ p hH →
          (H:ℝ) * |x-ρ| ≤ C * D * width μ p hH := by
  obtain ⟨B,_,_,hB,_,_,h⟩ := Tube.contact_estimates hμ hp₀ hI
  refine ⟨B,hB,?_⟩
  intro p hp ρ hρ D x hD hx H hH hd
  have hp' := hp₀.trans_le hp.1
  let s := costScale μ p hH / (H:ℝ)
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hs : 0 < s := div_pos (costScale_pos hμ hp' hH) hH'
  have hD' := zero_lt_one.trans_le hD
  have hx' : x ∈ deficitSublevel μ p (D*s) :=
    ⟨hx,by unfold s; rw [← mul_div_assoc,le_div_iff₀' hH']; exact hd⟩
  have hρ' : ρ ∈ deficitSublevel μ p (D*s) :=
    ⟨hρ.1,hρ.2.le.trans (mul_pos hD' hs).le⟩
  have hl : |x-ρ| ≤ sublevelLength μ p (D*s) := abs_le.mpr
    ⟨neg_le.mp (by rw [neg_sub]; exact sub_le_sublevelLength hμ hp' hx' hρ'),
      sub_le_sublevelLength hμ hp' hρ' hx'⟩
  have hu := sublevelLength_scale hμ hp' (mul_pos hD' hs).le
    (show D⁻¹ ∈ Icc (0:ℝ) 1 from ⟨by positivity,inv_le_one_of_one_le₀ hD⟩)
  rw [inv_mul_cancel_left₀ hD'.ne',inv_mul_le_iff₀ hD'] at hu
  have hb : (H:ℝ) * sublevelLength μ p s ≤ B * width μ p hH :=
    (h p hp hH le_rfl).2.1
  linarith only [mul_le_mul_of_nonneg_left (hl.trans hu) hH'.le,
    mul_le_mul_of_nonneg_left hb hD'.le]

/-- The constant is independent of D. The gain estimate is simultaneous
over all endpoints on the outward side of this boundary point. -/
theorem tilt_boundary (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c₀ : ℝ, 0 < c₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {x b D : ℝ},
      1 ≤ D → 0 < x → b = (p + deriv (crossSection μ) x)/2 →
      ∀ {H : ℤ} (hH : 0 < H), H*deficit μ p x = D*costScale μ p hH →
        c₀ * costScale μ p hH ≤ |p-b| * width μ p hH ∧
        ∀ z : ℝ, 0 ≤ z → 0 ≤ (p-b)*(z-x) →
          D * costScale μ p hH / 2 ≤ H*(deficit μ p z - deficit μ b z) := by
  obtain ⟨C,hC,h⟩ := deficit_distance hμ hp₀ hI
  refine ⟨(2*C)⁻¹,by positivity,?_⟩
  intro p hp x b D hD hx hmid H hH hd
  have hp' := hp₀.trans_le hp.1
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  constructor
  · obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp'
    have he : deficit μ p x ≤ 2 * (|p-b| * |x-ρ|) := by
      rw [← abs_mul]
      refine (tilt_at_contact hμ hx hmid hρ).trans ?_
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left (le_abs_self _) (by norm_num)
    have hl := h p hp ρ hρ hD hx.le hH hd.le
    rw [inv_mul_le_iff₀ (by positivity)]
    apply le_of_mul_le_mul_left _ (zero_lt_one.trans_le hD)
    linarith only [hd,mul_le_mul_of_nonneg_left he hH'.le,
      mul_le_mul_of_nonneg_left hl (abs_nonneg (p-b))]
  · intro z _ hz
    rw [← hd,mul_div_assoc]
    exact mul_le_mul_of_nonneg_left (tilt_gain hμ hp' hx hmid hz) hH'.le

end LPP.Slab
