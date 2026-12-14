module

public import LPP.DVStrip.Agreement
public import LPP.DVStrip.Probability
import Mathlib.Tactic.Positivity

/-! # Strip localization in the exponential scaling, pp. 154–155 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.DVStrip
open Landscape Layer TightGrid FieldLimit StripLaw StripGrid LimitCut

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h r y x z t : ℝ} {N : ℕ} {a b w i : Site} {ω η : Site → ℝ}

theorem good (hb : LandscapeBounds.Bounds ν) (hi : DV.Input ν) :
    StripLaw.Good DV.weights (1/2) 2 1 0 2 := by
  obtain ⟨P,hp⟩ := hi
  obtain ⟨C,c,hC,hc,ht⟩ := hb.exit_tail
  refine ⟨C+1,c,by positivity,hc,?_⟩
  intro h hh r hr y
  have he := (ht r hr y).trans_lt
    (mul_lt_mul_of_pos_right (lt_add_one C) (Real.exp_pos _))
  filter_upwards [bad_bound hp hb hh hr he,agreement hh hr y] with n hn ha
  exact ⟨(bad n h r y)ᶜ,(measurableSet_bad ..).compl,by rwa [compl_compl],ha⟩

end LPP.DVStrip
