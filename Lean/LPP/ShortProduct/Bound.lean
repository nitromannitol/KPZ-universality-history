module

public import LPP.ShortProduct.Local
import Mathlib.Tactic.Positivity

/-! # The union bound for at least half the disjoint intervals, p. 101 -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.ShortProduct
open BlockDensity ShortSegments Deficit

variable {M : ℕ} {H : ℤ} {e d q F v u R ε δ : ℝ}

theorem short_bound (μ : Measure ℝ) [IsProbabilityMeasure μ] (hH : 0 < H)
    (he : 0 < e) (he' : e ≤ 1) (y : Fin M → ℝ)
    (h : ∀ i : Fin M, ((iid μ).prod (iid μ)).real
      (shortHit (cutTime 0 H i.val) H d q F v (y i) u R ε δ) ≤ e^2) :
    ((iid μ).prod (iid μ)).real {w | ∃ S : Finset (Fin M), M ≤ 2*S.card ∧
      ∀ i ∈ S, w ∈ shortHit (cutTime 0 H i.val) H d q F v (y i) u R ε δ} ≤ (2*e)^M := by
  let ξ := (iid μ).prod (iid μ)
  let E (i : Fin M) := shortHit (cutTime 0 H i.val) H d q F v (y i) u R ε δ
  let G (S : Finset (Fin M)) := {w | M ≤ 2*S.card ∧ ∀ i ∈ S, w ∈ E i}
  have hg (S : Finset (Fin M)) : ξ.real (G S) ≤ e^M := by
    by_cases hs : M ≤ 2*S.card
    · have hsub : G S ⊆ {w | ∀ i ∈ S, w ∈ E i} := fun _ h' => h'.2
      refine (measureReal_mono hsub (measure_ne_top _ _)).trans ?_
      unfold ξ
      rw [band_product μ hH (E := E) (fun _ => measurableSet_shortHit ..)
        (fun i => reads_shortHit (cutTime 0 H i.val) H d q F v (y i) u R ε δ) S]
      refine (Finset.prod_le_prod₀ (fun _ _ => measureReal_nonneg) (fun i _ => h i)).trans ?_
      rw [Finset.prod_const,← pow_mul]
      exact pow_le_pow_of_le_one he.le he' hs
    have hG : G S = ∅ := by ext w; simp [G,hs]
    rw [hG,measureReal_empty]
    positivity
  refine le_trans ?_ (((measureReal_biUnion_finset_le Finset.univ G (μ := ξ)).trans
    (Finset.sum_le_card_nsmul _ _ (e^M) (fun S _ => hg S))).trans ?_)
  · apply measureReal_mono _ (measure_ne_top _ _)
    rintro w ⟨S,hs,h'⟩
    exact Set.mem_iUnion₂.mpr ⟨S,Finset.mem_univ _,hs,h'⟩
  simp only [Finset.card_univ,Fintype.card_finset,Fintype.card_fin,nsmul_eq_mul,
    Nat.cast_pow,Nat.cast_ofNat,mul_pow,le_refl]

end LPP.ShortProduct
