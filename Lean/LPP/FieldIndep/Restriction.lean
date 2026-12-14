module

public import LPP.Landscape.Reference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Restriction of a continuous field to the pairs inside a time interval -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.FieldIndep

open Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ι : Type*}

/-- Pairs of positive duration with both endpoints in the closed time interval. -/
def inInterval (s t : ℝ) : Set Domain :=
  {z | s ≤ z.val.1.1 ∧ z.val.2.1 ≤ t}

theorem isClosed_inInterval (s t : ℝ) : IsClosed (inInterval s t) :=
  (isClosed_le continuous_const continuous_subtype_val.fst.fst).inter
    (isClosed_le continuous_subtype_val.snd.fst continuous_const)

instance (s t : ℝ) : LocallyCompactSpace (inInterval s t) :=
  (isClosed_inInterval s t).locallyCompactSpace

def restrict (s t : ℝ) (M : Landscape.Field) : C(inInterval s t,ℝ) :=
  M.comp ⟨Subtype.val,continuous_subtype_val⟩

theorem continuous_restrict (s t : ℝ) : Continuous (restrict s t) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact continuous_fst.eval (continuous_subtype_val.comp continuous_snd)

theorem independent_of_eval {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {T : ι → Type*} [∀ i, TopologicalSpace (T i)] [∀ i, SecondCountableTopology (T i)]
    [∀ i, LocallyCompactSpace (T i)] {F : ∀ i, Ω → C(T i,ℝ)}
    (h : iIndepFun (fun i ω (t : T i) => F i ω t) P) :
    iIndepFun F P := by
  rw [iIndepFun_iff_iIndep] at h ⊢
  simp only [MeasurableSpace.pi,ContinuousMap.measurableSpace_eq_iSup_comap_eval,
    MeasurableSpace.comap_iSup,MeasurableSpace.comap_comp,Function.comp_def] at h ⊢
  exact h

end LPP.FieldIndep
