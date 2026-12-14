module

public import LPP.PieceTest.Basic
public import LPP.Directional.Fiber
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A stationary witness above an ordinary array with a quantitative error -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open scoped ProbabilityTheory

/-- This works even for an uncountable conjunction of conditions on the
witness. We use a measurable superset of the exceptional set of states. -/
theorem fiber_bound {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    [StandardBorelSpace Ω] [Nonempty Ω] [MeasurableEq E]
    {ν : Measure Ω} [IsProbabilityMeasure ν] {P : Measure E} [IsProbabilityMeasure P]
    {w : Ω → E} (hw : MeasurePreserving w ν P) (A : Ω → Prop) :
    P.real {b | ¬∃ s, w s = b ∧ A s} ≤ ν.real {s | ¬A s} := by
  let S := toMeasurable ν {s | ¬A s}
  have hs : MeasurableSet S := measurableSet_toMeasurable ..
  let κ := condDistrib id w ν
  have hk : κ ∘ₘ P = ν := by
    have h := condDistrib_comp_map hw.measurable.aemeasurable (aemeasurable_id (μ:=ν))
    rwa [hw.map_eq,Measure.map_id] at h
  let T := {b | 1 ≤ κ b S}
  have ht : MeasurableSet T := measurableSet_le measurable_const (κ.measurable_coe hs)
  have hsub : {b | ¬∃ s, w s = b ∧ A s} ≤ᵐ[P] T := by
    filter_upwards [fiber_full hw (ae_of_all _ fun _ => True.intro)] with b hb ha
    have hi : (univ : Set Ω) ≤ᵐ[κ b] S := by
      filter_upwards [hb] with s h _
      exact subset_toMeasurable _ _ (show s ∈ {s | ¬ A s} from fun he => ha ⟨s,h.1,he⟩)
    exact (show 1 ≤ κ b univ by simp).trans (measure_mono_ae hi)
  have he : P T ≤ ν S := by
    rw [← hk,Measure.bind_apply hs κ.aemeasurable,← setLIntegral_one,← lintegral_indicator ht]
    refine lintegral_mono fun b => ?_
    by_cases hb : b ∈ T
    · rw [indicator_of_mem hb]
      exact hb
    rw [indicator_of_notMem hb]
    exact bot_le
  have he' : ν S = ν {s | ¬A s} := measure_toMeasurable ..
  exact ENNReal.toReal_mono (measure_ne_top _ _) ((measure_mono_ae hsub).trans (he.trans_eq he'))

end LPP.PieceTest
