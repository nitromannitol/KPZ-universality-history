module

public import LPP.ExpJoint.Weak
public import LPP.Burke.InputLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Joint convergence and reversal of the reference evolution, pp. 157–158 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ExpJoint
open Landscape Layer TightGrid Burke ExpTight
open Evolution (Curve)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h x y a b ε : ℝ} {n : ℕ} {i j : ℤ} {k : ℕ → ℕ}

theorem joint (hi : DV.Input ν) (hT : ParabolicBox.T2 ν)
    (hW : TwoSided.IsBrownian W) (hh : 0 < h) :
    Tendsto (fun n => Burke.pairLaw n h (1/2)) atTop (𝓝 (ProfileMeasure.pinnedProbability W ν h)) :=
  pair_limit hi hT hW hh (Burke.input_limit hW)

theorem symmetric (hi : DV.Input ν) (hT : ParabolicBox.T2 ν)
    (hW : TwoSided.IsBrownian W) (hh : 0 < h) :
    ProfileMeasure.Symmetric W ν h :=
  symmetric_of_input hi hT hW hh (Burke.input_limit hW)

end LPP.ExpJoint
