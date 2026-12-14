module

public import LPP.Reward.Proposition
public import LPP.Routes.Control
public import LPP.Routes.Length
public import LPP.Targets.Setup
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # A common reward interval for all permitted connection counts -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.RouteScale
open Reward Slab Layer Routes Priced BlockDensity Shape LowerTail Contact Directional

def Fresh (p : Plan) (U : Set Site) : Prop :=
  (∀ j ≤ p.N, region p.v p.W p.α {p.rewardOrigin (-1) j,p.rewardOrigin 1 j} ∩
    layers (p.start j) (p.stop j) ⊆ U) ∧
  ∀ j < p.N, ∀ σ : ℝ, |σ| = 1 →
    (p.side σ j).sites (p.stop j) (p.start (j+1)) ⊆ U

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ α B₀ L a F₀ R D Y m ε k γ A d q v W β : ℝ}

private theorem success_mono {s t : ℤ} {γ' κ' c y y' : ℝ}
    (hg : γ ≤ γ') (hk : k ≤ κ') :
    success s t d q A v c W y y' a β γ R F₀ Y k ⊆
      success s t d q A v c W y y' a β γ' R F₀ Y κ' := by
  rintro ω ⟨⟨ho,he⟩,hb,hl⟩
  refine ⟨⟨?_,he⟩,hb,hl.trans hk⟩
  intro i j π hi hj hu
  exact (ho i j π hi hj hu).trans (add_le_add (sub_le_sub hg le_rfl)
    (mul_le_mul_of_nonneg_right hg (abs_nonneg _)))

theorem tested_mono {t : ℤ} {γ' κ' : ℝ}
    (h : Tested μ t d q A v W a β γ R F₀ Y k L ε m) (hg : γ ≤ γ') (hk : k ≤ κ') :
    Tested μ t d q A v W a β γ' R F₀ Y κ' L ε m := by
  intro s c z z' hz hz' hsep y y' U hu
  obtain ⟨G,hG,hG',hs⟩ := h s c z z' hz hz' hsep U hu
  refine ⟨G,hG,hG',?_⟩
  intro ω hω η hη
  exact (hs ω hω η hη).trans (measureReal_mono
    (fun _ hζ => ⟨success_mono hg hk hζ.1,success_mono hg hk hζ.2⟩))

/-- D is an upper bound on the number of connections.  Choosing the
tightest tolerances at D permits choosing M before the actual count. -/
theorem uniform_rewards (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B₀)
    (hL : 0 ≤ L) (ha : a ∈ Ioo (0:ℝ) (1/8))
    (hF₀ : 2 ≤ F₀) (hR : 2 ≤ R) (hD : 1 ≤ D)
    (he : 0 < ε) {S : ℝ} (hS : 1 ≤ S) :
    ∃ Q : ℝ, 0 < Q ∧ ∀ᶠ M : ℝ in atTop, 2 ≤ M ∧
      ∃ (m : ℝ) (T₀ : ℤ), 0 < m ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B₀ →
      ∃ t : ℤ, 0 < t ∧ 4*S*(D+1)*t ≤ (T:ℝ) ∧
      ∃ β ∈ Ioc (0:ℝ) (a/4), ∀ N : ℝ, 1 ≤ N → N ≤ D →
        Tested μ t (Shape.slope μ p) (price μ p) (costScale μ p hT) (fraction (ρ μ p))
          (width μ p hT) a β (N^(-3:ℝ)) R F₀ (Q*(2+Real.log M)^2)
          (1/(N+1)) L (ε/(2*(D+1))) m := by
  have hd := zero_lt_one.trans_le hD
  have hS' := zero_lt_one.trans_le hS
  have hg : D^(-3:ℝ) ∈ Ioc (0:ℝ) 1 :=
    ⟨by positivity,Real.rpow_le_one_of_one_le_of_nonpos hD (by norm_num)⟩
  have hk : 1/(D+1) ∈ Ioc (0:ℝ) 1 :=
    ⟨by positivity,div_le_one_of_le₀ (by linarith only [hd]) (by positivity)⟩
  obtain ⟨_,_,η,U,Q,_,_,hη,_,hQ,h⟩ :=
    lemma_8_1 hμ hp₀ hI hα hB hL ha hF₀ hR hk hg (by positivity : 0 < ε/(2*(D+1)))
  have hl : Tendsto (fun M : ℝ => 4*S*(D+1)*(U*F₀*M^(-η))) atTop (𝓝 0) := by
    simpa only [mul_zero] using ((tendsto_rpow_neg_atTop hη.1).const_mul
      (U*F₀)).const_mul (4*S*(D+1))
  refine ⟨Q,hQ,?_⟩
  filter_upwards [h,hl.eventually_lt_const zero_lt_one] with M hm hM
  obtain ⟨h₁,m,T₀,h₂,h₃,ht⟩ := hm
  refine ⟨h₁,m,T₀,h₂,h₃,?_⟩
  intro p hp T hT hlarge hr
  obtain ⟨H,hH,_,_,_,ht₀,_,hτ,β,hβ,hgood⟩ := ht p hp hT hlarge hr
  refine ⟨_,ht₀,?_,β,hβ,?_⟩
  · have h₄ := (mul_le_mul_of_nonneg_left hτ
      (by positivity : 0 ≤ 4*S*(D+1))).trans hM.le
    rw [← mul_div_assoc,div_le_one (Int.cast_pos.mpr hT)] at h₄
    exact h₄
  · intro N hN hle
    have hn := zero_lt_one.trans_le hN
    exact tested_mono hgood (Real.rpow_le_rpow_of_nonpos hn hle (by norm_num))
      (div_le_div_of_nonneg_left zero_le_one (by positivity) (add_le_add hle le_rfl))

end LPP.RouteScale
