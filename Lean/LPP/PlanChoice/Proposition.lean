module

public import LPP.PlanChoice.Parameters
public import LPP.PlanChoice.Placement
public import LPP.LastRectangle.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # The common prefix and terminal plans at each record, p. 129 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open Layer Priced BlockDensity Shape LowerTail Contact Directional RewardTubes Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B γ z σ b₀ C B₀ Dmax L ε : ℝ} {T : ℤ} {hT : 0 < T}

/-- The radius condition from the final rectangle is imposed before the
reward duration is chosen. Neither the location of the cell nor its time
origin is used to choose the common parameters. -/
theorem choose_strong (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hz : z ∈ Ioo (0:ℝ) (1/4)) (hσ : 0 < σ) (hb : 0 < b₀) (hγ : 0 < γ)
    (hC : 2 ≤ C) (hB₀ : 0 ≤ B₀) (hD : 0 ≤ Dmax) (hL : 1 ≤ L) (he : 0 < ε) :
    ∃ (m δ r : ℝ) (T₀ : ℤ), 0 < m ∧ 0 < δ ∧ 0 < r ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ (τ sr : ℤ) (a β F₀ Y : ℝ), r*T ≤ (sr:ℝ) ∧ β ∈ Ioc (0:ℝ) (a/4) ∧
        ∀ f : InnerBox.Frame, Fits μ p hT f γ b₀ C Dmax L →
          Chosen μ (make f τ sr a β z C B₀ Dmax F₀ Y) σ L ε m δ := by
  obtain ⟨r,amax,T₁,hr,ha,hT₁,hrect⟩ :=
    LastRectangle.rectangle_choice hμ hp₀ hI hα hB hγ hz.1 he (budget C B₀ Dmax)
  obtain ⟨m,δ,T₂,hm,hδ,_,hpar⟩ := parameters hμ hp₀ hI hα hB hz hσ hb hγ
    (budget_gt hC hB₀ hD).le hD hL ha he
  refine ⟨m,δ,r,max T₁ T₂,hm,hδ,hr,hT₁.trans_le (le_max_left ..),?_⟩
  intro p hp T hT hlarge hrec
  obtain ⟨h₁,h₂⟩ := max_le_iff.mp hlarge
  obtain ⟨sr,hs,hs',hs₀,hrect'⟩ := hrect p hp hT h₁ hrec
  obtain ⟨τ,a,β,F₀,Y,h⟩ := hpar p hp hT h₂ hrec
  refine ⟨τ,sr,a,β,F₀,Y,hs',h.core,?_⟩
  intro f hf
  have hq := h.sized hf hs hs₀ hz hC hB₀
  obtain ⟨hfirst,hlast⟩ := hrect' _ hq rfl hf.time hf.speed hf.width hf.cost hf.slope
    hf.price hf.gamma le_rfl le_rfl h.narrow
  exact ⟨hq,h.small,h.rewards hf sr,hfirst,hlast,h.place hf hq⟩

theorem choose (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (hz : z ∈ Ioo (0:ℝ) (1/4)) (hσ : 0 < σ) (hb : 0 < b₀)
    (hγ : γ ∈ Ioc (0:ℝ) 1) (hC : 2 ≤ C) (hB₀ : 0 ≤ B₀)
    (hD : 0 ≤ Dmax) (hL : 1 ≤ L) (he : 0 < ε) :
    ∃ (m δ : ℝ) (T₀ : ℤ), 0 < m ∧ 0 < δ ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∃ (τ sr : ℤ) (a β F₀ Y : ℝ), ∀ f : InnerBox.Frame, Fits μ p hT f γ b₀ C Dmax L →
        Chosen μ (make f τ sr a β z C B₀ Dmax F₀ Y) σ L ε m δ := by
  obtain ⟨m,δ,_,T₀,hm,hδ,_,ht,h⟩ :=
    choose_strong hμ hp₀ hI hα hB hz hσ hb hγ.1 hC hB₀ hD hL he
  refine ⟨m,δ,T₀,hm,hδ,ht,?_⟩
  intro p hp T hT hlarge hrec
  obtain ⟨τ,sr,a,β,F₀,Y,_,_,h'⟩ := h p hp hT hlarge hrec
  exact ⟨τ,sr,a,β,F₀,Y,h'⟩

end LPP.PlanChoice
