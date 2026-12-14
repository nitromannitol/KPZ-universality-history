module

public import LPP.TwoSided.Symmetry
public import LPP.TwoSided.Existence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Scaling and reflection invariance of the continuous Brownian law -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

theorem scale_law (hr : 0 < r) : law.map (scale r) = law :=
  isBrownian_law.scale_eq hr

theorem reflect_law : law.map reflect = law :=
  isBrownian_law.reflect_eq

end LPP.TwoSided
