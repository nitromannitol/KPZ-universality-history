module

public import LPP.Growth.BoostMoment
public import LPP.Growth.BoostScore
public import LPP.Growth.SubaddMomentBasic
import Mathlib.Tactic.Linarith

/-! # Excluding a positive score by repeating the test in disjoint tubes, p. 70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {C u c : ℝ}

/-- A lower estimate for the free score at the original starting column
suffices. In particular this can be the negative part of any fixed
endpoint score. The copy count only depends on C, u, and c. -/
theorem originTube_bound_of_fallback (hC : 0 ≤ C) (hu : 0 < u) (hc : 0 < c) :
    ∃ J : ℕ, 0 < J ∧ ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ], ConditionB μ →
      ∀ {p : ℝ}, (∫ x, x ∂μ) < p → ∀ {h l : ℤ} (hh : 0 < h) (hl : 0 < l)
      (ρ : ℝ) {R A V : ℝ}, 0 ≤ R → 0 < A → V ≤ u*A/8 → costScale μ p hh ≤ V →
      J * (2*R+2) ≤ (widthAt μ p hh V : ℝ) →
      ∀ {X : (Site → ℝ) → ℝ}, MemLp X 2 (iid μ) →
      (∫ ω, X ω ^ 2 ∂iid μ) ≤ (C*A)^2 →
      (∀ᵐ ω ∂iid μ, -X ω ≤ freeScore p (price μ p) hl ω) →
      (iid μ).real (originTube l ρ R p (price μ p) (u*A/2)) < c := by
  obtain ⟨J,hJ,hcount⟩ := exists_boost_count hC hu hc
  refine ⟨J,hJ,?_⟩
  intro μ _ hμ p hp h l hh hl ρ R A V hR hA hV hv hw X hX hm hf
  obtain ⟨k,hk,hk'⟩ := boost_spacing hR hJ hw
  let E := originTube l ρ R p (price μ p) (u*A/2)
  let B := missTubes E k J
  let N := (J-1)*k
  have hB : MeasurableSet B := measurableSet_missTubes (measurableSet_originTube ..) k J
  have hb : (iid μ).real B = (1-(iid μ).real E)^J := missTubes_probability μ _ _ _ _ _ _ hk J
  have hi := integrable_freeStartMax hμ hp hl N
  have hs := boost_winning_start hμ hp hl ρ R (u*A/2) k J
  have he := (mean_with_fallback hi hB hX (mul_nonneg hC hA.le) hm hs
    (hf.mono fun ω hω => hω.trans (freeScore_le_freeStartMax_zero ..))).trans
    (freeStartMax_mean_le hμ hp hh hl hv hk')
  by_contra! h
  have ht := hcount ((iid μ).real E) ((iid μ).real B) h measureReal_le_one hb.le
  linarith only [mul_lt_mul_of_pos_right ht hA,he,hV]

/-- Version with an L² estimate on the loss at any specified endpoint. -/
theorem originTube_bound_of_endpoint (hC : 0 ≤ C) (hu : 0 < u) (hc : 0 < c) :
    ∃ J : ℕ, 0 < J ∧ ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ], ConditionB μ →
      ∀ {p : ℝ}, (∫ x, x ∂μ) < p → ∀ {h l : ℤ} (hh : 0 < h) (hl : 0 < l)
      (ρ : ℝ) {R A V : ℝ}, 0 ≤ R → 0 < A → V ≤ u*A/8 → costScale μ p hh ≤ V →
      J * (2*R+2) ≤ (widthAt μ p hh V : ℝ) →
      ∀ {j : ℤ} (hj : 0 ≤ j),
      MemLp (fun ω => (endpointValue ω p (price μ p) hl hj)⁻) 2 (iid μ) →
      (∫ ω, ((endpointValue ω p (price μ p) hl hj)⁻)^2 ∂iid μ) ≤ (C*A)^2 →
      (iid μ).real (originTube l ρ R p (price μ p) (u*A/2)) < c := by
  obtain ⟨J,hJ,h⟩ := originTube_bound_of_fallback hC hu hc
  refine ⟨J,hJ,?_⟩
  intro μ _ hμ p hp m l hh hl ρ R A V hR hA hV hv hw j hj hX hm
  refine h hμ hp hh hl ρ hR hA hV hv hw hX hm ?_
  filter_upwards [endpoint_le_free_ae (freeScore_spec hμ hp hl).1 hj] with ω hω
  exact (neg_le.mpr le_sup_left).trans hω

/-- The first moment of the free optimum controls the fallback by (3.5). -/
theorem originTube_bound (hC : 0 ≤ C) (hu : 0 < u) (hc : 0 < c) :
    ∃ J : ℕ, 0 < J ∧ ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ], ConditionB μ →
      ∀ {p : ℝ}, (∫ x, x ∂μ) < p → ∀ {h l : ℤ} (hh : 0 < h) (hl : 0 < l)
      (ρ : ℝ) {R A V : ℝ}, 0 ≤ R → 0 < A → V ≤ u*A/8 → costScale μ p hh ≤ V →
      J * (2*R+2) ≤ (widthAt μ p hh V : ℝ) → freeAbsMean μ p hl ≤ C*A →
      (iid μ).real (originTube l ρ R p (price μ p) (u*A/2)) < c := by
  obtain ⟨J,hJ,h⟩ := originTube_bound_of_fallback
    (mul_nonneg lossMomentConstant_nonneg hC) hu hc
  refine ⟨J,hJ,?_⟩
  intro μ _ hμ p hp m l hh hl ρ R A V hR hA hV hv hw hm
  obtain ⟨hi,hs⟩ := freeLoss_moment hμ hp hl
  refine h hμ hp hh hl ρ hR hA hV hv hw hi (hs.trans ?_) ?_
  · rw [mul_assoc]
    exact pow_le_pow_left₀ (mul_nonneg lossMomentConstant_nonneg (freeAbsMean_pos hμ hp hl).le)
      (mul_le_mul_of_nonneg_left hm lossMomentConstant_nonneg) 2
  · exact .of_forall fun _ => neg_le.mpr le_sup_left

end LPP.Growth
