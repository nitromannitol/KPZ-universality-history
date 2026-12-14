module

public import LPP.Approximation.Shatter
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Tactic.Positivity

/-! # Polynomial size of the net in the absence of alternation, Lemma 7.7 -/

@[expose] public section
noncomputable section

namespace LPP.Approximation

variable {M N P : ℕ} {r : ℝ} {S : Finset (Fin (M+1) → ℝ)}
    {t : Fin (M+1) × Fin N → ℝ}

/-- No shattering of P+2 tests is possible. Sorted by cut, the two
alternating binary traces would violate the hypothesis. -/
theorem dimension_le (hr : 0 < r) (ht : ∀ f ∈ S, ∀ z, r ≤ |f z.1 - t z|)
    (halt : ∀ f ∈ S, ∀ g ∈ S, ∀ J : Fin (P+2) → Fin (M+1), StrictMono J →
      (∀ i, r ≤ |f (J i) - g (J i)|) →
      (∀ i : Fin (P+1), (f (J i.castSucc) - g (J i.castSucc)) *
        (f (J i.succ) - g (J i.succ)) < 0) → False) :
    (S.image (code t)).vcDim ≤ P+1 := by
  apply Finset.sup_le
  intro U hu
  have h := Finset.mem_shatterer.mp hu
  by_contra! hlt
  obtain ⟨V,hv,hv'⟩ := Finset.exists_subset_card_eq (show P+2 ≤ U.card by omega)
  have hh := Finset.Shatters.mono_right hv h
  let L := V.image Prod.fst
  have he : L.card = P+2 := (Finset.card_image_of_injOn (distinct_cuts hh)).trans hv'
  let J := L.orderEmbOfFin he
  have hJ : StrictMono (J : Fin (P+2) → Fin (M+1)) := J.strictMono
  choose z hz hz' using fun i => Finset.mem_image.mp (L.orderEmbOfFin_mem he i)
  have hinj : Function.Injective z := by
    intro i j hij
    apply hJ.injective
    exact (hz' i).symm.trans ((congrArg Prod.fst hij).trans (hz' j))
  obtain ⟨f,hf,g,hg,hd,hs⟩ := opposite hr ht hh hz hinj
  apply halt f hf g hg J hJ
  · intro i
    simpa only [J,hz'] using hd i
  intro i
  simpa only [J,hz'] using hs i


/-- A convenient monomial upper bound for the Sauer–Shelah sum. -/
theorem code_count (hN : 0 < N) (hinj : Set.InjOn (code t) ↑S)
    (hd : (S.image (code t)).vcDim ≤ P+1) :
    S.card ≤ (P+2)*((M+1)*N)^(P+1) := by
  let A := S.image (code t)
  have h := A.card_le_card_shatterer.trans Finset.card_shatterer_le_sum_vcDim
  rw [show A.card = S.card from Finset.card_image_of_injOn hinj] at h
  simp only [Fintype.card_prod,Fintype.card_fin] at h
  refine h.trans ((Finset.sum_le_card_nsmul _ _ (((M+1)*N)^(P+1)) ?_).trans ?_)
  · intro i hi
    exact (Nat.choose_le_pow _ _).trans (Nat.pow_le_pow_right (by positivity)
      ((Finset.mem_Iic.mp hi).trans hd))
  rw [Nat.card_Iic,smul_eq_mul]
  exact Nat.mul_le_mul_right _ (Nat.succ_le_succ hd)

end LPP.Approximation
