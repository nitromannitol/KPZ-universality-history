module

public import LPP.Approximation.Margin
public import Mathlib.Combinatorics.SetFamily.Shatter
import Mathlib.Data.Finset.Sort
import Mathlib.Tactic.Linarith

/-! # Shattered threshold tests produce two alternating paths, p. 100 -/

@[expose] public section
noncomputable section

namespace LPP.Approximation

variable {I : Type*} [Fintype I] [DecidableEq I] {N P : ℕ}
    {S : Finset (I → ℝ)} {t : I × Fin N → ℝ} {U : Finset (I × Fin N)} {r : ℝ}

/-- Threshold tests at any one cut are nested. -/
theorem distinct_cuts (hu : (S.image (code t)).Shatters U) :
    Set.InjOn (Prod.fst : I × Fin N → I) ↑U := by
  have h {z w : I × Fin N} (hz : z ∈ U) (hw : w ∈ U) (he : z.1 = w.1)
      (hlt : t w ≤ t z) : z = w := by
    obtain ⟨A,hA,hA'⟩ := hu.exists_inter_eq_singleton hz
    obtain ⟨f,_,rfl⟩ := Finset.mem_image.mp hA
    have hf : t z < f z.1 := mem_code.mp
      ((Finset.mem_inter.mp (show z ∈ U ∩ code t f by rw [hA']; simp)).2)
    rw [he] at hf
    have hm : w ∈ U ∩ code t f := Finset.mem_inter.mpr ⟨hw,mem_code.mpr (hlt.trans_lt hf)⟩
    rw [hA'] at hm
    exact (Finset.mem_singleton.mp hm).symm
  intro z hz w hw hzw
  rcases le_total (t w) (t z) with hl|hl
  · exact h hz hw hzw hl
  exact (h hw hz hzw.symm hl).symm

theorem realize (hu : (S.image (code t)).Shatters U) {z : Fin (P+2) → I × Fin N}
    (hz : ∀ i, z i ∈ U) (hinj : Function.Injective z)
    (B : Fin (P+2) → Prop) :
    ∃ f ∈ S, ∀ i, t (z i) < f (z i).1 ↔ B i := by
  classical
  let L := (Finset.univ.filter B).image z
  have hl : L ⊆ U := Finset.image_subset_iff.mpr fun i _ => hz i
  obtain ⟨A,hA,hA'⟩ := hu hl
  obtain ⟨f,hf,rfl⟩ := Finset.mem_image.mp hA
  refine ⟨f,hf,fun i => ?_⟩
  have h : z i ∈ L ↔ B i := by simp [L,Finset.mem_image,hinj.eq_iff]
  rw [← h,← hA',Finset.mem_inter,mem_code,and_iff_right (hz i)]

omit [Fintype I] [DecidableEq I] in
theorem margin_diff {f g : I → ℝ} {z : I × Fin N}
    (ht : ∀ f ∈ S, ∀ z, r ≤ |f z.1 - t z|)
    (hf : f ∈ S)
    (hf' : t z < f z.1) (hg' : ¬ t z < g z.1) : r ≤ f z.1 - g z.1 := by
  have h := ht _ hf z
  rw [abs_of_pos (sub_pos.mpr hf')] at h
  linarith only [h,hg']


theorem opposite (hr : 0 < r)
    (ht : ∀ f ∈ S, ∀ z, r ≤ |f z.1 - t z|)
    (hu : (S.image (code t)).Shatters U) {z : Fin (P+2) → I × Fin N}
    (hz : ∀ i, z i ∈ U) (hinj : Function.Injective z) :
    ∃ f ∈ S, ∃ g ∈ S, (∀ i, r ≤ |f (z i).1 - g (z i).1|) ∧
      ∀ i : Fin (P+1), (f (z i.castSucc).1 - g (z i.castSucc).1) *
        (f (z i.succ).1 - g (z i.succ).1) < 0 := by
  obtain ⟨f,hf,hf'⟩ := realize hu hz hinj (fun i => i.val%2 = 0)
  obtain ⟨g,hg,hg'⟩ := realize hu hz hinj (fun i => i.val%2 ≠ 0)
  have h₁ (i : Fin (P+2)) (he : i.val%2 = 0) : r ≤ f (z i).1 - g (z i).1 :=
    margin_diff ht hf ((hf' i).mpr he) (fun h => (hg' i).mp h he)
  have h₂ (i : Fin (P+2)) (he : i.val%2 ≠ 0) : r ≤ g (z i).1 - f (z i).1 :=
    margin_diff ht hg ((hg' i).mpr he) (fun h => he ((hf' i).mp h))
  refine ⟨f,hf,g,hg,?_,?_⟩
  · intro i
    by_cases he : i.val%2 = 0
    · exact (h₁ i he).trans (le_abs_self _)
    rw [abs_sub_comm]
    exact (h₂ i he).trans (le_abs_self _)
  intro i
  by_cases he : i.val%2 = 0
  · refine mul_neg_of_pos_of_neg (hr.trans_le (h₁ _ he)) (sub_neg.mpr (sub_pos.mp ?_))
    exact hr.trans_le (h₂ _ (by simp only [Fin.val_succ]; omega))
  refine mul_neg_of_neg_of_pos (sub_neg.mpr (sub_pos.mp (hr.trans_le (h₂ _ he)))) ?_
  exact hr.trans_le (h₁ _ (by simp only [Fin.val_succ]; omega))

end LPP.Approximation
