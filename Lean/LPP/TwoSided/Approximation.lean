module

public import LPP.TwoSided.Blocks
public import LPP.ProfileTight.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Grid laws of the piecewise linear approximations -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

open ProfileTight (path path_grid)

abbrev gaussian (n : ℕ) : ProbabilityMeasure (Edge n → ℝ) := ⟨normal (Edge n),inferInstance⟩

def approx (N : ℕ) : ProbabilityMeasure C(ℝ,ℝ) :=
  (gaussian (N^2)).map (fun x => path N (fun i => W (N^2) i x))

def observe (n : ℕ) (w : C(ℝ,ℝ) × ℝ) (i : Index n) := w.1 (w.2 * i.val)

def scaled (n : ℕ) (x : (Edge n → ℝ) × ℝ) (i : Index n) :=
  Real.sqrt x.2 * W n i.val x.1

theorem continuous_observe (n : ℕ) : Continuous (observe n) :=
  continuous_pi fun _ => continuous_fst.eval (continuous_snd.mul continuous_const)

theorem continuous_scaled (n : ℕ) : Continuous (scaled n) :=
  continuous_pi fun _ => continuous_snd.sqrt.mul ((continuous_W ..).comp continuous_fst)

theorem observe_approx (hN : 0 < N) {m : ℕ} (hm : n*m ≤ N^2) :
    (approx N).map (fun w => observe n (w,(m:ℝ)/N)) =
      (gaussian n).map (fun x => scaled n (x,(m:ℝ)/N)) := by
  have h₁ : Measurable (fun x => path N (fun i => W (N^2) i x)) :=
    (ProfileTight.measurable_path _).comp (Measurable.of_eval (fun _ => measurable_W ..))
  have h₂ : Measurable (fun w => observe n (w,(m:ℝ)/N)) :=
    ((continuous_observe n).comp (continuous_id.prodMk continuous_const)).measurable
  apply ProbabilityMeasure.toMeasure_injective
  rw [approx,ProbabilityMeasure.toMeasure_map,ProbabilityMeasure.toMeasure_map,
    Measure.map_map h₂ h₁,ProbabilityMeasure.toMeasure_map]
  refine Eq.trans ?_ (blocks_map hm (N:ℝ))
  change (normal (Edge (N^2))).map _ = _
  congr 1
  funext x i
  simp only [Function.comp_apply,observe]
  rw [show (m:ℝ)/N*i.val = (((i.val*m:ℤ):ℝ)/N) by push_cast; ring,path_grid
    (Nat.cast_pos.mpr hN)]

end LPP.TwoSided
