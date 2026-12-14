module

public import LPP.SlopeCycle.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The Cameron–Martin factor for two consecutive intervals -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.SlopeCycle
open Landscape Evolution TwoSided ParabolicBox HeightChange BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h r a b x y z p q s : ℝ}

def contrast (p q s X Y Z : ℝ) : ℝ :=
  (p-q)/2 * X + (q-s)/2 * Y + (s-p)/2 * Z

def bend (x y z p q s : ℝ) : Curve :=
  (q-p) • ramp x y + (s-p) • ramp y z

def action (x y z p q s : ℝ) (w : Curve) : ℝ :=
  (q-p)*increment x y w + (s-p)*increment y z w

def energy (x y z p q s : ℝ) : ℝ :=
  (q-p)^2*(y-x) + (s-p)^2*(z-y)

theorem tilt (hW : IsBrownian W) (hxy : x ≤ y) (hyz : y ≤ z) (p q s : ℝ) :
    Tilt (W : Measure Curve) (move (bend x y z p q s)) (action x y z p q s)
      (energy x y z p q s) := by
  refine move_add (scaled hW hxy (q-p)) (scaled hW hyz (s-p)) ?_
  intro c w
  rw [increment_fixed hyz (.inl le_rfl)]

def tiltScale : ℝ := Real.sqrt 2/2

theorem tilted_input (x y z p q s : ℝ) (w : Curve) :
    input p (move (bend x y z p q s) tiltScale w) = input 0 w + drift x y z p q s := by
  ext t
  have he : Real.sqrt 2*tiltScale = 1 := by
    unfold tiltScale
    rw [← mul_div_assoc,Real.mul_self_sqrt (by norm_num)]
    norm_num
  change Real.sqrt 2*(w t+tiltScale*(bend x y z p q s t))+p*t =
    Real.sqrt 2*w t+0*t+(p*t+bend x y z p q s t)
  rw [mul_add,← mul_assoc,he]
  ring

/-- The normalization is deterministic and will cancel under stationarity. -/
def normalizer (x y z p q s : ℝ) : ℝ :=
  contrast p q s (p*x) (p*y) (p*z) + tiltScale^2 * energy x y z p q s / 2

def factor (x y z p q s : ℝ) (f : Curve) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (contrast p q s (f x) (f y) (f z) - normalizer x y z p q s))

@[fun_prop] theorem measurable_factor (x y z p q s : ℝ) : Measurable (factor x y z p q s) := by
  unfold factor contrast
  fun_prop

theorem factor_input (x y z p q s : ℝ) (w : Curve) :
    factor x y z p q s (input p w) =
      weight tiltScale (energy x y z p q s) (action x y z p q s w) := by
  simp only [factor,BrownianTilt.weight,normalizer,contrast,input_apply,action,increment,tiltScale]
  congr 2
  ring

theorem factor_pinned {f g : Curve} {K : Sheet} {x y z p q s : ℝ}
    (hg : ∀ t : ℝ, g t = A K f t - A K f 0) :
    factor x y z p q s g = factor x y z p q s f *
      ENNReal.ofReal (Real.exp (contrast p q s (D K f x) (D K f y) (D K f z))) := by
  unfold factor
  rw [← ENNReal.ofReal_mul (Real.exp_pos _).le,← Real.exp_add]
  simp only [hg,D,contrast]
  congr 2
  ring

end LPP.SlopeCycle
