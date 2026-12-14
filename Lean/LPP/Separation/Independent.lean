module

public import LPP.Separation.UniformNet
public import LPP.Approximation.PathNet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Separation in independent arrays, Lemma 7.7 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Approximation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation CloseLists ApproxScale
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B D δ : ℝ}

/-- Uniform joint limit as the record height increases and both tolerances
decrease. The second path only has a lower bound on its total score. -/
theorem lemma_7_7 (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) (hδ : 0 < δ) :
    ∃ (ε₀ δ₀ : ℝ) (T₀ : ℤ), ε₀ ∈ Ioc (0:ℝ) 1 ∧ δ₀ ∈ Ioc (0:ℝ) 1 ∧ 0 < T₀ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
    ∀ (c : ℝ) {ε ζ : ℝ}, ε ≤ ε₀ → ζ ≤ δ₀ →
      ((iid μ).prod (iid μ)).real (closeHit T (Shape.slope μ p) (price μ p) (costScale μ p hT)
        (fraction (ρ μ p)) c (width μ p hT) D ε ζ) ≤ δ := by
  have hd : 0 < δ/3 := by positivity
  obtain ⟨ξ,_,hreg⟩ := regularity hμ hp₀ hI hα hB
  obtain ⟨L,hL,hl⟩ := hreg hD hd
  obtain ⟨θ,_,halt⟩ := lemma_7_6 hμ hp₀ hI hα hB
  obtain ⟨P,hP⟩ := exists_nat_gt (2/θ)
  obtain ⟨a,ha,hsel⟩ := select_for_lists hμ hp₀ hI hα hB hD
  obtain ⟨C,hC,hc⟩ := uniform_margin (zero_lt_one.trans_le hL) ha.1 P
  obtain ⟨R,T₁,hR,hT₁,hs⟩ := hsel C (2*(P+1)) hC hd
  obtain ⟨r,hr,hnet⟩ := hc R
  have hr₁ : 1 ≤ R := by linarith only [hR]
  have hr₀ := zero_lt_one.trans_le hr₁
  obtain ⟨ε₀,T₂,hε₀,_,hu⟩ := halt hP hD (show 0 < 1/R by positivity) hr hd
  refine ⟨ε₀,a/R,max T₁ T₂,hε₀,⟨div_pos ha.1 hr₀,(div_le_self ha.1.le hr₁).trans ha.2⟩,
    lt_max_of_lt_left hT₁,?_⟩
  intro p hp T hT ht hrec c ε ζ he hz
  obtain ⟨H,M,hH,hM,hMR,hT',hm,hf⟩ := hs p hp hT ((le_max_left ..).trans ht) hrec
  have hU := cuts_spaced hH hm hr₀ hT'
  have h₁ := hl p hp hT hrec c
  have h₂ := hu p hp hT ((le_max_right ..).trans ht) hrec c _ hU he
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hz' := hz.trans (div_le_div_of_nonneg_left ha.1.le (Nat.cast_pos.mpr hM) hMR)
  refine le_trans ?_ (show δ/3+δ/3+δ/3 ≤ δ by linarith)
  refine le_trans ?_ (add_le_add_left ((measureReal_union_le _ _).trans (add_le_add h₁ h₂)) (δ/3))
  refine closeHit_net_le μ hW hH hm hz' hd.le ?_ (hf c)
  intro ω hx
  simp only [mem_union,mem_ofPred,not_or,not_not] at hx
  exact path_net hT hW hA hH hm hx.1 (by linarith only [he,hε₀.2])
    hx.2 (hnet M hM hMR)

end LPP.Approximation
