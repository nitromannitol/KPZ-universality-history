module

public import LPP.Separation.Reduction
public import LPP.ApproxScale.Short
public import LPP.ApproxScale.ShortBK
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Separation under two lower bounds, Lemma 7.8 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Separation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation CloseLists ShortSegments
open scoped Classical


open ApproxScale Variation
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B D γ : ℝ}

/-- The same tolerances work in independent arrays and for vertex-disjoint
paths in one array. No upper bound on the score deficit is assumed. -/
theorem lemma_7_8 (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) (hg : 0 < γ) :
    ∃ (δ : ℝ) (T₀ : ℤ), δ ∈ Ioc (0:ℝ) 1 ∧ 0 < T₀ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
    ∀ (c : ℝ) {ζ : ℝ}, ζ ≤ δ →
      ((iid μ).prod (iid μ)).real (pairHit T (Shape.slope μ p) (price μ p) (costScale μ p hT)
        (fraction (ρ μ p)) c (width μ p hT) D ζ) ≤ γ ∧
      (iid μ).real (disjointHit T (Shape.slope μ p) (price μ p) (costScale μ p hT)
        (fraction (ρ μ p)) c (width μ p hT) D ζ) ≤ γ := by
  have hg' : 0 < γ/4 := by positivity
  obtain ⟨θ,_,hpairs⟩ := endpoint_control hμ hp₀ hI hα hB
  obtain ⟨X,hX,hx⟩ := hpairs hD hg'
  obtain ⟨B',K,hB',hK,ht⟩ := select_short hμ hp₀ hI hα hB
  obtain ⟨L,C,hL,hC,hv⟩ := variation_bound hμ hp₀ hI hD hK
  let e := Real.exp (-C-1)/2
  have he : 0 < e := by unfold e; positivity
  have he' : e ≤ 1 := by
    have h := Real.exp_le_one_iff.mpr (show -C-1 ≤ 0 by linarith)
    unfold e
    linarith only [h]
  have hec : 2*e ≤ Real.exp (-C-1) := by unfold e; linarith
  have ha : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨ε,δ,H₀,hε,hδ,hH₀,hs⟩ := short_small hμ hp₀ hI ha hB'
    (show 1 ≤ 8*L+3 by linarith only [hL]) (show 0 < e^2 by positivity)
  obtain ⟨z,hz,T₀,hT₀,hsel⟩ := ht (X+D) ε δ (γ/4) (by linarith only [hD,hX])
    hε.1 hδ.1 hg' H₀ hH₀
  refine ⟨min z 1, T₀,⟨lt_min hz zero_lt_one,min_le_right ..⟩,hT₀,?_⟩
  intro p hp T hT hlarge hrec c ζ hζ
  obtain ⟨H,hH,M,hl,hrec',hm,h₁,h₂,hA',hW',hb,hd,hg''⟩ := hsel p hp hT hlarge hrec
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hT
  have hF := costScale_pos hμ hp' hH
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hu : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  obtain ⟨Z,hZ,hj,hb'⟩ := hv p hp hH T M hm h₁ h₂ _ _ c hA hW hA' hW'
  have hδ' := (mul_le_mul_of_nonneg_right (hζ.trans (min_le_left ..)) hW.le).trans hd
  have hr := pair_reduction (c:=c) hD hW hu hF hH h₁ (zero_lt_one.trans_le hL)
    hε.1 hδ.2 hδ' hb he he' hec hZ hj (hs p hp hH hl hrec') θ
  have hπ := hx p hp hT hrec c
  have hf := hr.trans ((add_le_add (add_le_add (add_le_add hπ hπ)
    (hb'.trans hg'')) hg'').trans (show γ/4+γ/4+γ/4+γ/4 ≤ γ by linarith))
  exact ⟨hf,(disjoint_le_pair μ T _ _ _ _ _ _ _ _).trans hf⟩

end LPP.Separation
