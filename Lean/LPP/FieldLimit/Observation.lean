module

public import LPP.LimitCut.Point
public import LPP.TightGrid.Closed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Finite observations on the lattice and on continuous fields -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.FieldLimit
open Landscape

open TightGrid LimitCut

variable {ι : Type*}

def sample (p : ι → Domain) (M : Landscape.Field) (i : ι) : ℝ := M (p i)

def start (N : ℕ) (v β : ℝ) (x : Domain) := snap N v β x.val.1.1 x.val.1.2

def finish (N : ℕ) (v β : ℝ) (x : Domain) := snap N v β x.val.2.1 x.val.2.2

def obs (N : ℕ) (v α β d b : ℝ) (p : ι → Domain) (ω : Site → ℝ) (i : ι) : ℝ :=
  value N α d b ω (start N v β (p i)) (finish N v β (p i))

@[fun_prop] theorem continuous_sample (p : ι → Domain) : Continuous (sample p) :=
  continuous_pi fun _ => continuous_eval_const _

@[fun_prop] theorem measurable_sample (p : ι → Domain) : Measurable (sample p) :=
  Measurable.of_eval fun _ => (continuous_eval_const _).measurable

@[fun_prop] theorem continuous_obs (N : ℕ) (v α β d b : ℝ) (p : ι → Domain) :
    Continuous (obs N v α β d b p) := continuous_pi fun _ => continuous_value ..

@[fun_prop] theorem measurable_obs (N : ℕ) (v α β d b : ℝ) (p : ι → Domain) :
    Measurable (obs N v α β d b p) := Measurable.of_eval fun _ => (continuous_value ..).measurable

end LPP.FieldLimit
