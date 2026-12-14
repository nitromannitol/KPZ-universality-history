module

public import LPP.EdgeTests.Middle
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-! # Exact factorization at low and high frequencies, pp. 161–162 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family Coupled zones)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε u v : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

variable {ψ : (↥O → ℝ) → ℂ}

theorem test_split (hh : 0 < h) (r : ℝ) (x a b y : S) (u v ξ ζ : ℝ)
    (e : Bool) (w : Sample S) :
    test (O := O) ψ ξ ζ (observe hh r O x a b y e w) =
      phase ξ (left hh r x u e w) * phase ζ (right hh r y v e w) *
        test ψ ξ ζ (middle hh r O a b u v w) := by
  rw [observe_split hh r O x a b y u v]
  simp only [test,phase_add]
  ring

theorem split_at (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q) (hw : Window r O x a b y)
    (hc : Cuts r x a b y u v) (hψ : Measurable ψ) (ξ ζ : ℝ) (e : Bool) :
    transform W Q hh r O x a b y ψ ξ ζ e =
      (∫ w, phase ξ (left hh r x u e w) ∂joint W Q) *
      (∫ w, phase ζ (right hh r y v e w) ∂joint W Q) *
      (∫ w, test ψ ξ ζ (middle hh r O a b u v w) ∂joint W Q) := by
  let F : Fin 3 → Sample S → ℂ := ![
    phase ξ ∘ left hh r x u e,
    phase ζ ∘ right hh r y v e,
    test ψ ξ ζ ∘ middle hh r O a b u v]
  have hr : 0 ≤ r := zero_le_one.trans hw.radius
  have hm (i : Fin 3) : Measurable (F i) := by
    fin_cases i
    · exact (measurable_phase ξ).comp (measurable_left hh hr x u e)
    · exact (measurable_phase ζ).comp (measurable_right hh hr y v e)
    exact (measurable_test hψ ξ ζ).comp (measurable_middle hh hr O a b u v)
  let R := regions r O x y u v
  have h₀ (w : Sample S) : F 0 (R 0 w) = phase ξ (left hh r x u e w) :=
    congrArg (phase ξ) (left_piece hh hw hc e w)
  have h₁ (w : Sample S) : F 1 (R 1 w) = phase ζ (right hh r y v e w) :=
    congrArg (phase ζ) (right_piece hh hw hc e w)
  have h₂ (w : Sample S) : F 2 (R 2 w) = test ψ ξ ζ (middle hh r O a b u v w) :=
    congrArg (test ψ ξ ζ) (middle_piece hh hw hc w)
  have hi : iIndepFun R (joint W Q) := independent_regions hW hQ hw hc
  have he := hi.integral_fun_prod_comp (f := F)
    (fun i => (measurable_regions r O x y u v i).aemeasurable)
    (fun i => (hm i).aestronglyMeasurable)
  simp only [Fin.prod_univ_three,h₀,h₁,h₂] at he
  unfold transform
  simp_rw [test_split hh r x a b y u v]
  exact he

theorem split_low (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q) (hw : Window r O x a b y)
    (hψ : Measurable ψ) (ξ ζ : ℝ) :
    ∃ m : ℂ, ∀ e : Bool, transform W Q hh r O x a b y ψ ξ ζ e =
      (∫ w, leftFactor hh r x ξ e w ∂joint W Q) *
      (∫ w, rightFactor hh r y ζ e w ∂joint W Q) * m :=
  ⟨_,fun e => split_at hW hQ hw (cuts_low hw) hψ ξ ζ e⟩

theorem split_high (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q) (hw : Window r O x a b y)
    (hψ : Measurable ψ) (hb : ∀ t, ‖ψ t‖ ≤ 1) (ξ ζ : ℝ) :
    ∃ m : ℂ, ‖m‖ ≤ 1 ∧ transform W Q hh r O x a b y ψ ξ ζ false =
      (∫ w, phase ξ (B w (a-r) - B w x) ∂joint W Q) *
      (∫ w, phase ζ (B w y - B w (b+r)) ∂joint W Q) * m := by
  refine ⟨∫ w, test ψ ξ ζ (middle hh r O a b (a-r) (b+r) w) ∂joint W Q,?_,?_⟩
  · refine (norm_integral_le_of_norm_le_const (C := 1) (ae_of_all _ fun w =>
      norm_test hb ξ ζ _)).trans (by simp)
  simpa only [left,right,Bool.false_eq_true,ite_false,sub_zero,add_zero] using
    split_at hW hQ hw (cuts_high hw) hψ ξ ζ false

end LPP.EdgeTests
