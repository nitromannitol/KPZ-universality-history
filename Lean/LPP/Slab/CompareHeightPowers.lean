module

public import LPP.Slab.CompareHeightBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Powers of the relative label displacement following (6.12) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab

variable {α β a B d T c₀ : ℝ}

/-- Here x is the width ratio and y the cost ratio. Dividing the two
comparisons by x gives powers with negative exponents. -/
theorem compare_height_powers (hα : α ∈ Ioo (0:ℝ) 1) (hβ : β < 1)
    (ha : 0 < a) (hB : 0 < B) (hd : 0 < d) (hT : 0 < T) (hc₀ : 0 < c₀) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ {x y L : ℝ}, 0 < x → c₀ ≤ L →
      a*x^β ≤ y → y ≤ B*x^α → d*(L*x) ≤ y → y ≤ T*(L*x) →
      c * (1+L)^(-1/(1-β)) ≤ x ∧ y ≤ C * (1+L)^(-α/(1-α)) := by
  let e := 1+c₀⁻¹
  have he : 0 < e := by unfold e; positivity
  let R := d/(B*e)
  have hR : 0 < R := by unfold R; positivity
  refine ⟨(T/a)^(-1/(1-β)),B * R^(-α/(1-α)),by positivity,by positivity,?_⟩
  intro x y L hx hL h₁ h₂ h₃ h₄
  have hL' := hc₀.trans_le hL
  have ha' := sub_pos.mpr hα.2
  have hb' := sub_pos.mpr hβ
  constructor
  · have hl : x^(β-1) ≤ T/a * (1+L) := by
      rw [Real.rpow_sub_one hx.ne',div_mul_eq_mul_div,div_le_div_iff₀ hx ha]
      have ht := h₁.trans h₄
      linarith only [ht,mul_pos hT hx]
    have hg := Real.rpow_le_rpow_of_nonpos (by positivity) hl
      (show -1/(1-β) ≤ 0 by exact div_nonpos_of_nonpos_of_nonneg (by norm_num) hb'.le)
    rw [Real.mul_rpow (by positivity) (by positivity),← Real.rpow_mul hx.le,
      show (β-1)*(-1/(1-β)) = 1 by field_simp; ring,Real.rpow_one] at hg
    exact hg
  · have hl : R * (1+L) ≤ x^(α-1) := by
      have hsmall : 1+L ≤ e*L := by
        have hh : 1 ≤ c₀⁻¹ * L := (le_inv_mul_iff₀ hc₀).mpr (by simpa using hL)
        unfold e
        linarith only [hh]
      refine (mul_le_mul_of_nonneg_left hsmall hR.le).trans ?_
      rw [show R * (e*L) = d*L/B by unfold R; field_simp,
        Real.rpow_sub_one hx.ne',div_le_div_iff₀ hB hx]
      linarith only [h₃.trans h₂]
    have hg := Real.rpow_le_rpow_of_nonpos (by positivity) hl
      (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hα.1.le) ha'.le)
    rw [Real.mul_rpow hR.le (by positivity),← Real.rpow_mul hx.le,
      show (α-1)*(-α/(1-α)) = α by field_simp; ring] at hg
    rw [mul_assoc B]
    exact h₂.trans (mul_le_mul_of_nonneg_left hg hB.le)

end LPP.Slab
