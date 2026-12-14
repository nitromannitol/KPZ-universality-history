module

public import LPP.StripLaw.Randomization
public import LPP.StripLaw.Profiles
public import LPP.SlopeCycle.Tensor
import Mathlib.Tactic.Linarith

/-! # Local functions in T4 and independent completions to copies of the field -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped unitInterval

namespace LPP.StripLaw
open Landscape ParabolicBox

variable {ν : ProbabilityMeasure Landscape.Field} {h r ε : ℝ} {hh : 0 < h}
    {S : Finset ℝ} {Ω : Type} [MeasurableSpace Ω] {P : ProbabilityMeasure Ω}
    {K : Ω → Sheet} {Y : ↥S → Ω → C(Interval r,ℝ)}

def restriction (r y : ℝ) (K : Sheet) : C(Interval r,ℝ) :=
  K.comp ⟨fun z => (y+(z:ℝ),y),by fun_prop⟩

/-- A coupling of the rescaled kernel and continuous functions on the interval of offsets.
The functions need not be accompanied by copies of any larger field. -/
structure LocalCoupled (ν : ProbabilityMeasure Landscape.Field) (hh : 0 < h) (r ε : ℝ)
    (P : ProbabilityMeasure Ω) (K : Ω → Sheet) (Y : ↥S → Ω → C(Interval r,ℝ)) : Prop where
  kernel : MeasurePreserving K (P : Measure Ω) (Measure.map (kh hh) (ν : Measure Landscape.Field))
  marginal (y : S) : MeasurePreserving (Y y) (P : Measure Ω)
    (Measure.map (curve hh r y) (ν : Measure Landscape.Field))
  independent {ι : Type} (G : ι → Set ↥S)
    (hd : Pairwise (fun i j => Disjoint (zones r (G i)) (zones r (G j)))) :
    iIndepFun (fun i ω (y : G i) => Y y.val ω) (P : Measure Ω)
  error (y : S) : (P : Measure Ω).real {ω | restriction r y (K ω) ≠ Y y ω} ≤ ε

/-- T4 of p. 144, with the error controlled separately at every endpoint. -/
def LocalT4 (ν : ProbabilityMeasure Landscape.Field) : Prop :=
  ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ {h : ℝ} (hh : 0 < h) (r : ℝ), 1 ≤ r →
    ∀ S : Finset ℝ, ∃ (Ω : Type) (_ : MeasurableSpace Ω) (P : ProbabilityMeasure Ω)
      (K : Ω → Sheet) (Y : ↥S → Ω → C(Interval r,ℝ)),
      LocalCoupled ν hh r (C * Real.exp (-c*r)) P K Y

theorem T4.local_functions (ht : T4 ν) : LocalT4 ν := by
  obtain ⟨C,c,hC,hc,ht⟩ := ht
  refine ⟨C,c,hC,hc,?_⟩
  intro h hh r hr S
  obtain ⟨Q,hQ⟩ := ht hh r hr S
  have hm : MeasurePreserving (fun M : Family S => M none) (Q : Measure (Family S))
      (ν : Measure Landscape.Field) :=
    ⟨measurable_pi_apply _,congrArg ProbabilityMeasure.toMeasure (hQ.law none)⟩
  have hk : MeasurePreserving (kh hh) (ν : Measure Landscape.Field)
      (Measure.map (kh hh) (ν : Measure Landscape.Field)) :=
    ⟨(continuous_kh hh).measurable,rfl⟩
  exact ⟨Family S,inferInstance,Q,fun M => kh hh (M none),
    fun i M => curve hh r i (M (some i)),hk.comp hm,
    fun y => ⟨(continuous_curve ..).measurable.comp (measurable_pi_apply _),
      congrArg ProbabilityMeasure.toMeasure (hQ.curve_law y (some y))⟩,
    fun {_} => hQ.independent_curves,hQ.disagreement⟩

abbrev Seeds (S : Finset ℝ) := Option ↥S → I
def seedLaw (S : Finset ℝ) : Measure (Seeds S) :=
  Measure.infinitePi (fun _ : Option ↥S => (volume : Measure I))

