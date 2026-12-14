module

public import Mathlib.Probability.Independence.Integration

/-! # Independent groups from two independent samples -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SlopeCycle

variable {ι Ω Γ : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ]
    {P : Measure Ω} {Q : Measure Γ} [IsProbabilityMeasure Q]
    {E F : ι → Type*} [∀ i, MeasurableSpace (E i)] [∀ i, MeasurableSpace (F i)]

/-- Pair each observation from the first sample with its counterpart from
the second. Section probabilities transfer independence by Fubini. -/
theorem independent_product {X : ∀ i, Ω → E i} {Y : ∀ i, Γ → F i}
    (hX : iIndepFun X P) (hY : iIndepFun Y Q)
    (hx : ∀ i, Measurable (X i)) (hy : ∀ i, Measurable (Y i)) :
    iIndepFun (fun i z => (X i z.1,Y i z.2)) (P.prod Q) := by
  classical
  apply iIndepFun_iff_measure_inter_preimage_eq_mul.mpr
  intro S B hB
  let A (i : ι) := (fun z : Ω × Γ => (X i z.1,Y i z.2)) ⁻¹' B i
  have hm (i : ι) (hi : i ∈ S) : MeasurableSet (A i) :=
    ((hx i).prodMap (hy i)) (hB i hi)
  let D (i : ι) (x : E i) := if i ∈ S then Q {y | (x,Y i y) ∈ B i} else 0
  have hd (i : ι) : Measurable (D i) := by
    by_cases hi : i ∈ S
    · have he : MeasurableSet {z : E i × Γ | (z.1,Y i z.2) ∈ B i} :=
        (measurable_id.prodMap (hy i)) (hB i hi)
      simp only [D,ite_eq_left hi]
      exact measurable_measure_prodMk_left he
    simp only [D,ite_eq_right hi]
    exact measurable_const
  have he (x : Ω) :
      Q (Prod.mk x ⁻¹' (⋂ i ∈ S, A i)) = ∏ i ∈ S, D i (X i x) := by
    have ht : Prod.mk x ⁻¹' (⋂ i ∈ S, A i) =
        ⋂ i ∈ S, Y i ⁻¹' {y | (X i x,y) ∈ B i} := by
      ext y
      simp only [mem_preimage,mem_iInter,A,mem_ofPred_eq]
    rw [ht,hY.measure_inter_preimage_eq_mul S (sets := fun i => {y | (X i x,y) ∈ B i})
      (fun i hi => measurable_prodMk_left (hB i hi))]
    exact Finset.prod_congr rfl fun i hi => by unfold D; rw [ite_eq_left hi]; rfl
  change (P.prod Q) (⋂ i ∈ S, A i) = ∏ i ∈ S, (P.prod Q) (A i)
  have hI : MeasurableSet (⋂ i ∈ S, A i) := MeasurableSet.biInter S.countable_toSet hm
  rw [Measure.prod_apply hI]
  simp_rw [he]
  rw [lintegral_prod_eq_prod_lintegral_of_indepFun S (fun i x => D i (X i x))
    (hX.comp D hd) (fun i => (hd i).comp (hx i))]
  apply Finset.prod_congr rfl
  intro i hi
  rw [Measure.prod_apply (hm i hi)]
  exact lintegral_congr fun x => by unfold D; rw [ite_eq_left hi]; rfl

end LPP.SlopeCycle
