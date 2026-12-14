module

public import LPP.SelectedScales.Choice
public import LPP.Reward.Tested
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # High scores in one or two prescribed tubes, Lemma 8.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes RewardScale SelectedScales
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B D r F₀ R κ γ ρ₀ : ℝ}

/-- Lemma 8.1 simultaneously in the choice of the shorter record.
The test itself can depend on the short height, the error and success
bounds cannot. Here t and β retain the actual duration and core radius. -/
theorem lemma_8_1_of_short (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 0 ≤ D)
    (hr : r ∈ Ioo (0:ℝ) (1/8)) (hF₀ : 2 ≤ F₀) (hR : 2 ≤ R)
    (hκ : κ ∈ Ioc (0:ℝ) 1) (hγ : γ ∈ Ioc (0:ℝ) 1) (hρ : 0 < ρ₀)
    {P : ℝ} (hP : 0 < P) :
    ∃ B' η L Q : ℝ, 1 ≤ B' ∧ η ∈ Ioo (0:ℝ) 1 ∧ 0 < L ∧ 0 < Q ∧
    ∀ᶠ M : ℝ in atTop, 2 ≤ M ∧ ∃ (m : ℝ) (T₀ : ℤ), 0 < m ∧ 0 < T₀ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
    ∀ {H : ℤ} (hH : 0 < H), Short μ p hT α P M hH → IsRecord μ p hH (α/2) B' ∧
      let A := costScale μ p hT
      let F := costScale μ p hH
      let W := (width μ p hT:ℝ)
      let t := τ F₀ A F H
      0 < t ∧ t ≤ T ∧ (t:ℝ)/T ≤ L*F₀*M^(-η) ∧
      ∃ β ∈ Ioc (0:ℝ) (r/4),
        Tested μ t (Shape.slope μ p) (price μ p) A (fraction (ρ μ p)) W
          r β γ R F₀ (Q*(2+Real.log M)^2) κ D ρ₀ m := by
  obtain ⟨B',η,L,hB',hη,hL,hsel⟩ := choice_for_short hμ hp₀ hI hα hB hP
  have ha : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨C₀,g,H₀,hC₀,hg,hH₀,hcore⟩ := core_lower hμ hp₀ hI ha hB'
  obtain ⟨θ,d,K,N,hθ,hd,hK,hN,hout⟩ := outside_tail hμ hp₀ hI hα hB
  obtain ⟨Q,hQ,hm⟩ := hsel hF₀ hR hr.1 hκ.1 hγ
    (show 2 ≤ D+2 by linarith only [hD]) hg hρ (zero_lt_one.trans_le hC₀) hN hK hθ hd
  refine ⟨B',η,L,Q,hB',hη,hL,hQ,?_⟩
  filter_upwards [hm] with M hM
  obtain ⟨hM,z,δ,hz,hδ,hfail,hh⟩ := hM
  obtain ⟨m,hpos,hchance⟩ := uniform_chance hg (Q*(2+Real.log M)^2) κ (L*F₀*M^P)
  obtain ⟨T₀,hT₀,ht⟩ := hh H₀ hH₀
  refine ⟨hM,m,T₀,hpos,hT₀,?_⟩
  intro p hp T hT hlarge hrec H hH hshort
  obtain ⟨E,b,h₀,hh',_,hj,_,hτ,ht₁,ht₂,hβ,hb,hs⟩ := ht p hp hT hlarge hrec hH hshort
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hT
  have hF := costScale_pos hμ hp' hH
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hw : 1 ≤ (width μ p hH:ℝ) := by
    exact_mod_cast (show 1 ≤ width μ p hH from widthAt_pos hμ hp' le_rfl)
  have hW' := zero_lt_one.trans_le hw
  have hC := zero_lt_one.trans_le hC₀
  refine ⟨hh',ht₁,ht₂,hτ,C₀*(width μ p hH:ℝ)/width μ p hT,⟨by positivity,hβ⟩,?_⟩
  have hpen := hb.penalty
  rw [inv_div] at hpen
  have hcomp := hb.compare
  refine tested_of_bounds hH hA hF (by linarith only [hF₀]) hW hr.1
    (by linarith only [hr.2]) hβ (rounding_small hC₀ hw hW hβ)
    hγ.1 (by linarith only [hR]) (by positivity) hκ.1
    (E:=E) (B:=b) (δ:=δ)
    ⟨hb.nonneg,hb.coeff,hb.upper,hb.bounded,hb.slope,hb.exit⟩ hg hδ.1
    (by simpa only [binShare,bins,Nat.cast_add,Nat.cast_one] using hcomp)
    hb.exterior (hchance _ hj) (fun t y => hcore p hp hH h₀ hh' t y _ hW) hs ?_
  intro s c V
  exact (hout p hp hT hrec s _ c γ R z hz hγ.1 ht₁ ht₂ hb.outside hpen V).trans hfail

end LPP.Reward
