module

public import LPP.Frequency.Index
public import LPP.Frequency.ScaleRatios
public import LPP.Slab.DeficitNeighborhood
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! # Growth of shape sublevels at record heights, p. 84 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Shape Growth Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ}

/-- A neighborhood of both endpoints contributes twice the radius to
the length of the larger interval. -/
private theorem length_add_twice (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    {s t : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h : ∀ x ∈ deficitSublevel μ p s, ∀ z, |z-x| ≤ t → z ∈ deficitSublevel μ p (2*s)) :
    sublevelLength μ p s + 2*t ≤ sublevelLength μ p (2*s) := by
  obtain ⟨a,b,hab,he,hl⟩ := deficitSublevel_interval hμ hp hs
  have ha := h a (he.symm ▸ left_mem_Icc.mpr hab) (a-t)
    (by rw [sub_right_comm,sub_self,zero_sub,abs_neg,abs_of_nonneg ht])
  have hb := h b (he.symm ▸ right_mem_Icc.mpr hab) (b+t)
    (by rw [add_sub_cancel_left,abs_of_nonneg ht])
  linarith only [hl,sub_le_sublevelLength hμ hp ha hb]

/-- The derivative estimate (6.10) gives a neighborhood of the original
sublevel inside the doubled one, by the supporting tangent argument. -/
theorem record_expansion (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (c : ℝ) (H₀ : ℤ), 0 < c ∧ 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      H₀ ≤ H → IsRecord μ p hH α B →
      (1+c) * sublevelLength μ p (scaleSlope μ p hH) ≤
        sublevelLength μ p (2 * scaleSlope μ p hH) := by
  obtain ⟨ε,H₀,hε,h₀,hnear⟩ := deficit_neighborhood hμ hp₀ hI hα hB (le_refl 1)
  obtain ⟨L,_,_,hL,_,_,hcomp⟩ := Tube.contact_estimates hμ hp₀ hI
  refine ⟨2*ε/L,H₀,by positivity,h₀,?_⟩
  intro p hp H hH hl hr
  have hp' := hp₀.trans_le hp.1
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  let s := scaleSlope μ p hH
  let t := ε * width μ p hH / H
  have hs : 0 < s := scaleSlope_pos hμ hp' hH
  have ht : 0 ≤ t := by unfold t; positivity
  have hsub (x : ℝ) (hx : x ∈ deficitSublevel μ p s) (z : ℝ) (hz : |z-x| ≤ t) :
      z ∈ deficitSublevel μ p (2*s) := by
    have hd : H * deficit μ p x ≤ 1 * costScale μ p hH := by
      rw [one_mul]
      exact (le_div_iff₀' hH').mp hx.2
    obtain ⟨hz',hu⟩ := hnear p hp hH hl hr x hx.1 hd z hz
    refine ⟨hz',?_⟩
    unfold s scaleSlope
    rw [← mul_div_assoc,le_div_iff₀' hH']
    norm_num at hu
    exact hu
  have hlen : (H:ℝ) * sublevelLength μ p s ≤ L * width μ p hH :=
    (hcomp p hp hH le_rfl).2.1
  have hmul : (2*ε/L) * sublevelLength μ p s ≤ 2*t := by
    unfold t
    rw [div_mul_eq_mul_div,← mul_div_assoc,div_le_div_iff₀ hL hH']
    linarith only [mul_le_mul_of_nonneg_left hlen hε.le]
  rw [add_mul,one_mul]
  exact (add_le_add le_rfl hmul).trans (length_add_twice hμ hp' hs.le ht hsub)

/-- The single-step expansion along the selected indices in (6.17). -/
theorem dyadic_expansion (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha : α ∈ Ioo (0:ℝ) 1) :
    ∃ (c : ℝ) (i₀ : ℕ), 0 < c ∧ ∀ p ∈ Icc p₀ p₁, ∀ i : ℕ,
      i₀ ≤ i → i ∈ records μ p α →
      (1+c) * sublevelLength μ p (scaleSlope μ p (dyadic_pos i)) ≤
        sublevelLength μ p (2 * scaleSlope μ p (dyadic_pos i)) := by
  obtain ⟨B,hB,hr⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨c,H₀,hc,_,h⟩ := record_expansion hμ hp₀ hI ha hB
  obtain ⟨i₀,hi₀⟩ := pow_unbounded_of_one_lt H₀ (by norm_num : (1:ℤ) < 2)
  refine ⟨c,i₀,hc,?_⟩
  intro p hp i hi hm
  exact h p hp (dyadic_pos i) (hi₀.le.trans (pow_le_pow_right₀ (by norm_num) hi))
    (hr p hp ⟨ha.1.le,ha.2.le⟩ hm)

end LPP.Frequency
