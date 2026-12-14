module

public import LPP.Slab.DeficitBasic
public import LPP.Growth.LabelBasic
public import LPP.Tube.Comparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Tilting to the midpoint of the two supporting labels, p. 76 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Directional Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b x y z : ℝ}

theorem mean_lt_tilt (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hx : 0 < x) (hmid : b = (p + deriv (crossSection μ) x)/2) :
    (∫ t, t ∂μ) < b := by
  linarith only [hp,hmid,mean_lt_deriv_crossSection hμ (sublevel_estimates hμ) hx]

/-- Two supporting lines bracket the deficit increment. This works at
every contact y of the midpoint label, even if its contact set is not a singleton. -/
theorem tilt_bracket (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hx : 0 < x) (hmid : b = (p + deriv (crossSection μ) x)/2) (hy : y ∈ contacts μ b) :
    deficit μ p y + (p-b)*(x-y) ≤ deficit μ p x ∧
    deficit μ p x ≤ deficit μ p y + 2*(p-b)*(x-y) := by
  refine ⟨deficit_tangent hμ (mean_lt_tilt hμ hp hx hmid) hy p hx.le,?_⟩
  rw [show 2*(p-b) = p - deriv (crossSection μ) x by linarith only [hmid]]
  linarith only [deficit_tangent_deriv hμ hx p hy.1]

/-- In particular y is on the side of x facing the contact of p. -/
theorem tilt_contact (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hx : 0 < x) (hmid : b = (p + deriv (crossSection μ) x)/2) (hy : y ∈ contacts μ b) :
    0 ≤ (p-b)*(x-y) ∧
      deficit μ p y + |p-b| * |x-y| ≤ deficit μ p x ∧ deficit μ p y ≤ deficit μ p x := by
  obtain ⟨hl,hu⟩ := tilt_bracket hμ hp hx hmid hy
  have h : 0 ≤ (p-b)*(x-y) := by linarith only [hl,hu]
  rw [← abs_mul,abs_of_nonneg h]
  exact ⟨h,hl,by linarith only [h,hl]⟩

/-- Retaining the term ψₚ(x) in the second tangent gives a loss of just
ψₚ(x) on either side of the contact. -/
theorem deficit_tilt (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hx : 0 < x) (hmid : b = (p + deriv (crossSection μ) x)/2) (hy : y ∈ contacts μ b)
    (hz : 0 ≤ z) :
    |p-b| * |z-y| ≤ deficit μ b z + deficit μ p x := by
  have he := Growth.deficit_label_change hy p z
  have ht := deficit_tangent_deriv hμ hx p hz
  rw [show p-deriv (crossSection μ) x = 2*(p-b) by linarith only [hmid]] at ht
  rw [← abs_mul,abs_le]
  constructor
  · linarith only [he,(tilt_contact hμ hp hx hmid hy).2.2,deficit_nonneg hμ hp hz]
  · linarith only [he,ht,(tilt_bracket hμ hp hx hmid hy).1,deficit_nonneg hμ hp hy.1]

/-- The change of the deterministic score correction on switching back
to p, in units of height. -/
theorem tilt_transfer (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hx : 0 < x) (hmid : b = (p + deriv (crossSection μ) x)/2) (hz : 0 ≤ z) :
    |deficit μ p z - deficit μ b z| ≤ deficit μ b z + 2 * deficit μ p x := by
  obtain ⟨y,hy⟩ := contacts_nonempty hμ (mean_lt_tilt hμ hp hx hmid)
  have hh := deficit_tilt hμ hp hx hmid hy hz
  rw [← abs_mul,abs_le] at hh
  have he := Growth.deficit_label_change hy p z
  rw [abs_le]
  constructor <;> linarith only [he,hh.1,hh.2,deficit_nonneg hμ hp hy.1,
    (tilt_contact hμ hp hx hmid hy).2.2,deficit_nonneg hμ hp hx.le]

theorem tilt_length (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hx : 0 < x) (hmid : b = (p + deriv (crossSection μ) x)/2) {V : ℝ} (hV : 0 ≤ V) :
    |p-b| * sublevelLength μ b V ≤ 2*(V + deficit μ p x) := by
  have hb := mean_lt_tilt hμ hp hx hmid
  obtain ⟨y,hy⟩ := contacts_nonempty hμ hb
  obtain ⟨l,r,hlr,he,hℓ⟩ := deficitSublevel_interval hμ hb hV
  have hl : l ∈ deficitSublevel μ b V := he.symm ▸ left_mem_Icc.mpr hlr
  have hr : r ∈ deficitSublevel μ b V := he.symm ▸ right_mem_Icc.mpr hlr
  have hh : r-l ≤ |r-y| + |l-y| := (le_abs_self _).trans (by
    simpa only [abs_sub_comm y l] using abs_sub_le r y l)
  rw [hℓ]
  linarith only [mul_le_mul_of_nonneg_left hh (abs_nonneg (p-b)),hl.2,hr.2,
    deficit_tilt hμ hp hx hmid hy hl.1,deficit_tilt hμ hp hx hmid hy hr.1]

theorem tilt_width (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ C : ℝ, 0 < C ∧ ∀ b ∈ Icc p₀ p₁, ∀ {p x D : ℝ},
      (∫ t, t ∂μ) < p → 0 < x → b = (p + deriv (crossSection μ) x)/2 →
      ∀ {H : ℤ} (hH : 0 < H), H*deficit μ p x ≤ D*costScale μ p hH →
        |p-b| * width μ b hH ≤ C * (costScale μ b hH + D*costScale μ p hH) := by
  obtain ⟨B,_,_,hB,_,_,h⟩ := Tube.contact_estimates hμ hp₀ hI
  refine ⟨2*B,by positivity,?_⟩
  intro b hb p x D hp hx hmid H hH hd
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hV := costScale_pos hμ (hp₀.trans_le hb.1) hH
  have hℓ := tilt_length hμ hp hx hmid (div_pos hV hH').le
  refine (mul_le_mul_of_nonneg_left (h b hb hH le_rfl).1 (abs_nonneg (p-b))).trans ?_
  have hu := mul_le_mul_of_nonneg_left hℓ (mul_pos hB hH').le
  rw [mul_assoc B (H:ℝ) (2*_), ← mul_assoc (H:ℝ), mul_comm (H:ℝ) 2, mul_assoc 2 (H:ℝ),mul_add (H:ℝ),
    mul_div_cancel₀ _ hH'.ne'] at hu
  linarith only [hu,mul_le_mul_of_nonneg_left hd hB.le]

end LPP.Slab
