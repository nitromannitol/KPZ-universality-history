module

public import LPP.Comparison.Single
import Mathlib.Tactic.Linarith

/-! # Fixed-list comparison bound for Lemma 7.6, p. 99 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical ENNReal

namespace LPP.Comparison
open Layer Priced BlockDensity LocalKernel Alternation Contact LowerTail Directional Shape Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*}

/-- Successive resampling uses only a one-region estimate. No joint
conditional law for the changing maxima is needed. -/
theorem iterate {E : ι → Set ArrayEnv} {U : ι → Set Site} {b : ℝ≥0∞}
    (hm : ∀ i, MeasurableSet (E i)) (ho : ∀ i j, i ≠ j → Outside (U i) (E j))
    (hb : ∀ i G, Outside (U i) G → iid μ (G ∩ E i) ≤ b * iid μ G)
    (S : Finset ι) :
    iid μ {ω | ∀ i ∈ S, ω ∈ E i} ≤ b ^ S.card := by
  induction S using Finset.induction_on with
  | empty => simp
  | @insert i S hi ih =>
    let G : Set ArrayEnv := {ω | ∀ j ∈ S, ω ∈ E j}
    have hG : Outside (U i) G := by
      constructor
      · simp only [G,ofPred_forall]
        exact MeasurableSet.biInter (Finset.countable_toSet _) (fun j _ => hm j)
      intro ω η hη
      exact forall_congr' fun j => forall_congr' fun hj =>
        (ho i j (by rintro rfl; contradiction)).2 ω η hη
    have he : {ω | ∀ j ∈ insert i S, ω ∈ E j} = G ∩ E i := by
      ext
      simp only [G,mem_inter_iff,mem_ofPred_eq,Finset.forall_mem_insert,and_comm]
    rw [he,Finset.card_insert_of_notMem hi,pow_succ']
    exact (hb i G hG).trans (mul_le_mul_of_nonneg_left ih bot_le)

variable {p₀ p₁ α B R r : ℝ}

/-- With endpoints, prices, cuts and centers fixed, each marked interval
contributes one factor proportional to the comparison tolerance. -/
theorem comparisons (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 2 ≤ R) (hr : 0 < r) :
    ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {ι : Type} [Fintype ι] (m : ι → Mark),
      (∀ i, 0 ≤ (m i).start ∧ (m i).stop ≤ T ∧ (T:ℝ)/R ≤ ((m i).stop:ℝ)-(m i).start ∧
        r/2 < |(m i).first-(m i).second|) →
      (∀ i j, i ≠ j → Disjoint (Icc (m i).start (m i).stop) (Icc (m j).start (m j).stop)) →
      ∀ (X : Prices) (c : ℝ) {ε : ℝ}, 0 ≤ ε →
        (iid μ).real {ω | ∀ i, ω ∈ agrees X 0 T (Shape.slope μ p) (price μ p)
          (costScale μ p hT) ε (fraction (ρ μ p)) c (width μ p hT) r m i} ≤
          (C*ε)^(Fintype.card ι) := by
  let Q := max R (r/4)
  have hQ : R ≤ Q := le_max_left ..
  obtain ⟨C,T₀,hC,ht,hmain⟩ := scaled_density hμ hp₀ hI hα hB (hR.trans hQ)
    (show 0 < r/8 by positivity) (show r/8 < r/4 by linarith)
  refine ⟨6*C,T₀,by positivity,ht,?_⟩
  intro p hp T hT hT₀ hrec ι _ m hm hd X c ε hε
  let v := fraction (ρ μ p)
  let W := (width μ p hT:ℝ)
  let E := agrees X 0 T (Shape.slope μ p) (price μ p) (costScale μ p hT) ε v c W r m
  let U := fun i => region v c W r (m i)
  have hW : 0 < W := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have ho (i j : ι) (hne : i ≠ j) : Outside (U i) (E j) := by
    have hav {j : Option ι} := avoids (j:=j) v c hW (hm i).2.2.2
    exact outside_agrees _ _ _ _ _ _ _ (hav (by simp)) (hav (by simpa using hne.symm))
  have hb (i : ι) (G : Set ArrayEnv) (hG : Outside (U i) G) :
      iid μ (G ∩ E i) ≤ ENNReal.ofReal (6*C*ε) * iid μ G := by
    obtain ⟨hu,hw,hg,hs⟩ := hm i
    have hR' : 0 < R := by linarith
    have huw : (m i).start ≤ (m i).stop := by
      have hh := (div_pos (Int.cast_pos.mpr hT) hR').trans_le hg
      exact_mod_cast (sub_pos.mp hh).le
    refine single hW hr (le_max_right R _) hC hu huw hw hs (hd i) hG ?_
    intro Y hY F hF
    exact hmain p hp hT hT₀ hrec hY
      ((div_le_div_of_nonneg_left (Int.cast_pos.mpr hT).le hR' hQ).trans hg) hF
  have h := iterate (fun i => measurableSet_agrees ..) ho hb Finset.univ
  simp only [Finset.mem_univ,forall_true_left,Finset.card_univ] at h
  have he := ENNReal.toReal_mono (by finiteness) h
  rw [ENNReal.toReal_pow,ENNReal.toReal_ofReal (by positivity)] at he
  exact he

end LPP.Comparison
