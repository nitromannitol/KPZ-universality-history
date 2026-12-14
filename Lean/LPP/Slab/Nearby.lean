module

public import LPP.Slab.NearbyWidth
public import LPP.Tube.Comparison

/-! # Lemma 6.1, (6.4) on p. 71 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Growth LowerTail Shape Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- The same label neighbourhood gives two-sided comparisons at every
positive height. The scale comparison uses the numerical factor four. -/
theorem nearby_labels (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ ε C : ℝ, 0 < ε ∧ 0 < C ∧ ∀ b ∈ Icc p₀ p₁, ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      |p-b| * width μ b hm ≤ ε * costScale μ b hm →
      costScale μ p hm ≤ 4 * costScale μ b hm ∧
      costScale μ b hm ≤ 4 * costScale μ p hm ∧
      (width μ p hm : ℝ) ≤ C * width μ b hm ∧
      (width μ b hm : ℝ) ≤ C * width μ p hm := by
  obtain ⟨B,_,_,hB,_,_,h⟩ := contact_estimates hμ hp₀ hI
  refine ⟨(1/32)/B,8*B^2,by positivity,by positivity,?_⟩
  intro b hb p hp m hm hnear
  have hb₀ := hp₀.trans_le hb.1
  have hp' := hp₀.trans_le hp.1
  obtain ⟨h₁,h₂,_⟩ := h b hb hm le_rfl
  obtain ⟨h₃,h₄,_⟩ := h p hp hm le_rfl
  have hd : |p-b| * lengthRatio μ b (scaleSlope μ b hm) ≤ 1/32 := by
    rw [lengthRatio_scaleSlope,← mul_div_assoc,div_le_iff₀ (costScale_pos hμ hb₀ hm)]
    refine (mul_le_mul_of_nonneg_left h₂ (abs_nonneg _)).trans ?_
    rw [mul_left_comm]
    refine (mul_le_mul_of_nonneg_left hnear hB.le).trans_eq ?_
    rw [← mul_assoc, mul_div_cancel₀ _ hB.ne']
  obtain ⟨hpb,hbp⟩ := nearby_scales hμ hb₀ hp' hm hd
  obtain ⟨hs,hs'⟩ := nearby_sublevels hμ hb₀ hp' hm hd
  exact ⟨hpb,hbp,width_le_of_sublevel_subset hμ hb₀ hm hB h₃ h₂ hs,
    width_le_of_sublevel_subset hμ hp' hm hB h₁ h₄ hs'⟩

end LPP.Slab
