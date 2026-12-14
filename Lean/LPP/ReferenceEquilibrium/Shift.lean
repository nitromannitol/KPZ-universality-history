module

public import LPP.TwoSided.Gaussian
public import LPP.TwoSided.Symmetry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Moving the origin of the two-sided Brownian profile -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.ReferenceEquilibrium
open Landscape Evolution TwoSided

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {u v h m a : ℝ} {w f : Curve} {M : Landscape.Field}

open BrownianGrid (Edge W_step W_zero)

/-- Subtract the profile at the new origin before translating. -/
def rebase (a : ℝ) (w : Curve) : Curve :=
  ⟨fun x => w (x+a) - w a,by fun_prop⟩

@[simp] theorem rebase_apply (a : ℝ) (w : Curve) (x : ℝ) :
    rebase a w x = w (x+a) - w a := rfl

@[fun_prop] theorem continuous_rebase (a : ℝ) : Continuous (rebase a) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact (continuous_fst.eval (continuous_snd.add continuous_const)).sub
    (continuous_fst.eval continuous_const)

private def steps (L : ℝ) (n : ℕ) (a : ℝ) (w : Curve) (i : Edge n) :=
  w (((i.val:ℝ)+1)/L+a) - w ((i.val:ℝ)/L+a)

private theorem steps_law (hW : IsBrownian W) {L : ℝ} (hL : 0 < L) (n : ℕ) (a : ℝ) :
    (W : Measure Curve).map (steps L n a) =
      Measure.pi (fun _ : Edge n => gaussianReal 0 ‖1/L‖₊) := by
  let x (i : Edge n) := (i.val:ℝ)/L+a
  let y (i : Edge n) := ((i.val:ℝ)+1)/L+a
  have hi := hW.disjoint_finite x y
    (fun i => add_le_add_left (div_le_div_of_nonneg_right (le_add_of_nonneg_right zero_le_one)
      hL.le) _)
    (by
      intro i j hij
      have hne : i.val ≠ j.val := mt Subtype.ext hij
      suffices hh : i.val+1 ≤ j.val ∨ j.val+1 ≤ i.val by
        exact hh.imp (fun h => add_le_add_left
          (div_le_div_of_nonneg_right (by exact_mod_cast h) hL.le) _)
          (fun h => add_le_add_left (div_le_div_of_nonneg_right (by exact_mod_cast h) hL.le) _)
      omega)
  refine (hi.map_fun_eq_pi_map fun i => by fun_prop).trans ?_
  congr 1
  funext i
  rw [(hW.increments (x i) (y i)).map_eq,show y i-x i=1/L by unfold x y; ring]

private theorem recover (L : ℝ) (n : ℕ) (a : ℝ) :
    TwoSided.grid L n ∘ rebase a =
      (fun z (i : RecoveryBox.Index n) => BrownianGrid.W n i.val z) ∘ steps L n a := by
  funext w i
  refine agree_steps (f := fun j => rebase a w ((j:ℝ)/L))
    (g := fun j => BrownianGrid.W n j (steps L n a w)) (by simp) ?_ i
  intro j
  rw [W_step]
  simp only [Int.cast_add,Int.cast_one,rebase_apply,sub_sub_sub_cancel_right,steps]

theorem rebase_law (hW : IsBrownian W) (a : ℝ) : W.map (rebase a) = W := by
  apply grid_ext
  intro k hk n
  apply ProbabilityMeasure.toMeasure_injective
  have h (b : ℝ) : (W : Measure Curve).map (TwoSided.grid k n ∘ rebase b) =
      (Measure.pi (fun _ : Edge n => gaussianReal 0 ‖1/(k:ℝ)‖₊)).map
        (fun z (i : RecoveryBox.Index n) => BrownianGrid.W n i.val z) := by
    rw [recover,← Measure.map_map (by fun_prop) (show Measurable (steps k n b) by
      unfold steps; fun_prop),steps_law hW (Nat.cast_pos.mpr hk)]
  rw [ProbabilityMeasure.toMeasure_map,ProbabilityMeasure.toMeasure_map,
    ProbabilityMeasure.toMeasure_map,Measure.map_map (measurable_grid ..)
      (continuous_rebase a).measurable,h a,← h 0]
  apply Measure.map_congr
  filter_upwards [ProfileMeasure.brownian_zero hW] with w hw
  have he : rebase 0 w = w := by ext; simp [hw]
  exact congrArg (TwoSided.grid k n) he

theorem input_eval_mean (hW : IsBrownian W) (a : ℝ) :
    Integrable (fun w => input 0 w a) (W : Measure Curve) ∧
    (∫ w, input 0 w a ∂(W : Measure Curve)) = 0 := by
  have hl := hW.eval_law a
  have hp : MeasurePreserving (fun w : Curve => w a) (W : Measure Curve)
      (gaussianReal 0 ‖a‖₊) := ⟨(continuous_eval_const a).measurable,hl.map_eq⟩
  have hi : Integrable (fun w : Curve => w a) (W : Measure Curve) :=
    hp.integrable_comp_of_integrable ((memLp_id_gaussianReal' 1 ENNReal.one_ne_top).integrable le_rfl)
  have hmean : (∫ w, w a ∂(W : Measure Curve)) = 0 := by
    have hs := integral_map (μ := (W : Measure Curve)) hl.aemeasurable
      (f := fun x : ℝ => x) (by fun_prop)
    rw [hl.map_eq,integral_id_gaussianReal] at hs
    exact hs.symm
  simp only [input_apply,zero_mul,add_zero,integral_const_mul,hmean,mul_zero]
  exact ⟨hi.const_mul _,trivial⟩

end LPP.ReferenceEquilibrium