instance (S : Finset ℝ) : IsProbabilityMeasure (seedLaw S) := by
  unfold seedLaw
  infer_instance

/-- Complete one observation using its own independent uniform coordinate. -/
theorem complete_one {E : Type} [MeasurableSpace E] [MeasurableEq E] {f : Landscape.Field → E}
    {X : Ω → E} (hf : Measurable f)
    (hx : MeasurePreserving X (P : Measure Ω) ((ν : Measure Landscape.Field).map f))
    (i : Option ↥S) :
    ∃ g : E × I → Landscape.Field, Measurable g ∧
      MeasurePreserving (fun p : Ω × Seeds S => g (X p.1,p.2 i))
        ((P : Measure Ω).prod (seedLaw S)) (ν : Measure Landscape.Field) ∧
      ∀ᵐ p ∂(P : Measure Ω).prod (seedLaw S), f (g (X p.1,p.2 i)) = X p.1 := by
  let : IsProbabilityMeasure ((ν : Measure Landscape.Field).map f) :=
    ⟨by rw [Measure.map_apply hf MeasurableSet.univ,preimage_univ,measure_univ]⟩
  have hw : MeasurePreserving f (ν : Measure Landscape.Field)
      ((ν : Measure Landscape.Field).map f) := ⟨hf,rfl⟩
  obtain ⟨g,hg,he⟩ := random_lift hw
  have hu : MeasurePreserving (fun p : Seeds S => p i) (seedLaw S) volume :=
    measurePreserving_eval_infinitePi (fun _ : Option ↥S => (volume : Measure I)) i
  have hz := hx.prod hu
  refine ⟨g,hg.measurable,hg.comp hz,?_⟩
  rw [← hz.map_eq] at he
  exact ae_of_ae_map hz.measurable.aemeasurable he

private theorem groups_disjoint {ι : Type} (hr : 0 ≤ r) (G : ι → Set ↥S)
    (hd : Pairwise (fun i j => Disjoint (zones r (G i)) (zones r (G j)))) :
    Pairwise fun i j => Disjoint (G i) (G j) := by
  intro i j hij
  refine disjoint_left.mpr fun y hy hz => ?_
  have hu : (y:ℝ) ∈ Icc ((y:ℝ)-r) ((y:ℝ)+r) :=
    ⟨sub_le_self _ hr,le_add_of_nonneg_right hr⟩
  exact disjoint_left.mp (hd hij) (mem_iUnion₂.mpr ⟨y,hy,hu⟩) (mem_iUnion₂.mpr ⟨y,hz,hu⟩)

theorem LocalCoupled.independent_completion (hp : LocalCoupled ν hh r ε P K Y)
    (hr : 0 ≤ r) (g : ↥S → C(Interval r,ℝ) × I → Landscape.Field) (hg : ∀ i, Measurable (g i))
    {ι : Type} (G : ι → Set ↥S)
    (hd : Pairwise (fun i j => Disjoint (zones r (G i)) (zones r (G j)))) :
    iIndepFun (fun i (p : Ω × Seeds S) (y : G i) => g y.val (Y y.val p.1,p.2 (some y.val)))
      ((P : Measure Ω).prod (seedLaw S)) := by
  have hi := SlopeCycle.independent_product (hp.independent G hd)
    (independent_uniforms G (groups_disjoint hr G hd))
    (fun i => Measurable.of_eval fun y => (hp.marginal y.val).measurable)
    (fun i => Measurable.of_eval fun y => measurable_pi_apply _)
  let u (i : ι) (z : (↥(G i) → C(Interval r,ℝ)) × (↥(G i) → I)) (y : G i) :=
    g y.val (z.1 y,z.2 y)
  have hm (i : ι) : Measurable (u i) :=
    Measurable.of_eval fun y => (hg y.val).comp
      (((measurable_pi_apply y).comp measurable_fst).prodMk
        ((measurable_pi_apply y).comp measurable_snd))
  exact hi.comp u hm

end LPP.StripLaw
