module

public import LPP.ProfileMeasure.Basic
public import LPP.TwoSided.Gaussian
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Weighted neighborhoods and height shifts of pinned curves, p. 169 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianSupport

open Evolution TwoSided

variable {W : ProbabilityMeasure Curve} {f g : Curve} {a b ε δ : ℝ}

def ball (f : Curve) (ε : ℝ) : Set Curve :=
  {g | ∀ x : ℝ, |g x - f x| ≤ ε * (1 + |x|)}

theorem isClosed_ball (f : Curve) (ε : ℝ) : IsClosed (ball f ε) := by
  rw [ball,ofPred_forall]
  exact isClosed_iInter fun x =>
    isClosed_le ((continuous_eval_const x).sub continuous_const).abs continuous_const

theorem measurableSet_ball (f : Curve) (ε : ℝ) : MeasurableSet (ball f ε) :=
  (isClosed_ball f ε).measurableSet

theorem ball_triangle {w : Curve} (hf : w ∈ ball f ε) (hg : f ∈ ball g δ) :
    w ∈ ball g (ε+δ) := by
  intro x
  rw [add_mul]
  exact (abs_sub_le (w x) (f x) (g x)).trans (add_le_add (hf x) (hg x))

def clip (a b x : ℝ) := min b (max a x)

def ramp (a b : ℝ) : Curve :=
  ⟨fun x => clip a b x - clip a b 0,by unfold clip; fun_prop⟩

@[simp] theorem ramp_apply (a b x : ℝ) : ramp a b x = clip a b x - clip a b 0 := rfl

def increment (a b : ℝ) (w : Curve) : ℝ := w b - w a

def residual (a b : ℝ) (w : Curve) : Curve :=
  ⟨fun x => w x - (ramp a b x / (b-a)) * increment a b w,by fun_prop⟩

@[fun_prop] theorem continuous_increment (a b : ℝ) : Continuous (increment a b) :=
  (continuous_eval_const b).sub (continuous_eval_const a)

@[fun_prop] theorem continuous_residual (a b : ℝ) : Continuous (residual a b) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun z : Curve × ℝ =>
    z.1 z.2 - (ramp a b z.2 / (b-a)) * increment a b z.1)
  fun_prop

end LPP.BrownianSupport
