module

public import LPP.EdgeTests.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Measurability of the finite observations in Lemma 14.2 -/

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

@[fun_prop] theorem measurable_B (u : ℝ) : Measurable (fun w : Sample S => B w u) := by
  simp only [B,input_apply]
  fun_prop

@[fun_prop] theorem measurable_d (hh : 0 < h) (hr : 0 ≤ r) (i : S) :
    Measurable (d hh r i) :=
  (LocalChange.measurable_truncated hr i).comp
    (((continuous_input 0).measurable.comp measurable_fst).prodMk
      ((StripLaw.continuous_kh hh).measurable.comp
        ((measurable_pi_apply (some i)).comp measurable_snd)))

@[fun_prop] theorem measurable_output (hh : 0 < h) (hr : 0 ≤ r) (i : S) :
    Measurable (output hh r i) := (measurable_B i).add (measurable_d hh hr i)

theorem measurable_observe (hh : 0 < h) (hr : 0 ≤ r) (O : Finset ↥S) (x a b y : S)
    (e : Bool) : Measurable (observe hh r O x a b y e) := by
  unfold observe
  cases e <;> simp <;> fun_prop

theorem measurable_test {ψ : (↥O → ℝ) → ℂ} (hψ : Measurable ψ) (ξ ζ : ℝ) :
    Measurable (test (O:=O) ψ ξ ζ) := by
  unfold test
  fun_prop

theorem norm_test {ψ : (↥O → ℝ) → ℂ} (hb : ∀ t, ‖ψ t‖ ≤ 1) (ξ ζ : ℝ) (w : Data O) :
    ‖test (O:=O) ψ ξ ζ w‖ ≤ 1 := by
  simpa only [test,norm_mul,norm_phase,one_mul] using hb w.2

theorem measurable_leftFactor (hh : 0 < h) (hr : 0 ≤ r) (x : S) (ξ : ℝ) (e : Bool) :
    Measurable (leftFactor hh r x ξ e) := by
  unfold leftFactor
  cases e <;> simp <;> fun_prop

theorem measurable_rightFactor (hh : 0 < h) (hr : 0 ≤ r) (y : S) (ζ : ℝ) (e : Bool) :
    Measurable (rightFactor hh r y ζ e) := by
  unfold rightFactor
  cases e <;> simp <;> fun_prop

end LPP.EdgeTests
