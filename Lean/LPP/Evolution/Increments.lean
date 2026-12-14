module

public import LPP.Evolution.Proposition

/-! # Pinning the profile evolved from Brownian data at the origin -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

def increments (hh : 0 < h) (m : ℝ) (z : Curve × Landscape.Field) : Curve :=
  out hh (input m z.1) z.2 - ContinuousMap.const ℝ (out hh (input m z.1) z.2 0)

@[simp] theorem increments_apply (hh : 0 < h) (m : ℝ) (z : Curve × Landscape.Field) (y : ℝ) :
    increments hh m z y =
      out hh (input m z.1) z.2 y - out hh (input m z.1) z.2 0 := rfl

@[fun_prop] theorem measurable_increments (hh : 0 < h) (m : ℝ) :
    Measurable (increments hh m) := by
  rw [ContinuousMap.measurable_iff_eval]
  intro y
  have he (t : ℝ) := (continuous_eval_const (F:=Curve) t).measurable.comp
    (measurable_out_input hh m)
  exact (he y).sub (he 0)

end LPP.Evolution
