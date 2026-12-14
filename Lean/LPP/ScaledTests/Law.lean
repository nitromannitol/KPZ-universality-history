module

public import LPP.ScaledTests.Basic
public import LPP.Switching.Tests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The exact change of variables in the finite tests, p. 168 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ScaledTests
open Landscape ParabolicBox Evolution HeightChange TwoSided BarrierLength

variable {W P Q : ProbabilityMeasure Curve} {ν τ M : ProbabilityMeasure Landscape.Field}
    {δ ε r c u v t : ℝ} {l g : Curve}

open NormalizedEquilibrium (pull pull_preserving zoom_pull ae_A)
open Switching (bothTests)

theorem input_at (hr : 0 < rho δ) (w : Noise) (x : ℝ) :
    input 0 w.1 x = B (pull (rho δ) w) (rho δ ^ 2 * x) / rho δ := by
  have he := zoom_pull hr 0 w.1
  rw [zero_div] at he
  exact (DFunLike.congr_fun he x).symm

theorem output_at (hW : IsBrownian W) (ht : T3 ν) (hd : 0 < δ) :
    ∀ᵐ w ∂WK W ν, ∀ x : ℝ, HeightChange.A (kh hd w.2) (input 0 w.1) x =
      output δ (pull (rho δ) w) (rho δ ^ 2 * x) / rho δ := by
  filter_upwards [ae_A ht hW hd 0] with w hw
  intro x
  rw [hw x,zero_div,output,evolve_of_pos hd]
  rfl

theorem check_prob (hW : IsBrownian W) (ht : T3 ν) (hd : 0 < δ) (l g : Curve) (c : ℝ) :
    WK W ν (check δ l g c) = WK W ν (bothTests hd (size δ) (lo δ) (sites δ)
      (zoom (rho δ) l) (zoom (rho δ) g) (c / rho δ)) := by
  have hr : 0 < rho δ := Real.rpow_pos_of_pos hd _
  rw [← (pull_preserving hW ν hr).measure_preimage (measurable_check δ l g c).nullMeasurableSet]
  apply measure_congr
  filter_upwards [output_at hW ht hd] with w hw
  change (∀ i ∈ net δ, l i ≤ B (pull (rho δ) w) i + (c - B (pull (rho δ) w) (BarrierLength.star δ)) ∧
    output δ (pull (rho δ) w) i + (c - B (pull (rho δ) w) (BarrierLength.star δ)) ≤ g i) ↔ _
  simp only [bothTests,mem_ofPred_eq,sites,Finset.forall_mem_image]
  have he := input_at hr w (lo δ - 4*size δ)
  rw [star_eq hr] at he
  refine forall_congr' fun i => forall_congr' fun _ => ?_
  rw [he,hw,input_at hr w]
  change _ ↔ l (rho δ ^ 2 * (i / rho δ ^ 2)) / rho δ ≤ _ ∧
    _ ≤ g (rho δ ^ 2 * (i / rho δ ^ 2)) / rho δ
  rw [mul_div_cancel₀ _ (by positivity : rho δ^2 ≠ 0),← sub_div,← add_div,← sub_div,← add_div,
    div_le_div_iff_of_pos_right hr,div_le_div_iff_of_pos_right hr]
  simp only [sub_eq_add_neg,add_comm,add_left_comm]

end LPP.ScaledTests
