module

public import LPP.Slab.TiltCostComparison
public import LPP.Slab.DeficitTilt
public import LPP.Slab.CompareHeight

/-! # Change of label at a record, Lemma 6.5, pp. 76–77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Directional Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B c₀ K : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
  (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hc₀ : 0 < c₀)
include hμ hp₀ hI hα hB hc₀

/-- Uniform cost and width bounds for nearby labels. The same exponent
β from (5.4) occurs in both estimates. The constants are chosen before D. -/
theorem tilt_cost (hK : 0 < K) :
    ∃ ε c C β : ℝ, 0 < ε ∧ 0 < c ∧ 1 ≤ C ∧ β ∈ Ioo (1/2:ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ b ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
        IsRecord μ p hH α B → |p-b| ≤ ε → c₀ ≤ |p-b| * width μ p hH / costScale μ p hH →
        ∀ {D : ℝ}, 1 ≤ D →
        |p-b| * width μ b hH ≤ K * (costScale μ b hH + D*costScale μ p hH) →
        costScale μ b hH / costScale μ p hH ≤ C * D^β *
          (1 + |p-b| * width μ p hH / costScale μ p hH)^(-tiltExponent α β) ∧
        c * (1 + |p-b| * width μ p hH / costScale μ p hH)^(-1/(1-β)) ≤
          (width μ b hH:ℝ) / width μ p hH := by
  obtain ⟨ε,c,C,β,hε,hc,hC,hβ,hs⟩ := compare_height hμ hp₀ hI hα hB hc₀
  refine ⟨ε,c,tiltConstant C K β,β,hε,hc,tiltConstant_one_le ..,hβ,?_⟩
  intro p hp b hb H hH hrec he hL D hD hw
  obtain ⟨h,hh,ht⟩ := hs p hp b hb hH hrec he hL
  exact ⟨ht.tilt_cost hμ (hp₀.trans_le hp.1) (hp₀.trans_le hb.1) hα hβ
    (zero_lt_one.trans_le hC) hK hD hw,ht.width_lower⟩

/-- At the midpoint label the width bound follows from the shape sublevel at x. -/
theorem tilt_cost_midpoint :
    ∃ ε c C β : ℝ, 0 < ε ∧ 0 < c ∧ 1 ≤ C ∧ β ∈ Ioo (1/2:ℝ) 1 ∧
      ∀ p ∈ Icc p₀ p₁, ∀ b ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
        IsRecord μ p hH α B → |p-b| ≤ ε → c₀ ≤ |p-b| * width μ p hH / costScale μ p hH →
        ∀ {x D : ℝ}, 0 < x → b = (p + deriv (crossSection μ) x)/2 → 1 ≤ D →
        H*deficit μ p x ≤ D*costScale μ p hH →
        costScale μ b hH / costScale μ p hH ≤ C * D^β *
          (1 + |p-b| * width μ p hH / costScale μ p hH)^(-tiltExponent α β) ∧
        c * (1 + |p-b| * width μ p hH / costScale μ p hH)^(-1/(1-β)) ≤
          (width μ b hH:ℝ) / width μ p hH := by
  obtain ⟨K,hK,hw⟩ := tilt_width hμ hp₀ hI
  obtain ⟨ε,c,C,β,hε,hc,hC,hβ,hs⟩ := tilt_cost hμ hp₀ hI hα hB hc₀ hK
  refine ⟨ε,c,C,β,hε,hc,hC,hβ,?_⟩
  intro p hp b hb H hH hrec he hL x D hx hmid hD hd
  exact hs p hp b hb hH hrec he hL hD (hw b hb (hp₀.trans_le hp.1) hx hmid hH hd)

/-- The linear width constraint in the last paragraph of p. 77 implies
a uniform upper bound on the cost ratio, independent of L. -/
theorem tilt_cost_linear (hK : 0 < K) :
    ∃ ε C : ℝ, 0 < ε ∧ 1 ≤ C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ b ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
        IsRecord μ p hH α B → |p-b| ≤ ε → c₀ ≤ |p-b| * width μ p hH / costScale μ p hH →
        |p-b| * width μ b hH ≤ K * costScale μ b hH →
        costScale μ b hH ≤ C * costScale μ p hH := by
  obtain ⟨ε,c,C,β,hε,_,hC,hβ,hs⟩ := tilt_cost hμ hp₀ hI hα hB hc₀ hK
  refine ⟨ε,C,hε,hC,?_⟩
  intro p hp b hb H hH hrec he hL hw
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hH
  have ht := (hs p hp b hb hH hrec he hL (le_refl 1) (hw.trans
    (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (by positivity)) hK.le))).1
  rw [Real.one_rpow,mul_one] at ht
  exact (div_le_iff₀ hA).mp (ht.trans (mul_le_of_le_one_right (zero_le_one.trans hC)
    (Real.rpow_le_one_of_one_le_of_nonpos (le_add_of_nonneg_right (hc₀.le.trans hL))
      (neg_nonpos.mpr (tiltExponent_pos hα hβ.2).le))))

end LPP.Slab
