module

public import LPP.EdgeTests.Exact
public import LPP.NormalizedEquilibrium.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Comparison of the fully evolved observations against one Brownian law -/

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

open NormalizedEquilibrium (pinned measurable_pinned stationary ae_pinned)
variable {ψ : (↥O → ℝ) → ℂ} {C c : ℝ}

def common (W : ProbabilityMeasure Curve) (O : Finset ↥S) (x a b y : S)
    (ψ : (↥O → ℝ) → ℂ) (ξ ζ : ℝ) :=
  ∫ w : Curve, test (O:=O) ψ ξ ζ (differences O x a b y w) ∂(W.map (input 0) : Measure Curve)

theorem exact_eq (hW : IsBrownian W) (ht : T3 ν) (hq : StripLaw.Coupled ν hh r ε Q)
    (x a b y : S) (hψ : Measurable ψ) (ξ ζ : ℝ) :
    (∫ w, test (O:=O) ψ ξ ζ (exactData hh O x a b y w) ∂joint W Q) =
      common W O x a b y ψ ξ ζ := by
  let F := fun w : Curve => test (O:=O) ψ ξ ζ (differences O x a b y w)
  have hm : Measurable F := by
    refine (measurable_test hψ ξ ζ).comp (show Measurable
      (fun w : Curve => differences O x a b y w) from ?_)
    unfold differences
    fun_prop
  have hp := LocalChange.project W hq none
  let H := pinned hh 0 ∘ LocalChange.select (S:=S) none
  have hH : MeasurePreserving H (joint W Q) (W.map (input 0) : Measure Curve) :=
    (show MeasurePreserving (pinned hh 0) (WK W ν) (W.map (input 0) : Measure Curve)
      from ⟨measurable_pinned ..,stationary ht hW hh 0⟩).comp hp
  change _ = ∫ w, F w ∂(W.map (input 0) : Measure Curve)
  rw [← hH.map_eq,integral_map hH.measurable.aemeasurable hm.aestronglyMeasurable]
  refine integral_congr_ae ?_
  filter_upwards [hp.quasiMeasurePreserving.ae (ae_pinned ht hW hh 0)] with w hw
  have he (i j : S) : H w i - H w j = actual hh i w - actual hh j w := by
    change pinned hh 0 (LocalChange.select none w) i - pinned hh 0 (LocalChange.select none w) j = _
    rw [hw,hw,sub_sub_sub_cancel_right]
    rfl
  simp only [F,differences,he,exactData]

theorem bounded_comparison {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {F G : Ω → ℂ} {E : Set Ω}
    (hf : Measurable F) (hg : Measurable G) (hF : ∀ w, ‖F w‖ ≤ 1)
    (hG : ∀ w, ‖G w‖ ≤ 1) (he : ∀ w ∉ E, F w = G w) :
    ‖(∫ w, F w ∂P) - (∫ w, G w ∂P)‖ ≤ 2 * P.real E := by
  rw [← integral_sub (Integrable.of_bound hf.aestronglyMeasurable 1 (.of_forall hF))
    (Integrable.of_bound hg.aestronglyMeasurable 1 (.of_forall hG)),
    ← setIntegral_eq_integral_of_forall_compl_eq_zero
      (s:=E) (fun w hw => sub_eq_zero.mpr (he w hw))]
  exact norm_setIntegral_le_of_norm_le_const (measure_lt_top _ _) fun w _ =>
    (norm_sub_le ..).trans ((add_le_add (hF w) (hG w)).trans_eq (by norm_num))

theorem to_common (hW : IsBrownian W) (ht : T3 ν)
    (hq : LocalChange.Coupling W ν hh r 5 C c Q) (hw : Window r O x a b y)
    (hψ : Measurable ψ) (hb : ∀ z, ‖ψ z‖ ≤ 1) (ξ ζ : ℝ) :
    ‖transform W Q hh r O x a b y ψ ξ ζ true - common W O x a b y ψ ξ ζ‖ ≤
      2 * ((insert x (insert y O)).card * (C * Real.exp (-c*r))) := by
  rw [← exact_eq hW ht hq.strip x a b y hψ]
  refine (bounded_comparison
    ((measurable_test hψ ξ ζ).comp (measurable_observe hh (zero_le_one.trans hw.radius) O x a b y true))
    ((measurable_test hψ ξ ζ).comp (measurable_exactData hh O x a b y)) (fun _ => norm_test hb ..)
    (fun _ => norm_test hb ..) ?_).trans (mul_le_mul_of_nonneg_left
      (bad_bound hq (insert x (insert y O))) zero_le_two)
  intro w hg
  exact congrArg (test (O:=O) ψ ξ ζ) (observe_eq hw hg)

end LPP.EdgeTests
