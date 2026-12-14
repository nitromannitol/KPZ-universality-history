module

public import LPP.RouteScale.Reward
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # One short height and core for every reward test, p. 129 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open Layer Priced BlockDensity Shape LowerTail Contact Directional RewardTubes Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B γ z σ b₀ C B₀ Dmax L ε : ℝ} {T : ℤ} {hT : 0 < T}

variable {a β τ' F₀ D m : ℝ}

theorem tested_weaken {t : ℤ} {d q A v W Y κ γ' κ' ε' : ℝ}
    (hg : γ ≤ γ') (hk : κ ≤ κ') (hl : 1 ≤ L) (he : ε ≤ ε')
    (h : Reward.Tested μ t d q A v W a β γ 2 F₀ Y κ L ε m) :
    Reward.Tested μ t d q A v W a β γ' 2 F₀ Y κ' 1 ε' m := by
  intro s c x x' hx hx' hs y y' U hu
  obtain ⟨G,hG,hG',hj⟩ := RouteScale.tested_mono h hg hk s c x x'
    (hx.trans hl) (hx'.trans hl) hs U hu
  exact ⟨G,hG,hG'.trans he,hj⟩

/-- Select M only after the uniform upper bound D on the number of links.
The prefix keeps its own tolerance γ. The suffix tolerance is N⁻³. -/
theorem shared_rewards (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hL : 1 ≤ L) (ha : a ∈ Ioo (0:ℝ) (1/8)) (hF₀ : 2 ≤ F₀)
    (hD : 1 ≤ D) (hγ : 0 < γ) (he : 0 < ε) :
    ∃ (Y m : ℝ) (T₀ : ℤ), 0 < m ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ t : ℤ, 0 < t ∧ 4*64*(D+1)*t ≤ (T:ℝ) ∧
      ∃ β ∈ Ioc (0:ℝ) (a/4),
        let d := Shape.slope μ p
        let q := price μ p
        let A := costScale μ p hT
        let v := fraction (ρ μ p)
        let W := (width μ p hT:ℝ)
        Reward.Tested μ t d q A v W a β γ 2 F₀ Y 1 1 ε m ∧
        ∀ N : ℝ, 1 ≤ N → N ≤ D →
          Reward.Tested μ t d q A v W a β (N^(-3:ℝ)) 2 F₀ Y
            (1/(N+1)) L (ε/(2*(D+1))) m := by
  have hd := zero_lt_one.trans_le hD
  have hg : min γ (D^(-3:ℝ)) ∈ Ioc (0:ℝ) 1 :=
    ⟨by positivity,(min_le_right ..).trans (Real.rpow_le_one_of_one_le_of_nonpos hD (by norm_num))⟩
  have hk : 1/(D+1) ∈ Ioc (0:ℝ) 1 :=
    ⟨by positivity,div_le_one_of_le₀ (by linarith only [hd]) (by positivity)⟩
  obtain ⟨_,_,η,U,Q,_,_,hη,_,_,h⟩ :=
    Reward.lemma_8_1 hμ hp₀ hI hα hB (zero_le_one.trans hL) ha hF₀ le_rfl hk hg
      (by positivity : 0 < ε/(2*(D+1)))
  have hl : Tendsto (fun M : ℝ => 4*64*(D+1)*(U*F₀*M^(-η))) atTop (𝓝 0) := by
    simpa only [mul_zero] using ((tendsto_rpow_neg_atTop hη.1).const_mul
      (U*F₀)).const_mul (4*64*(D+1))
  obtain ⟨M,⟨_,m,T₀,hm,hT₀,ht⟩,hM⟩ := (h.and (hl.eventually_lt_const zero_lt_one)).exists
  refine ⟨Q*(2+Real.log M)^2,m,T₀,hm,hT₀,?_⟩
  intro p hp T hT hlarge hr
  obtain ⟨H,hH,_,_,_,ht₀,_,hτ,β,hβ,hgood⟩ := ht p hp hT hlarge hr
  refine ⟨_,ht₀,?_,β,hβ,?_,?_⟩
  · have h₄ := (mul_le_mul_of_nonneg_left hτ
      (by positivity : 0 ≤ 4*64*(D+1))).trans hM.le
    rw [← mul_div_assoc,div_le_one (Int.cast_pos.mpr hT)] at h₄
    exact h₄
  · exact tested_weaken (min_le_left ..) hk.2 hL
      (div_le_self he.le (by linarith only [hD])) hgood
  · intro N hN hle
    have hn := zero_lt_one.trans_le hN
    exact RouteScale.tested_mono hgood
      ((min_le_right ..).trans (Real.rpow_le_rpow_of_nonpos hn hle (by norm_num)))
      (div_le_div_of_nonneg_left zero_le_one (by positivity) (add_le_add hle le_rfl))

end LPP.PlanChoice
