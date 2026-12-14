module

public import LPP.Evolution.Compose
public import LPP.Landscape.Limits
import Mathlib.Tactic.Linarith

/-! # The two adjacent time slices have the joint law of independent kernels -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open ProbabilityTheory FieldIndep

variable {s t u v : ℝ}

theorem shift_preserving (ht : T1 ν) (u z : ℝ) :
    MeasurePreserving (FieldLimit.shift u z) (ν : Measure Landscape.Field)
      (ν : Measure Landscape.Field) := by
  refine ⟨(FieldLimit.continuous_shift u z).measurable,?_⟩
  simpa only [ProbabilityMeasure.toMeasure_map] using
    congrArg ProbabilityMeasure.toMeasure (ht.translation u z)

def readSheet (hst : s < t) (S : C(inInterval s t,ℝ)) : Sheet :=
  S.comp ⟨fun z => ⟨atTimes hst z,le_rfl,le_rfl⟩,(continuous_atTimes hst).subtype_mk _⟩

theorem measurable_readSheet (hst : s < t) : Measurable (readSheet hst) := by
  rw [ContinuousMap.measurable_iff_eval]
  exact fun z => ContinuousMap.measurable_eval
    (⟨atTimes hst z,le_rfl,le_rfl⟩ : inInterval s t)

theorem adjacent_indep (ht : T1 ν) (hu : 0 < u) (hv : 0 < v) :
    IndepFun (slice hu) (slice hv ∘ FieldLimit.shift u 0) (ν : Measure Landscape.Field) := by
  let s (i : Bool) := if i then u else 0
  let t (i : Bool) := if i then u+v else u
  have hd : Pairwise (fun i j => Disjoint (Ioo (s i) (t i)) (Ioo (s j) (t j))) := by
    intro i j hij
    apply Set.disjoint_left.mpr
    intro x hi hj
    cases i <;> cases j <;> simp [s,t] at hij hi hj <;> linarith
  have hind : IndepFun (FieldIndep.restrict 0 u) (FieldIndep.restrict u (u+v))
      (ν : Measure Landscape.Field) :=
    (ht.independent s t hd).indepFun (show false ≠ true by decide)
  have huv : u < u+v := by linarith
  have he : slice hv ∘ FieldLimit.shift u 0 = slice huv := by
    funext M
    ext ⟨x,y⟩
    exact slice_shift u hv M x y
  rw [he]
  exact hind.comp (measurable_readSheet hu) (measurable_readSheet huv)

theorem adjacent_law (ht : T1 ν) (hu : 0 < u) (hv : 0 < v) :
    (ν : Measure Landscape.Field).map
        (fun M => (slice hu M,slice hv (FieldLimit.shift u 0 M))) =
      ((ν : Measure Landscape.Field).prod (ν : Measure Landscape.Field)).map
        (Prod.map (slice hu) (slice hv)) := by
  have hmp := shift_preserving ht u 0
  have hs := (continuous_slice hu).measurable
  have hs' := (continuous_slice hv).measurable
  refine ((adjacent_indep ht hu hv).map_prod_eq_prod_map_map hs.aemeasurable
    (hs'.comp hmp.measurable).aemeasurable).trans ?_
  rw [← Measure.map_map hs' hmp.measurable,hmp.map_eq]
  exact Measure.map_prod_map _ _ hs hs'

end LPP.Evolution
