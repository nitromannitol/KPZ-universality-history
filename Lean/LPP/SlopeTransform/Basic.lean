module

public import LPP.LocalChange.Tail
public import LPP.BrownianTilt.Pieces
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The local transform and its Gaussian weights, pp. 159–160 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.SlopeTransform
open Landscape ParabolicBox Evolution HeightChange LocalChange TwoSided BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r s y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

def Z (r : ℝ) (p q : ℂ) (x y : ℝ) : ℂ :=
  Complex.exp ((p*x+q*y)/2 - r*(p^2+q^2)/4)

def term (r : ℝ) (p q : ℂ) (x y d : ℝ) : ℂ :=
  Z r p q x y * Complex.exp ((p-q)*d/2)

def weightR (r p q x y : ℝ) := Real.exp ((p*x+q*y)/2 - r*(p^2+q^2)/4)

theorem Z_real (r p q x y : ℝ) : Z r p q x y = (weightR r p q x y : ℂ) := by
  unfold Z weightR
  push_cast
  rfl

def Moments {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (r : ℝ) (L R : Ω → ℝ) : Prop :=
  ∀ p q : ℝ, Integrable (fun w => weightR r p q (L w) (R w)) P ∧
    (∫ w, weightR r p q (L w) (R w) ∂P) = 1

abbrev Sample := Curve × Landscape.Field

/-- The two increments are oriented from left to right. -/
def left (r : ℝ) (w : Sample) := input 0 w.1 0 - input 0 w.1 (-r)
def right (r : ℝ) (w : Sample) := input 0 w.1 r - input 0 w.1 0

def change (hh : 0 < h) (r : ℝ) (w : Sample) :=
  truncated r (kh hh w.2) (input 0 w.1) 0

@[fun_prop] theorem measurable_left (r : ℝ) : Measurable (left r) := by
  unfold left
  simp only [input_apply]
  fun_prop

@[fun_prop] theorem measurable_right (r : ℝ) : Measurable (right r) := by
  unfold right
  simp only [input_apply]
  fun_prop

theorem measurable_change (hh : 0 < h) (hr : 0 ≤ r) : Measurable (change hh r) :=
  (measurable_truncated hr 0).comp (((continuous_input 0).measurable.comp measurable_fst).prodMk
    ((StripLaw.continuous_kh hh).measurable.comp measurable_snd))

/-- The radius s used in the Gaussian factor can be larger than the
localization radius r. Only the marginal of one copy is needed. -/
def J (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field) (hh : 0 < h)
    (s r : ℝ) (p q : ℂ) :=
  ∫ w, term s p q (left s w) (right s w) (change hh r w) ∂WK W ν

def Jr (W : ProbabilityMeasure Curve) (ν : ProbabilityMeasure Landscape.Field) (hh : 0 < h)
    (r : ℝ) := J W ν hh r r

end LPP.SlopeTransform
