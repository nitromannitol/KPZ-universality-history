module

public import LPP.Growth.WidthRatioBasic
public import LPP.Tube.Comparison
import Mathlib.Tactic.FieldSimp

/-! # Comparing the normalized width and sublevel length, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p : ℝ} {s t C : ℝ}

theorem lengthRatio_le_of_le_mul (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hs : 0 < s) (ht : 0 < t) (hC : 1 ≤ C) (hts : t ≤ C*s) :
    lengthRatio μ p s ≤ C * lengthRatio μ p t := by
  have hC' := zero_lt_one.trans_le hC
  have hl := sublevelLength_mono hμ hp (le_mul_of_one_le_left hs.le hC)
  calc
    lengthRatio μ p s ≤ sublevelLength μ p (C*s) / s :=
      div_le_div_of_nonneg_right hl hs.le
    _ = C * lengthRatio μ p (C*s) := by unfold lengthRatio; field_simp
    _ ≤ C * lengthRatio μ p t := mul_le_mul_of_nonneg_left
      (lengthRatio_antitoneOn hμ hp ht (ht.trans_le hts) hts) hC'.le

/-- Both directions of (3.15) after dividing by the cost scale. -/
theorem widthRatio_length (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) :
    ∃ B : ℝ, 0 < B ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      widthRatio μ p hm ≤ B * lengthRatio μ p (scaleSlope μ p hm) ∧
      lengthRatio μ p (scaleSlope μ p hm) ≤ B * widthRatio μ p hm := by
  obtain ⟨B,_,_,hB,_,_,h⟩ := contact_estimates hμ hp₀ hI
  refine ⟨B,hB,?_⟩
  intro p hp m hm
  have ha := (costScale_pos hμ (hp₀.trans_le hp.1) hm).le
  obtain ⟨hw,hl,_⟩ := h p hp hm le_rfl
  rw [lengthRatio_scaleSlope,widthRatio,← mul_div_assoc,← mul_div_assoc]
  exact ⟨div_le_div_of_nonneg_right hw ha, div_le_div_of_nonneg_right hl ha⟩

end LPP.Growth
