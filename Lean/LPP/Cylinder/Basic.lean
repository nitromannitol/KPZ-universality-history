module

public import LPP.Wedge.Recovery
public import LPP.ProfileMeasure.Spread
public import LPP.Evolution.Support
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Two-profile cylinders and their countable exhaustion, p. 170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Cylinder
open Landscape Evolution ProfileMeasure
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}


open MeasurableSpace

/-- A nonempty finite family of lower constraints (site, level). -/
abbrev Data := {A : Finset (ℝ × ℝ) // A.Nonempty}

def singleton (x a : ℝ) : Data := ⟨{(x,a)},Finset.singleton_nonempty _⟩

def passes (A : Data) (f : Curve) : Prop := ∀ p ∈ A.val, p.2 < f p.1

def event (A B : Data) : Set Pair := {z | passes A z.1 ∧ passes B (-z.2)}

@[simp] theorem singleton_iff (x a : ℝ) (f : Curve) :
    passes (singleton x a) f ↔ a < f x := by simp [passes,singleton]

theorem measurable_event (A B : Data) : MeasurableSet (event A B) := by
  have he : event A B =
      (⋂ i : ↥A.val, {z : Pair | i.val.2 < z.1 i.val.1}) ∩
      (⋂ i : ↥B.val, {z : Pair | i.val.2 < -z.2 i.val.1}) := by
    ext z
    simp [event,passes]
  rw [he]
  refine MeasurableSet.inter (MeasurableSet.iInter fun i => ?_)
    (MeasurableSet.iInter fun i => ?_)
  · exact measurableSet_lt measurable_const ((continuous_eval_const _).measurable.comp measurable_fst)
  exact measurableSet_lt measurable_const
    (((continuous_eval_const _).measurable.comp measurable_snd).neg)

def family : Set (Set Pair) := {s | ∃ A B, s = event A B}

def union (A B : Data) : Data := ⟨A.val ∪ B.val,A.property.mono Finset.subset_union_left⟩

theorem passes_union (A B : Data) (f : Curve) :
    passes (union A B) f ↔ passes A f ∧ passes B f := by
  simp [passes,union,or_imp,forall_and]

theorem pi_family : IsPiSystem family := by
  rintro _ ⟨A,B,rfl⟩ _ ⟨C,D,rfl⟩ _
  refine ⟨union A C,union B D,?_⟩
  ext z
  simp only [event,mem_inter_iff,mem_ofPred_eq,passes_union]
  tauto

theorem generate_family : (inferInstance : MeasurableSpace Pair) = generateFrom family := by
  refine le_antisymm ?_ ?_
  · change (MeasurableSpace.comap Prod.fst (inferInstance : MeasurableSpace Curve) ⊔
      MeasurableSpace.comap Prod.snd (inferInstance : MeasurableSpace Curve)) ≤ _
    rw [ContinuousMap.measurableSpace_eq_iSup_comap_eval,MeasurableSpace.comap_iSup,MeasurableSpace.comap_iSup]
    refine sup_le (iSup_le fun x => ?_) (iSup_le fun x => ?_)
    · rw [MeasurableSpace.comap_comp,← measurable_iff_comap_le]
      refine measurable_of_Ioi fun a => ?_
      have he : (fun z : Pair => z.1 x) ⁻¹' Ioi a =
          ⋃ n : ℕ, event (singleton x a) (singleton 0 (-(n:ℝ))) := by
        ext z
        simp only [mem_preimage,mem_Ioi,mem_iUnion,event,mem_ofPred_eq,singleton_iff,
          ContinuousMap.neg_apply,neg_lt_neg_iff]
        exact ⟨fun h => (exists_nat_gt (z.2 0)).imp fun _ hn => ⟨h,hn⟩,
          fun ⟨_,h,_⟩ => h⟩
      rw [Function.comp_def,he]
      exact MeasurableSet.iUnion fun _ => measurableSet_generateFrom ⟨_,_,rfl⟩
    rw [MeasurableSpace.comap_comp,← measurable_iff_comap_le]
    refine measurable_of_Iio fun a => ?_
    have he : (fun z : Pair => z.2 x) ⁻¹' Iio a =
        ⋃ n : ℕ, event (singleton 0 (-(n:ℝ))) (singleton x (-a)) := by
      ext z
      simp only [mem_preimage,mem_Iio,mem_iUnion,event,mem_ofPred_eq,singleton_iff,
        ContinuousMap.neg_apply,neg_lt_neg_iff]
      constructor
      · intro h
        obtain ⟨n,hn⟩ := exists_nat_gt (-z.1 0)
        exact ⟨n,by linarith,h⟩
      exact fun ⟨_,_,h⟩ => h
    rw [Function.comp_def,he]
    exact MeasurableSet.iUnion fun _ => measurableSet_generateFrom ⟨_,_,rfl⟩
  apply generateFrom_le
  rintro _ ⟨A,B,rfl⟩
  exact measurable_event A B

def cover (n : ℕ) := event (singleton 0 (-(n:ℝ))) (singleton 0 (-(n:ℝ)))

theorem cover_all : ⋃ n, cover n = univ := by
  apply eq_univ_of_forall
  intro z
  obtain ⟨n,hn⟩ := exists_nat_gt (max (-z.1 0) (z.2 0))
  rw [max_lt_iff] at hn
  refine mem_iUnion.mpr ⟨n,?_⟩
  simp only [cover,event,mem_ofPred_eq,singleton_iff,ContinuousMap.neg_apply]
  constructor <;> linarith

theorem ext {P Q : Measure Pair} (hfin : ∀ n, P (cover n) ≠ ∞)
    (he : ∀ A B, P (event A B) = Q (event A B)) : P = Q := by
  refine Measure.ext_of_generateFrom_of_iUnion family cover generate_family pi_family
    cover_all (fun n => ⟨_,_,rfl⟩) hfin ?_
  rintro _ ⟨A,B,rfl⟩
  exact he A B

end LPP.Cylinder
