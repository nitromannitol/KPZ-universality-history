module

public import LPP.Profile.Law
public import LPP.BlockDensity.Condition
public import LPP.LowerTail.DoubleSplit

/-! # Independent input row and the array in arrival coordinates -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary
open LowerTail BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {v : ℝ}

@[simp] theorem array_site (σ : State) (i t : ℤ) :
    halfTurn 0 (weights σ) (site i t) = W t σ i := by
  rw [halfTurn,zero_sub]
  rfl

def readRows (t : ℤ) (ω : ArrayEnv) (u : Ioi t) : Row :=
  fun i => ω (site i u.val)

theorem readRows_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ] (t : ℤ) :
    MeasurePreserving (readRows t) (iid μ) (Measure.infinitePi fun _ : Ioi t => rowLaw μ) := by
  let f (z : Ioi t × ℤ) := site z.2 z.1.val
  have hi : Function.Injective f := by
    intro x y h
    have he := congrArg layer h
    simp only [f,layer_site] at he
    exact Prod.ext (Subtype.ext he) (congrArg Prod.fst h)
  have hp : MeasurePreserving (fun ω : ArrayEnv => fun z => ω (f z))
      (iid μ) (Measure.infinitePi fun _ : Ioi t × ℤ => μ) :=
    ⟨by fun_prop,Measure.map_infinitePi_infinitePi_of_inj (P := fun _ : Site => μ) hi⟩
  have hc : MeasurePreserving (MeasurableEquiv.curry (Ioi t) ℤ ℝ)
      (Measure.infinitePi fun _ : Ioi t × ℤ => μ)
      (Measure.infinitePi fun _ : Ioi t => rowLaw μ) :=
    ⟨by fun_prop,Measure.infinitePi_map_curry fun _ _ => μ⟩
  exact hc.comp hp

/-- Use the prescribed rows strictly after t. Fill unused sites using
an independent array. -/
def fill (t : ℤ) (z : (Ioi t → Row) × ArrayEnv) : ArrayEnv := fun a =>
  if h : t < layer a then z.1 ⟨layer a,h⟩ a.1 else z.2 a

theorem measurable_fill (t : ℤ) : Measurable (fill t) := by
  refine Measurable.of_eval fun a => ?_
  simp only [fill]
  split_ifs <;> fun_prop

theorem fill_readRows (t : ℤ) :
    fill t ∘ Prod.map (readRows t) id = splice {a | t < layer a} ∘ Prod.swap := by
  funext z a
  by_cases h : t < layer a <;> simp [fill,readRows,splice,h]

theorem fill_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ] (t : ℤ) :
    MeasurePreserving (fill t)
      ((Measure.infinitePi fun _ : Ioi t => rowLaw μ).prod (iid μ)) (iid μ) := by
  have hi : MeasurePreserving id (iid μ) (iid μ) := ⟨measurable_id,Measure.map_id⟩
  have hp := (readRows_preserving μ t).prod hi
  refine ⟨measurable_fill t,?_⟩
  rw [← hp.map_eq,Measure.map_map (measurable_fill t) hp.measurable,fill_readRows]
  exact ((splice_preserving μ _).comp Measure.measurePreserving_swap).map_eq

def input (t : ℤ) (z : State × ArrayEnv) : Row × ArrayEnv :=
  (pinned t z.1,fill t (future t z.1,z.2))

@[simp] theorem input_row (t : ℤ) (z : State × ArrayEnv) :
    (input t z).1 = pinned t z.1 := rfl

theorem input_array (t : ℤ) (z : State × ArrayEnv) (a : Site) (ha : t < layer a) :
    (input t z).2 a = halfTurn 0 (weights z.1) a := by
  simp [input,fill,ha,future,W,halfTurn]

theorem input_site (t : ℤ) (z : State × ArrayEnv) (i u : ℤ) (hu : t < u) :
    (input t z).2 (site i u) = W u z.1 i := by
  rw [input_array _ _ _ (by rwa [layer_site]),array_site]

variable (hν : RecoveringLaw (iidLaw μ) ν) (hv : v ∈ Ioo (0:ℝ) 1)
    (hlim : DirectionalLimit ν v)
include hν hv hlim

theorem input_preserving (t : ℤ) :
    MeasurePreserving (input t) ((ν : Measure State).prod (iid μ))
      ((pinnedLaw ν).prod (iid μ)) := by
  have hi : MeasurePreserving id (iid μ) (iid μ) := ⟨measurable_id,Measure.map_id⟩
  have hh : MeasurePreserving id (pinnedLaw ν) (pinnedLaw ν) :=
    ⟨measurable_id,Measure.map_id⟩
  have h₀ := (pinned_future_preserving hν hv hlim t).prod hi
  have h₁ := (measurePreserving_prodAssoc (pinnedLaw ν)
    (Measure.infinitePi fun _ : Ioi t => rowLaw μ) (iid μ)).comp h₀
  exact (hh.prod (fill_preserving μ t)).comp h₁

/-- Events reading only the pinned row and strictly later weights have
the independent law without enlarging the stationary space. -/
theorem input_law (t : ℤ) {E : Set (Row × ArrayEnv)} (hm : MeasurableSet E)
    (he : ∀ h ω η, (∀ z : Site, t < layer z → ω z = η z) →
      ((h,ω) ∈ E ↔ (h,η) ∈ E)) :
    (ν : Measure State) {σ | (pinned t σ,halfTurn 0 (weights σ)) ∈ E} =
      ((pinnedLaw ν).prod (iid μ)) E := by
  have hp := input_preserving hν hv hlim t
  have hf : MeasurePreserving Prod.fst ((ν : Measure State).prod (iid μ)) (ν : Measure State) :=
    measurePreserving_fst
  have ha : Measurable (fun σ => (pinned t σ,halfTurn 0 (weights σ))) := by
    unfold halfTurn weights
    fun_prop
  have hz : MeasurableSet {σ | (pinned t σ,halfTurn 0 (weights σ)) ∈ E} :=
    hm.preimage ha
  rw [← hf.measure_preimage hz.nullMeasurableSet,← hp.measure_preimage hm.nullMeasurableSet]
  congr 1
  ext z
  exact (he _ _ _ (input_array t z)).symm

end LPP.SeparationLaw
