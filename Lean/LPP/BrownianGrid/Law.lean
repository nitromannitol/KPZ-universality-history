module

public import LPP.BrownianGrid.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Gaussian laws of increments on a clipped integer window, p. 136 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.BrownianGrid

open SelectedCoordinates (ψ)
open GaussianMax (normal)

variable {n : ℕ} {a b : ℤ}

section
variable {κ : Type*} [Fintype κ]

theorem eval_independent (κ : Type*) [Fintype κ] :
    iIndepFun (fun i (x : κ → ℝ) => x i) (normal κ) :=
  iIndepFun_pi (X:=fun _ => id) (fun _ => aemeasurable_id)

theorem eval_law (i : κ) :
    HasLaw (fun x => x i) (gaussianReal 0 1) (normal κ) :=
  (measurePreserving_eval (fun _ => gaussianReal 0 1) i).hasLaw

theorem sum_law (S : Finset κ) :
    HasLaw (∑ j ∈ S, (fun x : κ → ℝ => x j))
      (gaussianReal 0 (S.card:ℝ≥0)) (normal κ) := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    rw [Finset.sum_empty,Finset.card_empty,Nat.cast_zero,gaussianReal_zero_var]
    refine ⟨measurable_const.aemeasurable,?_⟩
    change (normal κ).map (fun _ => (0:ℝ)) = _
    rw [Measure.map_const,measure_univ,one_smul]
  | @insert i S hi ih =>
    rw [Finset.sum_insert hi,Finset.card_insert_of_notMem hi,Nat.cast_add,Nat.cast_one]
    have h := (eval_independent κ).indepFun_finsetSum_of_notMem (fun j => measurable_pi_apply j) hi
    refine ⟨(eval_law i).aemeasurable.add ih.aemeasurable,?_⟩
    rw [gaussianReal_add_gaussianReal_of_indepFun h.symm (eval_law i) ih,
      zero_add,add_comm (1:ℝ≥0)]

end

theorem increment_independent (n : ℕ) :
    iIndepFun (increment n) (normal (Edge n)) := by
  rw [funext (increment_eq n)]
  exact eval_independent _

theorem increment_law (j : Edge n) :
    HasLaw (increment n j) (gaussianReal 0 1) (normal (Edge n)) := by
  rw [increment_eq]
  exact eval_law _

theorem difference_law (n : ℕ) (hab : a ≤ b) :
    HasLaw (W n b - W n a) (gaussianReal 0 ((edges n a b).card:ℝ≥0))
      (normal (Edge n)) := by
  have he : W n b - W n a = ∑ j ∈ edges n a b, (fun x : Edge n → ℝ => x j) := by
    funext x
    rw [Pi.sub_apply,W_sub n hab,Finset.sum_apply]
  rw [he]
  exact sum_law _

theorem interval_law (ha : -(n:ℤ) ≤ a) (hb : b ≤ (n:ℤ)) (hab : a ≤ b) :
    HasLaw (W n b - W n a) (gaussianReal 0 ((b-a).toNat:ℝ≥0)) (normal (Edge n)) := by
  rw [← card_edges ha hb]
  exact difference_law _ hab

end LPP.BrownianGrid
