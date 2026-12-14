module

public import LPP.Slab.Nearby
public import LPP.Slab.ScalePower
import Mathlib.Tactic.Ring

/-! # Change of label at a prescribed width, Lemma 6.1 on p. 71 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

/-- In the nearby case compare the two heights directly at the label p.
Otherwise the distance of the labels pays for the full cost at b. -/
theorem Λ_nearby_of_doubling (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hd : Growth.RatioDoubling μ p₀ p₁) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ b ∈ Icc p₀ p₁, ∀ p ∈ Icc p₀ p₁, ∀ {r : ℝ}, 1 ≤ r →
      Λ μ b r ≤ C * (Λ μ p r + |p-b| * r) := by
  obtain ⟨ε,D,hε,hD,hn⟩ := nearby_labels hμ hp₀ hI
  obtain ⟨B,hB,hbnd⟩ := height_bounds hμ hp₀ hI
  obtain ⟨K,β,hK,hβ,hpow⟩ := width_comparison_of_doubling hμ hp₀ hI hd
  let X := max 1 (D*B)
  let C := max (4 * (K * X^β)) (B/ε)
  have hX : 1 ≤ X := le_max_left ..
  have hβ' : 0 ≤ β := le_trans (by norm_num : (0:ℝ) ≤ 1/2) hβ.1.le
  have hC : 1 ≤ C := (one_le_mul_of_one_le_of_one_le (show (1:ℝ) ≤ 4 by norm_num)
    (one_le_mul_of_one_le_of_one_le hK (Real.one_le_rpow hX hβ'))).trans (le_max_left ..)
  refine ⟨C,hC,?_⟩
  intro b hb p hp r hr
  have hr' := zero_le_one.trans hr
  have hΛ := (Λ_pos hμ (hp₀.trans_le hp.1) r).le
  have hf := mul_nonneg (abs_nonneg (p-b)) hr'
  have hm := height_pos μ b r
  have hw := (hbnd b hb r hr).2.2
  rcases le_or_gt (|p-b| * width μ b hm) (ε * costScale μ b hm) with h | h
  · obtain ⟨_,ha,ht,_⟩ := hn b hb p hp hm h
    have hpw : (width μ p hm : ℝ) ≤ X * width μ p (height_pos μ p r) := by
      refine (ht.trans (mul_le_mul_of_nonneg_left hw hD.le)).trans ?_
      rw [← mul_assoc]
      exact mul_le_mul (le_max_right ..) (le_width_height hμ (hp₀.trans_le hp.1) r)
        hr' (zero_le_one.trans hX)
    refine (ha.trans (mul_le_mul_of_nonneg_left (hpow p hp (height_pos μ p r) hm hX hpw)
      (by norm_num : (0:ℝ) ≤ 4))).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul (le_max_left ..) (le_add_of_nonneg_right hf) hΛ (zero_le_one.trans hC)
  · have hu := h.le.trans (mul_le_mul_of_nonneg_left hw (abs_nonneg _))
    refine le_trans (b := B/ε * (|p-b| * r)) ?_
      (mul_le_mul (le_max_right ..) (le_add_of_nonneg_left hΛ) hf (zero_le_one.trans hC))
    rw [div_mul_eq_mul_div, le_div_iff₀' hε, mul_left_comm B]
    exact hu

end LPP.Slab
