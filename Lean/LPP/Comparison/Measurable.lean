module

public import LPP.Comparison.Basic
import Mathlib.Tactic.Linarith

/-! # Measurability and exterior dependence of comparisons -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Comparison
open Layer Priced BlockDensity LocalKernel Alternation

variable {ι : Type*} {X : Prices} {s t : ℤ} {d q A ε v c W r : ℝ} {m : ι → Mark}
  {i : ι} {ω η : ArrayEnv} {U S : Set Site}

def inner (v c W r : ℝ) (M : Mark) : Set Site :=
  {u | layer u ∈ Icc M.start M.stop → |x v c W u - M.second| ≤ r/8}

theorem measurable_value (X : Prices) (s t : ℤ) (U : Set Site) (d q : ℝ) :
    Measurable (value X s t U d q) := by
  by_cases h : Reach X s t U
  · refine measurable_of_Iic fun y => ?_
    have he : value X s t U d q ⁻¹' Iic y =
        {ω | ∀ i ∈ X.input, ∀ j ∈ X.output, ∀ π : Path (site i s) (site j t),
          Stays U π → X.P i + π.centeredArrival ω d q + X.Q j ≤ y} := by
      ext ω
      exact ⟨fun he _ hi _ hj _ hπ => (le_value d q ω hi hj hπ).trans he,value_le h⟩
    rw [he]
    simp only [ofPred_forall]
    refine MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ =>
      MeasurableSet.iInter fun j => MeasurableSet.iInter fun _ =>
      MeasurableSet.iInter fun π => MeasurableSet.iInter fun _ => ?_
    exact measurableSet_le ((measurable_const.add
      ((π.measurable_arrival.sub measurable_const).sub measurable_const)).add measurable_const)
      measurable_const
  · have he (ω : ArrayEnv) : scores X s t U d q ω = ∅ := by
      apply Set.eq_empty_of_forall_notMem
      rintro _ ⟨i,hi,j,hj,π,hπ,_⟩
      exact h ⟨i,hi,j,hj,π,hπ⟩
    unfold value
    simp_rw [he]
    exact measurable_const

theorem value_congr (X : Prices) (s t : ℤ) (d q : ℝ) (he : ∀ u ∈ U, ω u = η u) :
    value X s t U d q ω = value X s t U d q η := by
  unfold value
  congr 1
  ext y
  simp only [scores,mem_ofPred_eq]
  refine exists_congr fun i => and_congr_right fun _ =>
    exists_congr fun j => and_congr_right fun _ =>
      exists_congr fun π => and_congr_right fun hh => ?_
  rw [hh.score d q (fun u hu _ => he u hu)]

theorem agrees_iff :
    ω ∈ agrees X s t d q A ε v c W r m i ↔
      |value X s t (allowed v c W r m (some i)) d q ω/A -
        value X s t (allowed v c W r m none) d q ω/A| ≤ 3*ε ∧
      ω ∈ InnerHit X s t (allowed v c W r m (some i)) (inner v c W r (m i)) d q univ := by
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨l,hl,j,hj,π,hπ,hv,hh⟩
    exact ⟨mem_univ _,l,hl,j,hj,π,(fun u hu => ⟨hπ hu,hh u hu⟩),hv⟩
  · rintro ⟨_,l,hl,j,hj,π,hπ,hv⟩
    exact ⟨l,hl,j,hj,π,hπ.mono inter_subset_left,hv,fun u hu => (hπ hu).2⟩

theorem measurableSet_agrees (X : Prices) (s t : ℤ) (d q A ε v c W r : ℝ) (m : ι → Mark) (i : ι) :
    MeasurableSet (agrees X s t d q A ε v c W r m i) := by
  have h : agrees X s t d q A ε v c W r m i =
      {ω | |value X s t (allowed v c W r m (some i)) d q ω/A -
        value X s t (allowed v c W r m none) d q ω/A| ≤ 3*ε} ∩
      InnerHit X s t (allowed v c W r m (some i)) (inner v c W r (m i)) d q univ :=
    Set.ext (fun ω => agrees_iff)
  rw [h]
  exact (measurableSet_le (continuous_abs.measurable.comp (((measurable_value X s t (allowed v c W r m (some i)) d q).div_const A).sub
    ((measurable_value X s t (allowed v c W r m none) d q).div_const A))) measurable_const).inter
    (measurableSet_fixed _ _ _ _ _ _ _ MeasurableSet.univ)

theorem outside_agrees (X : Prices) (s t : ℤ) (d q A ε : ℝ)
    (h₀ : Disjoint (allowed v c W r m none) U)
    (h₁ : Disjoint (allowed v c W r m (some i)) U) :
    Outside U (agrees X s t d q A ε v c W r m i) := by
  refine ⟨measurableSet_agrees ..,?_⟩
  intro ω η he
  have h₀' := fun z hz => he z (Set.disjoint_left.mp h₀ hz)
  have h₁' := fun z hz => he z (Set.disjoint_left.mp h₁ hz)
  rw [agrees_iff,agrees_iff,value_congr X s t d q h₀',value_congr X s t d q h₁',
    innerHit_congr X (ω := ω) (η := η) (fun z hz _ => h₁' z hz)]

end LPP.Comparison
