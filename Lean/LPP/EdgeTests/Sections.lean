module

public import LPP.EdgeTests.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Comparing arbitrary local functions to the unmodified kernel on the observed sites -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family Interval)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- A single section of the normalized kernel, on the interval of starting offsets. -/
def sectionAt (r y : ℝ) (K : Sheet) : C(Interval r,ℝ) :=
  K.comp ⟨fun z => (y+(z:ℝ),y), by fun_prop⟩

theorem continuous_sectionAt (r y : ℝ) : Continuous (sectionAt r y) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact continuous_fst.eval (show Continuous (fun p : Sheet × Interval r =>
    (y+(p.2:ℝ),y)) by fun_prop)

/-- Only the one-site disagreement estimates are needed for transferring the conclusion
of Lemma 14.2 to a different choice of local copies. -/
structure Agrees (ν : ProbabilityMeasure Landscape.Field) (hh : 0 < h) (ε : ℝ)
    (P : Measure Ω) (K : Ω → Sheet) (Y : ↥S → Ω → C(Interval r,ℝ)) : Prop where
  law : MeasurePreserving K P (Measure.map (kh hh) (ν : Measure Landscape.Field))
  measurable : ∀ i, Measurable (Y i)
  error : ∀ i : S, P.real {ω | sectionAt r i (K ω) ≠ Y i ω} ≤ ε

variable {Y : ↥S → Ω → C(Interval r,ℝ)} {K : Ω → Sheet}

def localOutput (Y : ↥S → Ω → C(Interval r,ℝ)) (i : S) (p : Curve × Ω) :=
  input 0 p.1 i + max (-r) (min (sSup (range fun z : Interval r =>
    input 0 p.1 (i+z) - input 0 p.1 i + Y i p.2 z)) r)

/-- The tuple of observations, in the order ((T₁,T₂),Z). -/
def localData (Y : ↥S → Ω → C(Interval r,ℝ)) (O : Finset ↥S)
    (x a b y : S) (p : Curve × Ω) : Data O :=
  ((localOutput Y a p - input 0 p.1 x, input 0 p.1 y - localOutput Y b p),
    fun i => localOutput Y i.val p - localOutput Y a p)

theorem measurable_localOutput (hr : 0 ≤ r) (i : S) (hi : Measurable (Y i)) :
    Measurable (localOutput Y i) := by
  let _ : Nonempty (Interval r) := ⟨⟨0,by rw [mem_Icc]; constructor <;> linarith⟩⟩
  have hm : Measurable (fun p : Curve × C(Interval r,ℝ) =>
      sSup (range fun z : Interval r => input 0 p.1 (i+z) - input 0 p.1 i + p.2 z)) := by
    apply LocalChange.measurable_sup
    intro z
    fun_prop
  exact ((continuous_eval_const (i:ℝ)).measurable.comp
    ((continuous_input 0).measurable.comp measurable_fst)).add
    (measurable_const.max ((hm.comp (measurable_fst.prodMk
      (hi.comp measurable_snd))).min measurable_const))

theorem measurable_localData (hr : 0 ≤ r) (hy : ∀ i, Measurable (Y i))
    (O : Finset ↥S) (x a b y : S) : Measurable (localData Y O x a b y) := by
  have hu (i : S) := measurable_localOutput hr i (hy i)
  have hv (i : S) : Measurable (fun p : Curve × Ω => input 0 p.1 i) :=
    (continuous_eval_const (i:ℝ)).measurable.comp ((continuous_input 0).measurable.comp measurable_fst)
  exact (((hu a).sub (hv x)).prodMk ((hv y).sub (hu b))).prodMk
    (Measurable.of_eval fun i : ↥O => (hu i.val).sub (hu a))

