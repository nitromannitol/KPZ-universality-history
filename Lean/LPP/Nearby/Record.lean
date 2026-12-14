module

public import LPP.Nearby.RecordBasic
public import LPP.Slab.Nearby
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A common record for nearby labels, Lemma 6.12, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Nearby
open Frequency Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p z α B K : ℝ} {H : ℤ}

/-- Compare the cost per unit width with the original label. -/
theorem costPerWidth_ratio (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hz : (∫ x, x ∂μ) < z) (hH : 0 < H)
    (ha : costScale μ z hH ≤ 4 * costScale μ p hH)
    (hw : (width μ p hH:ℝ) ≤ K * width μ z hH) :
    costPerWidth μ z hH / costPerWidth μ p hH ≤ 4 * K := by
  have hA := costScale_pos hμ hp hH
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)
  have hw' : 0 < (width μ z hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hz le_rfl)
  rw [costPerWidth, costPerWidth, div_le_iff₀ (div_pos hA hW),
    ← mul_div_assoc, div_le_div_iff₀ hw' hW]
  exact (mul_le_mul ha hw hW.le (by positivity)).trans_eq (by ring)

/-- The record and both scales are stable on a fixed multiple of Δ.
All constants are uniform over the compact interval of labels. -/
theorem nearby_record (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ γ C D : ℝ, 0 < γ ∧ 1 ≤ C ∧ 1 ≤ D ∧
      ∀ p ∈ Icc p₀ p₁, ∀ z ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
        IsRecord μ p hH α B → |z-p| ≤ 4*γ*costPerWidth μ p hH →
          IsRecord μ z hH α D ∧
          costScale μ z hH ≤ C * costScale μ p hH ∧
          costScale μ p hH ≤ C * costScale μ z hH ∧
          (width μ z hH:ℝ) ≤ C * width μ p hH ∧
          (width μ p hH:ℝ) ≤ C * width μ z hH ∧
          costPerWidth μ z hH / costPerWidth μ p hH ≤ C := by
  obtain ⟨ε,E,hε,_,hh⟩ := nearby_labels hμ hp₀ hI
  let K := max 1 E
  have hK : 1 ≤ K := le_max_left ..
  have hEK : E ≤ K := le_max_right ..
  have h₄ : 4 ≤ 4*K := le_mul_of_one_le_right (by norm_num) hK
  have hK' : K ≤ 4*K :=
    le_mul_of_one_le_left (zero_le_one.trans hK) (by norm_num)
  obtain ⟨D,hD,hr⟩ := record_change_label hμ hp₀ hI hα hB hK
  refine ⟨min ε 1 / 4,4*K,D,by positivity,hK.trans hK',hD,?_⟩
  intro p hp z hz H hH hrec hnear
  have hp' := hp₀.trans_le hp.1
  have hz' := hp₀.trans_le hz.1
  have hA := costScale_pos hμ hp' hH
  have ha := costScale_pos hμ hz' hH
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hw : 0 < (width μ z hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hz' le_rfl)
  have hΔ : 0 < costPerWidth μ p hH := div_pos hA hW
  rw [mul_div_cancel₀ _ (by norm_num : (4:ℝ) ≠ 0)] at hnear
  have ht : |z-p| ≤ costPerWidth μ p hH :=
    hnear.trans (mul_le_of_le_one_left hΔ.le (min_le_right ..))
  have hn := hnear.trans (mul_le_mul_of_nonneg_right (min_le_left ..) hΔ.le)
  rw [costPerWidth, ← mul_div_assoc, le_div_iff₀ hW] at hn
  obtain ⟨h₁,h₂,h₃,h₄'⟩ := hh p hp z hz hH hn
  have h₅ := h₃.trans (mul_le_mul_of_nonneg_right hEK hW.le)
  have h₆ := h₄'.trans (mul_le_mul_of_nonneg_right hEK hw.le)
  exact ⟨hr p hp z hz hH hrec ht h₅ h₂,
    h₁.trans (mul_le_mul_of_nonneg_right h₄ hA.le),
    h₂.trans (mul_le_mul_of_nonneg_right h₄ ha.le),
    h₅.trans (mul_le_mul_of_nonneg_right hK' hW.le),
    h₆.trans (mul_le_mul_of_nonneg_right hK' hw.le),
    costPerWidth_ratio hμ hp' hz' hH h₁ h₆⟩

end LPP.Nearby
