module

public import LPP.ReportMartingale.Basic
import Mathlib.Tactic.Linarith

/-! # The one-sided exponential supermartingale on a spaced set of levels -/

@[expose] public section
noncomputable section
open Set MeasureTheory Real
open scoped Classical

namespace LPP.ReportMartingale

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {H : ℕ → MeasurableSpace Ω} {B E : ℕ → Set Ω} {M ℓ : ℕ}

/-- Integrate the exponential inequality backwards through the three
outcomes of the first report in S. This avoids conditional expectations
of products as well as measurability of any future *sum* at this report. -/
theorem Trials.spaced (h : Trials P H B E M ℓ) {S : Finset ℕ}
    (hs : ∀ i ∈ S, i < M)
    (hg : ∀ i ∈ S, ∀ j ∈ S, i < j → i+ℓ ≤ j)
    {F : Set Ω} (hf : ∀ i ∈ S, MeasurableSet[H i] F) (t : ℝ) :
    P.real (F ∩ {ω | t ≤ ∑ i ∈ S, score (B i) (E i) ω}) ≤ P.real F * exp (-t) := by
  induction S using Finset.strongInductionOn generalizing F t with
  | _ S ih =>
    rcases S.eq_empty_or_nonempty with he|hne
    · subst S
      simp only [Finset.sum_empty]
      by_cases ht : t ≤ 0
      · exact (measureReal_mono (inter_subset_left ..) (measure_ne_top _ _)).trans
          (le_mul_of_one_le_right measureReal_nonneg (one_le_exp_iff.mpr (neg_nonneg.mpr ht)))
      simp only [ht,Set.ofPred_false,inter_empty,measureReal_empty]
      exact mul_nonneg measureReal_nonneg (exp_pos _).le
    let i := S.min' hne
    have hi : i ∈ S := S.min'_mem hne
    let R := S.erase i
    let V (F : Set Ω) (t : ℝ) := F ∩ {ω | t ≤ ∑ j ∈ R, score (B j) (E j) ω}
    have ha : ∀ j ∈ R, MeasurableSet[H j] (B i) ∧ MeasurableSet[H j] (E i) := by
      intro j hj
      obtain ⟨hne,hj⟩ := Finset.mem_erase.mp hj
      exact h.later i (hs i hi) j (hs j hj)
        (hg i hi j hj (lt_of_le_of_ne (S.min'_le j hj) (Ne.symm hne)))
    have hb : ∀ j ∈ R, MeasurableSet[H j] F := fun j hj => hf j (Finset.mem_of_mem_erase hj)
    have hr {A : Set Ω} (hm : ∀ j ∈ R, MeasurableSet[H j] A) (x : ℝ) :
        P.real (V A x) ≤ P.real A * exp (-x) :=
      ih R (Finset.erase_ssubset hi) (fun j hj => hs j (Finset.mem_of_mem_erase hj))
        (fun j hj k hk => hg j (Finset.mem_of_mem_erase hj) k (Finset.mem_of_mem_erase hk)) hm x
    have he : F ∩ {ω | t ≤ ∑ j ∈ S, score (B j) (E j) ω} ⊆
        V (F ∩ B i ∩ E i) (t-log (3/2)) ∪ V ((F ∩ B i) \ E i) (t-(-log 2)) ∪
        V (F \ B i) t := by
      rintro ω ⟨hw,ht⟩
      change t ≤ ∑ j ∈ S, score (B j) (E j) ω at ht
      rw [← Finset.add_sum_erase _ _ hi] at ht
      by_cases hbi : ω ∈ B i
      · left
        by_cases hei : ω ∈ E i
        · left
          refine ⟨⟨⟨hw,hbi⟩,hei⟩,sub_le_iff_le_add'.mpr ?_⟩
          simpa only [score,ite_eq_left hbi,ite_eq_left hei] using ht
        right
        refine ⟨⟨⟨hw,hbi⟩,hei⟩,sub_le_iff_le_add'.mpr ?_⟩
        simpa only [score,ite_eq_left hbi,ite_eq_right hei] using ht
      right
      refine ⟨⟨hw,hbi⟩,?_⟩
      simpa only [mem_ofPred_eq,R,score,ite_eq_right hbi,zero_add] using ht
    refine (measureReal_mono he (measure_ne_top _ _)).trans
      ((measureReal_union_le ..).trans ((add_le_add ((measureReal_union_le ..).trans
        (add_le_add (hr ?_ _) (hr ?_ _))) (hr ?_ _)).trans (h.branch (hs i hi) (hf i hi) t)))
    · exact fun j hj => ((hb j hj).inter (ha j hj).1).inter (ha j hj).2
    · exact fun j hj => ((hb j hj).inter (ha j hj).1).diff (ha j hj).2
    exact fun j hj => (hb j hj).diff (ha j hj).1

end LPP.ReportMartingale
