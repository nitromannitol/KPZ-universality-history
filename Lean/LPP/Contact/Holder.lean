module

public import LPP.Contact.Length
public import LPP.Growth.LabelBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform comparison between contacts of two supporting labels, p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Contact
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p b x y R : ℝ}

/-- Estimate both possible deflections by changing the label at a contact. -/
private theorem contact_distance (hμ : ConditionB μ) (hp : (∫ t, t ∂μ) < p)
    (hb : (∫ t, t ∂μ) < b) (hx : x ∈ contacts μ p) (hy : y ∈ contacts μ b)
    (hr : |x-y| ≤ R) (hR : 0 < R) :
    |x-y| ≤ sublevelLength μ p (R * |p-b|) := by
  have hx' : x ∈ deficitSublevel μ p (R * |p-b|) := ⟨hx.1,hx.2.le.trans (by positivity)⟩
  have hy' : y ∈ deficitSublevel μ p (R * |p-b|) := by
    refine ⟨hy.1,?_⟩
    rw [Growth.deficit_at_old_contact hy hx]
    refine (sub_le_self _ (deficit_nonneg hμ hb hx.1)).trans ((le_abs_self _).trans ?_)
    rw [abs_mul,abs_sub_comm b,mul_comm]
    exact mul_le_mul_of_nonneg_right hr (abs_nonneg _)
  refine abs_le'.mpr ⟨sub_le_sublevelLength hμ hp hy' hx',?_⟩
  rw [neg_sub]
  exact sub_le_sublevelLength hμ hp hx' hy'

/-- The same comparison holds even when no uniqueness is assumed in
advance. At equal labels this forces equality of the two contacts. -/
theorem holder_of_lower (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hrec : RecordLower μ p₀ p₁) :
    ∃ ω K : ℝ, ω ∈ Ioo (0:ℝ) (1/4) ∧ 0 < K ∧
      ∀ p ∈ Icc p₀ p₁, ∀ b ∈ Icc p₀ p₁, ∀ x ∈ contacts μ p, ∀ y ∈ contacts μ b,
        |x-y| ≤ K * |p-b|^ω := by
  obtain ⟨ω,C,d,hω,hC,hd,h⟩ := sublevel_of_lower hμ hp₀ hI hrec
  obtain ⟨R,hR,hr⟩ := contacts_bounded hμ hp₀
  let K := max (C*R^ω) (R/(d/R)^ω)
  have hk : C*R^ω ≤ K := le_max_left ..
  have hk' : R/(d/R)^ω ≤ K := le_max_right ..
  refine ⟨ω,K,hω,lt_of_lt_of_le (by positivity) hk,?_⟩
  intro p hp b hb x hx y hy
  have hxy : |x-y| ≤ R := by
    obtain ⟨hx₀,hxR⟩ := hr p hp.1 hx
    obtain ⟨hy₀,hyR⟩ := hr b hb.1 hy
    rw [abs_le]
    constructor <;> linarith only [hx₀,hxR,hy₀,hyR]
  rcases le_total (R*|p-b|) d with hl|hl
  · have ht := contact_distance hμ (hp₀.trans_le hp.1) (hp₀.trans_le hb.1) hx hy hxy hR
    refine (ht.trans (h p hp _ ⟨by positivity,hl⟩)).trans ?_
    rw [Real.mul_rpow hR.le (abs_nonneg _),← mul_assoc]
    exact mul_le_mul_of_nonneg_right hk (by positivity)
  have he := Real.rpow_le_rpow (div_nonneg hd.le hR.le) ((div_le_iff₀' hR).mpr hl) hω.1.le
  refine hxy.trans ?_
  exact ((div_le_iff₀ (by positivity)).mp hk').trans
    (mul_le_mul_of_nonneg_left he ((show 0 < C*R^ω by positivity).le.trans hk))

end LPP.Contact
