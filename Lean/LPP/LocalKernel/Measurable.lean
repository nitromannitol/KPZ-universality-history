module

public import LPP.LocalKernel.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Measurability and counted weights of the tube problem, p. 94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity
open scoped Classical


variable {s t : ℤ} {U V : Set Site} {d q : ℝ} {E : Set ℝ} {X : ArrayEnv → Prices}

theorem measurableSet_innerHit (hX : Measurable X) (hE : MeasurableSet E) :
    MeasurableSet {ω | ω ∈ InnerHit (X ω) s t U V d q E} := by
  obtain ⟨hi,hj,hp,hq⟩ := Prices.measurable_iff.mp hX
  have h₁ (i : ℤ) : MeasurableSet {ω | i ∈ (X ω).input} :=
    (Set.to_countable {S : Finset ℤ | i ∈ S}).measurableSet.preimage hi
  have h₂ (j : ℤ) : MeasurableSet {ω | j ∈ (X ω).output} :=
    (Set.to_countable {S : Finset ℤ | j ∈ S}).measurableSet.preimage hj
  have h₃ (i j : ℤ) (π : Path (site i s) (site j t)) :
      Measurable (fun ω => (X ω).P i + π.centeredArrival ω d q + (X ω).Q j) :=
    (((measurable_pi_apply i).comp hp).add
      ((π.measurable_arrival.sub measurable_const).sub measurable_const)).add
        ((measurable_pi_apply j).comp hq)
  have hc (P : Prop) : MeasurableSet {_ω : ArrayEnv | P} := by
    by_cases h : P <;> simp [h]
  simp only [innerHit_iff,imp_iff_not_or,ofPred_exists,ofPred_and,ofPred_forall,ofPred_or,
    ← compl_ofPred]
  refine MeasurableSet.iUnion fun i => (h₁ i).inter (MeasurableSet.iUnion fun j =>
    (h₂ j).inter (MeasurableSet.iUnion fun π =>
    (hc _).inter ((hE.preimage (h₃ i j π)).inter ?_)))
  exact MeasurableSet.iInter fun k => (h₁ k).compl.union (MeasurableSet.iInter fun l =>
    (h₂ l).compl.union (MeasurableSet.iInter fun τ =>
      (MeasurableSet.iInter fun _ => hc False).union (measurableSet_le (h₃ k l τ) (h₃ i j π))))

theorem measurableSet_fixed (X : Prices) (s t : ℤ) (U V : Set Site)
    (d q : ℝ) (hE : MeasurableSet E) : MeasurableSet (InnerHit X s t U V d q E) :=
  measurableSet_innerHit (X := fun _ => X) measurable_const hE

theorem Stays.score {i j : ℤ} {π : Path (site i s) (site j t)} (h : Stays U π)
    (d q : ℝ) {ω η : ArrayEnv}
    (he : ∀ u ∈ U, layer u ∈ Ioc s t → ω u = η u) :
    π.centeredArrival ω d q = π.centeredArrival η d q := by
  rw [centeredArrival_sum,centeredArrival_sum]
  congr 2
  refine Finset.sum_congr rfl fun r hr => he _ (h (visits_station π
    (Finset.mem_Ioc.mp hr).1.le (Finset.mem_Ioc.mp hr).2)) ?_
  simpa only [layer_site,mem_Ioc,Finset.mem_Ioc] using hr

theorem innerHit_congr (X : Prices) {ω η : ArrayEnv}
    (he : ∀ u ∈ U, layer u ∈ Ioc s t → ω u = η u) :
    ω ∈ InnerHit X s t U V d q E ↔ η ∈ InnerHit X s t U V d q E := by
  have hscore (S : Set Site) (hS : S ⊆ U) :
      scores X s t S d q ω = scores X s t S d q η := by
    ext y
    simp only [scores,mem_ofPred_eq]
    refine exists_congr fun i => and_congr_right fun _ =>
      exists_congr fun j => and_congr_right fun _ =>
        exists_congr fun π => and_congr_right fun hh => ?_
    rw [(hh.mono hS).score d q he]
  simp only [InnerHit,value,mem_ofPred_eq,hscore U Subset.rfl,hscore _ inter_subset_left]

end LPP.LocalKernel