def baseProb (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field)
    (hh : 0 < h) (r : ℝ) (O : Finset ↥S) (x a b y : S) (G : Set (Data O)) :=
  ((W : Measure Curve).prod (Measure.map (kh hh) (ν : Measure Landscape.Field))).real
    (localData (fun i : S => sectionAt r i) O x a b y ⁻¹' G)

theorem Agrees.bound (hw : Window r O x a b y) (hp : Agrees ν hh ε P K Y)
    (W : ProbabilityMeasure Curve) {G : Set (Data O)} (hG : MeasurableSet G) :
    |((W : Measure Curve).prod P).real (localData Y O x a b y ⁻¹' G) -
      baseProb W ν hh r O x a b y G| ≤ O.card * ε := by
  let R := (W : Measure Curve).prod P
  let E := localData Y O x a b y ⁻¹' G
  let F := localData (fun i : S => sectionAt r i) O x a b y ⁻¹' G
  let f : Curve × Ω → Curve × Sheet := Prod.map id K
  let B := ⋃ i ∈ O, {ω | sectionAt r i (K ω) ≠ Y i ω}
  have hr := zero_le_one.trans hw.radius
  have hF : MeasurableSet F :=
    (measurable_localData hr (fun i : S => (continuous_sectionAt r i).measurable)
      O x a b y) hG
  have eq : baseProb W ν hh r O x a b y G = R.real (f ⁻¹' F) :=
    (((MeasurePreserving.id (W : Measure Curve)).prod hp.law).measureReal_preimage
      hF.nullMeasurableSet).symm
  have hbad : R.real (Prod.snd ⁻¹' B) ≤ O.card * ε := by
    refine (real_preimage_le measurePreserving_snd _).trans
      ((measureReal_biUnion_finset_le O (fun i => {ω | sectionAt r i (K ω) ≠ Y i ω})).trans ((Finset.sum_le_sum
        (g:=fun _ => ε) (fun i _ => hp.error i)).trans_eq (by simp)))
  have hiff (p : Curve × Ω) (hz : p ∉ Prod.snd ⁻¹' B) : p ∈ E ↔ p ∈ f ⁻¹' F := by
    have hm (i : S) (hi : i ∈ O) :
        localOutput Y i p = localOutput (fun i : S => sectionAt r i) i (f p) := by
      have hs : Y i p.2 = sectionAt r i (K p.2) := by
        exact Eq.symm (by_contra fun h => hz (mem_iUnion₂_of_mem hi h))
      simp only [localOutput,hs,f,Prod.map_fst,Prod.map_snd,id_eq]
    have he : localData Y O x a b y p =
        localData (fun i : S => sectionAt r i) O x a b y (f p) := by
      unfold localData
      rw [hm a hw.start, hm b hw.finish]
      exact congrArg (fun z => (_,z)) (funext fun i : ↥O =>
        congrArg (· - _) (hm i.val i.property))
    exact iff_of_eq (congrArg (· ∈ G) he)
  rw [eq, abs_sub_le_iff]
  have h₁ : E ⊆ (f ⁻¹' F) ∪ (Prod.snd ⁻¹' B) :=
    fun p h => or_iff_not_imp_right.mpr fun hn => (hiff p hn).mp h
  have h₂ : f ⁻¹' F ⊆ E ∪ (Prod.snd ⁻¹' B) :=
    fun p h => or_iff_not_imp_right.mpr fun hn => (hiff p hn).mpr h
  constructor
  · refine sub_le_iff_le_add'.mpr ((measureReal_mono h₁).trans ?_)
    exact (measureReal_union_le ..).trans (add_le_add le_rfl hbad)
  · refine sub_le_iff_le_add'.mpr ((measureReal_mono h₂).trans ?_)
    exact (measureReal_union_le ..).trans (add_le_add le_rfl hbad)

theorem coupled_agrees {Q : ProbabilityMeasure (Family S)}
    (hq : StripLaw.Coupled ν hh r ε Q) :
    Agrees ν hh ε (Q : Measure (Family S)) (fun M => kh hh (M none))
      (fun i : S => fun M => StripLaw.curve hh r i (M (some i))) := by
  have hp : MeasurePreserving (fun M : Family S => M none)
      (Q : Measure (Family S)) (ν : Measure Landscape.Field) :=
    ⟨measurable_pi_apply _,congrArg ProbabilityMeasure.toMeasure (hq.law none)⟩
  have hm : MeasurePreserving (kh hh) (ν : Measure Landscape.Field)
      (Measure.map (kh hh) (ν : Measure Landscape.Field)) :=
    ⟨(StripLaw.continuous_kh hh).measurable,rfl⟩
  exact ⟨hm.comp hp,fun i => (StripLaw.continuous_curve ..).measurable.comp
      (measurable_pi_apply _),hq.disagreement⟩

end LPP.EdgeTests
