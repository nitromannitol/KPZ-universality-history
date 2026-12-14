module

public import LPP.Alternation.Union
public import LPP.Alternation.Accuracy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Alternation at prescribed cuts, Lemma 7.6 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Alternation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity LocalKernel
open scoped Classical


open Comparison
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The exponent comes from the simultaneous spatial estimate. The
tolerance and height threshold work for every deterministic set of
cuts with the prescribed minimum spacing. -/
theorem lemma_7_6 (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ : ℝ, θ ∈ Ioc (0:ℝ) 1 ∧ ∀ {P : ℕ}, 2/θ < P →
      ∀ {D b r δ : ℝ}, 1 ≤ D → 0 < b → 0 < r → 0 < δ →
      ∃ (ε₀ : ℝ) (T₀ : ℤ), ε₀ ∈ Ioc (0:ℝ) 1 ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ (c : ℝ) (U : Finset ℤ), Spaced U T b → ∀ {ε : ℝ}, ε ≤ ε₀ →
      (iid μ).real (alternating (Shape.slope μ p) (price μ p) (costScale μ p hT)
        (fraction (ρ μ p)) c (width μ p hT) D r ε T U P) ≤ δ := by
  obtain ⟨θ,hθ,h₁⟩ := endpoint_control hμ hp₀ hI hα hB
  obtain ⟨ξ,hξ,h₂⟩ := regularity hμ hp₀ hI hα hB
  refine ⟨θ,hθ,?_⟩
  intro P hP D b r δ hD hb hr hδ
  have hδ' : 0 < δ/3 := by positivity
  obtain ⟨X,hX,hx⟩ := h₁ hD hδ'
  obtain ⟨M,hM,hm⟩ := h₂ hD hδ'
  obtain ⟨R,T₁,hR,hT₁,hn⟩ := mark_length hb hM hr hξ
  obtain ⟨G,hG⟩ := fixed_grid (zero_lt_one.trans_le hM) (show 0 < r/100 by positivity)
  obtain ⟨C,T₂,hC,_,hc⟩ := comparisons hμ hp₀ hI hα hB hR hr
  have hd := zero_lt_one.trans_le hD
  obtain ⟨N,ε₀,hN,hε,he,hbound⟩ := choose_accuracy hd hX hθ.1 hP (countBound b G P) C hδ'
  refine ⟨ε₀,max T₁ T₂,hε,lt_max_of_lt_left hT₁,?_⟩
  intro p hp T hT ht hrec c U hU ε hε'
  obtain ⟨n,hn₀,hl,hu,hsize⟩ := hn T ((le_max_left ..).trans ht)
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  obtain ⟨Z,hZ,hz⟩ := endpoint_blocks (fraction (ρ μ p)) c T hW hd hN
  have hts := tests_le (μ:=μ) (n:=n) (G:=G) (R:=R) (P:=P) (r:=r) (ε:=ε₀)
    (d:=Shape.slope μ p) (q:=price μ p) (A:=costScale μ p hT)
    (v:=fraction (ρ μ p)) (c:=c) (W:=width μ p hT)
    hT hb hU hZ (show 0 ≤ (C*ε₀)^P by exact pow_nonneg (mul_nonneg hC.le hε.1.le) _)
    (fun m e Y => by
      simpa only [Fintype.card_fin] using
        hc p hp hT ((le_max_right ..).trans ht) hrec m e.1 e.2 Y c hε.1.le)
  refine le_trans ?_ (show δ/3+δ/3+δ/3 ≤ δ by linarith)
  refine le_trans ?_ ((measureReal_union_le _ _).trans
    (add_le_add ((measureReal_union_le _ _).trans
      (add_le_add (hm p hp hT hrec c) (hx p hp hT hrec c))) (hts.trans hbound)))
  refine measureReal_mono ?_
  intro ω hω
  by_cases hbad : ¬ Regular ω (Shape.slope μ p) (price μ p) (costScale μ p hT)
      (fraction (ρ μ p)) c (width μ p hT) D M ξ T ∨ ¬ UniformPairs μ p hT 0 c (D+1) θ X ω
  · exact Or.inl hbad
  push Not at hbad
  right
  simp only [tests,mem_iUnion,mem_ofPred]
  obtain ⟨Y,hy,m,hj,hk⟩ := force_comparisons hA hW hD hr ⟨hε.1.le,hε.2⟩ hθ.1 hξ hX.le (zero_le_one.trans hM)
    hU hn₀ hl hu hsize he hG hz hbad.1 hbad.2 (alternating_mono hA.le hε' hω)
  exact ⟨Y,hy,m,hj,hk⟩

end LPP.Alternation
