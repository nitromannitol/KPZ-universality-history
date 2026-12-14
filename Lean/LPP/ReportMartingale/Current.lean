module

public import LPP.ReportMartingale.Combine
import Mathlib.Tactic.Linarith

/-! # Simultaneous tests at the selected ordinary cell -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency
open Reports ReportLaw ReportMarks TestLayers BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {K ξ η D ε : ℝ} {n k : ℕ} {P : Finset ℕ} {g : Grid}
  {G : ℕ → Grid} {ι : Type*} {A : Finset ι} {E : ι → ℕ → Cell → Set ArrayEnv}

/-- Keep every control at the current selected cell, including the four
offset regularity tests and the finer-strip capture event. -/
def current (G : ℕ → Grid) (k : ℕ) (A : Finset ι)
    (E : ι → ℕ → Cell → Set ArrayEnv) (i : ℕ) : Set State :=
  {σ | ∀ a ∈ A, (actual 0 σ).2 ∉ E a i ((G i).locate (chosen k σ))}

theorem measurable_current {i : ℕ} (hm : ∀ a ∈ A, ∀ c, MeasurableSet (E a i c)) :
    MeasurableSet (current G k A E i) := by
  simp only [current,ofPred_forall]
  refine MeasurableSet.biInter A.countable_toSet fun a ha => ?_
  have he : MeasurableSet {y : Cell × ArrayEnv | y.2 ∉ E a i y.1} := by
    rw [measurableSet_setOfPred]
    apply measurable_from_prod_countable_right
    intro c
    exact measurableSet_setOfPred.mp (hm a ha c).compl
  exact he.preimage (((measurable_of_countable (G i).locate).comp
    (measurable_chosen k)).prodMk (measurable_actual 0).snd)

theorem current_failure (hr : ∀ a ∈ A,
    Rare μ ν g n k K D (levelFailure μ G P η ξ (E a))) (he : A.card*ξ ≤ ε) :
    (ν : Measure State).real (exceptional g n k K ε P (current G k A E)) ≤
      A.card * (4*(n:ℝ)^(-D)) := by
  let H := fun a => oldFailure g n k K (levelFailure μ G P η ξ (E a))
  have hs : exceptional g n k K ε P (current G k A E) ⊆ ⋃ a ∈ A, H a := by
    intro σ hσ
    obtain ⟨o,hm,ho⟩ := not_not.mp hσ.1
    let z := SeparationLaw.point o
    let B := fun a => bad P (fun i => fail μ (boxAt G z i) η (E a i ((G i).locate z)))
      (actual 0 σ).2
    by_contra hn
    have hb (a) (ha : a ∈ A) : ((B a).card:ℝ) ≤ ξ*P.card :=
      le_of_not_gt fun h => hn (mem_biUnion ha (show σ ∈ H a from ⟨o,hm,ho,h⟩))
    have hsub : failures (current G k A E) P σ ⊆ A.biUnion B := by
      intro i hi
      obtain ⟨hi,hy⟩ := Finset.mem_filter.mp hi
      simp only [current,mem_ofPred,chosen_eq hm] at hy
      push Not at hy
      obtain ⟨a,ha,h⟩ := hy
      exact Finset.mem_biUnion.mpr ⟨a,ha,Finset.mem_filter.mpr ⟨hi,Or.inl h⟩⟩
    apply hσ.2.not_ge
    refine le_trans (Nat.cast_le.mpr ((Finset.card_le_card hsub).trans Finset.card_biUnion_le)) ?_
    rw [Nat.cast_sum]
    refine (Finset.sum_le_sum hb).trans ?_
    rw [Finset.sum_const,nsmul_eq_mul,← mul_assoc]
    exact mul_le_mul_of_nonneg_right he (Nat.cast_nonneg _)
  refine (measureReal_mono hs (measure_ne_top _ _)).trans
    ((measureReal_biUnion_finset_le A H).trans ?_)
  refine (Finset.sum_le_sum (fun a ha => (hr a ha).1)).trans ?_
  rw [Finset.sum_const,nsmul_eq_mul]

end LPP.ReportMartingale
