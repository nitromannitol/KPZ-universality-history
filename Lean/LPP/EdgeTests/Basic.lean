module

public import LPP.SlopeCycle.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The input and output coordinates in Lemma 14.2, pp. 161–162 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

/-- The parameter r is the localization radius, half the radius used
in the statement of Lemma 14.2. -/
structure Window (r : ℝ) (O : Finset ↥S) (x a b y : S) : Prop where
  radius : 1 ≤ r
  start : a ∈ O
  finish : b ∈ O
  inside : ∀ i ∈ O, (a:ℝ) ≤ (i:ℝ) ∧ (i:ℝ) ≤ (b:ℝ)
  left : (x:ℝ) = a - 4*r
  right : (y:ℝ) = b + 4*r

abbrev Sample (S : Finset ℝ) := Curve × Family S
abbrev Data (O : Finset ↥S) := (ℝ × ℝ) × (↥O → ℝ)

def B (w : Sample S) (u : ℝ) : ℝ := input 0 w.1 u

def d (hh : 0 < h) (r : ℝ) (i : S) (w : Sample S) :=
  truncated r (kh hh (w.2 (some i))) (input 0 w.1) i

def output (hh : 0 < h) (r : ℝ) (i : S) (w : Sample S) := B w i + d hh r i w

/-- In the second test the two exterior input values are also evolved. -/
def observe (hh : 0 < h) (r : ℝ) (O : Finset ↥S) (x a b y : S)
    (e : Bool) (w : Sample S) : Data O :=
  ((output hh r a w - (if e then output hh r x w else B w x),
    (if e then output hh r y w else B w y) - output hh r b w),
    fun i => output hh r i.val w - output hh r a w)

def phase (ξ t : ℝ) : ℂ := Complex.exp (Complex.I * ((ξ*t:ℝ) : ℂ))

def test (ψ : (↥O → ℝ) → ℂ) (ξ ζ : ℝ) (w : Data O) :=
  phase ξ w.1.1 * phase ζ w.1.2 * ψ w.2

def transform (W : ProbabilityMeasure Curve) (Q : ProbabilityMeasure (Family S))
    (hh : 0 < h) (r : ℝ) (O : Finset ↥S) (x a b y : S)
    (ψ : (↥O → ℝ) → ℂ) (ξ ζ : ℝ) (e : Bool) : ℂ :=
  ∫ w, test (O:=O) ψ ξ ζ (observe hh r O x a b y e w) ∂joint W Q

def leftFactor (hh : 0 < h) (r : ℝ) (x : S) (ξ : ℝ) (e : Bool) (w : Sample S) :=
  phase ξ (B w (x+r) - B w x - (if e then d hh r x w else 0))

def rightFactor (hh : 0 < h) (r : ℝ) (y : S) (ζ : ℝ) (e : Bool) (w : Sample S) :=
  phase ζ (B w y - B w (y-r) + (if e then d hh r y w else 0))

@[fun_prop] theorem measurable_phase (ξ : ℝ) : Measurable (phase ξ) := by
  unfold phase
  fun_prop

theorem norm_phase (ξ t : ℝ) : ‖phase ξ t‖ = 1 := by
  simp [phase,Complex.norm_exp]

theorem phase_add (ξ u v : ℝ) : phase ξ (u+v) = phase ξ u * phase ξ v := by
  simp only [phase,mul_add,Complex.ofReal_add,Complex.exp_add]

end LPP.EdgeTests
