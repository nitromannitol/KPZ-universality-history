module

public import LPP.StripLaw.Basic
public import LPP.FieldIndep.Coordinates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Independent fresh randomness outside a common strip, p. 149 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StripLaw

open Landscape TightGrid LimitCut

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b h r y : ℝ}
  {N : ℕ} {S : Finset ℝ}

abbrev Family (S : Finset ℝ) := Option ↥S → Landscape.Field

/-- The source is a single countable product. Disjoint coordinate sets
supply one common array and one fresh array per requested endpoint. -/
def address (S : Finset ℝ) : Option ↥S × Site ↪ Site := by
  let e := (nonempty_embedding_nat (Option ↥S × Site)).some
  exact ⟨fun x => (e x,0),fun _ _ h => e.injective (Int.ofNat_inj.mp (congrArg Prod.fst h))⟩

open scoped Classical in
def source (N : ℕ) (v β h r : ℝ) (i : Option ↥S) (a : Site) : Option ↥S :=
  match i with
  | none => none
  | some y => if a ∈ strip N v β h r y then none else some y

def key (N : ℕ) (v β h r : ℝ) (i : Option ↥S) (a : Site) : Site :=
  address S (source N v β h r i a,a)

def array (N : ℕ) (v β h r : ℝ) (i : Option ↥S) (ω : Site → ℝ) (a : Site) : ℝ :=
  ω (key N v β h r i a)

theorem array_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ] (N : ℕ) (v β h r : ℝ)
    (i : Option ↥S) : MeasurePreserving (array N v β h r i) (iid μ) (iid μ) := by
  have hi : Function.Injective (key N v β h r i) :=
    fun _ _ he => congrArg Prod.snd ((address S).injective he)
  exact ⟨Measurable.of_eval fun _ => measurable_pi_apply _,
    Measure.map_infinitePi_infinitePi_of_inj (P:=fun _ : Site => μ) hi⟩

theorem array_eqOn (N : ℕ) (v β h r : ℝ) (y : S) (ω : Site → ℝ) :
    EqOn (array N v β h r (S:=S) none ω) (array N v β h r (some y) ω)
      (strip N v β h r y) := by
  intro a ha
  simp only [array,key,source,ite_eq_left ha]

def copies (N : ℕ) (v α β d b h r : ℝ) (S : Finset ℝ) (ω : Site → ℝ) : Family S :=
  fun i => interpolant N v α β d b (array N v β h r i ω)

theorem measurable_copies (N : ℕ) (v α β d b h r : ℝ) (S : Finset ℝ) :
    Measurable (copies N v α β d b h r S) := by
  refine Measurable.of_eval fun i => (continuous_interpolant ..).measurable.comp ?_
  exact Measurable.of_eval fun _ => measurable_pi_apply _

def joint (μ : Measure ℝ) [IsProbabilityMeasure μ] (N : ℕ) (v α β d b h r : ℝ)
    (S : Finset ℝ) : ProbabilityMeasure (Family S) :=
  ProbabilityMeasure.map ⟨iid μ,inferInstance⟩ (copies N v α β d b h r S)

theorem marginal (μ : Measure ℝ) [IsProbabilityMeasure μ] (N : ℕ)
    (v α β d b h r : ℝ) (i : Option ↥S) :
    (joint μ N v α β d b h r S).map (fun M => M i) = fieldLaw μ v α β d b N := by
  apply ProbabilityMeasure.toMeasure_injective
  change ((iid μ).map (copies N v α β d b h r S)).map (fun M => M i) = _
  rw [Measure.map_map (measurable_pi_apply i) (measurable_copies ..),fieldLaw_eq]
  change (iid μ).map (interpolant N v α β d b ∘ array N v β h r i) = _
  rw [← Measure.map_map (continuous_interpolant ..).measurable
    (array_preserving μ N v β h r i).measurable,(array_preserving μ N v β h r i).map_eq]

end LPP.StripLaw
