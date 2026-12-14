module

public import LPP.DV.Interpolation
public import LPP.Wedge.Laws
public import LPP.LandscapeBounds.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The reference field as a weak limit and its interval restrictions, §14.2 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.DV
open Landscape FieldLimit Layer TightGrid

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}


theorem Input.field_limit (hi : Input ν) :
    Tendsto (fieldLaw weights (1/2) 2 1 0 2) atTop (𝓝 ν) := by
  obtain ⟨P,hP⟩ := hi
  have h₁ : P.map Prod.snd = ν := ProbabilityMeasure.toMeasure_injective hP.landscape
  have h₂ (n : ℕ) : P.map (fun p => p.1 n) = FieldLimit.environment weights :=
    ProbabilityMeasure.toMeasure_injective (hP.environment n)
  let F n (p : Sample) := interpolant n (1/2) 2 1 0 2 (p.1 n)
  have hm n : Measurable (F n) := (continuous_interpolant ..).measurable.comp
    ((measurable_pi_apply n).comp measurable_fst)
  have h := Wedge.map_limit hm measurable_snd
    (hP.convergence.mono fun _ hc => hc.interpolants)
  rw [h₁] at h
  refine h.congr' (.of_forall fun n => ?_)
  refine Eq.trans ?_ (congrArg (fun Q => ProbabilityMeasure.map Q
    (interpolant n (1/2) 2 1 0 2)) (h₂ n))
  exact (FieldIndep.map_map (P:=P) (f:=fun p : Sample => p.1 n)
    (g:=interpolant n (1/2) 2 1 0 2) ((measurable_pi_apply n).comp measurable_fst)
    (continuous_interpolant ..).measurable).symm

theorem Input.t1 {airy : ProbabilityMeasure Sheet} (hi : Input ν)
    (hL : IsLandscape airy ν) (hb : LandscapeBounds.Bounds ν) : T1 ν := by
  have h := hi.field_limit
  exact ⟨FieldLimit.translation (k:=id) tendsto_id zero_lt_one h,hb.reversal,
    fun {_} => FieldIndep.independent (k:=id) tendsto_id zero_lt_one h,hL.composition⟩

theorem Input.t4_of_good (hi : Input ν)
    (hg : StripLaw.Good weights (1/2) 2 1 0 2) : StripLaw.T4 ν :=
  StripLaw.t4 (k:=id) hg tendsto_id zero_lt_one hi.field_limit

end LPP.DV
