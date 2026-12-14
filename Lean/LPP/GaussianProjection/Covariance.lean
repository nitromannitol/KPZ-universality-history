module

public import LPP.GaussianProjection.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Orthogonality of the projected walk, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianProjection

open RecoveryBox (Index)
open GaussianMax (normal peak)
open BrownianGrid (Edge W)

variable {a : ℕ}

open SelectedCoordinates (ψ)

private theorem memLp_eval (i : Edge a) :
    MemLp (fun x => x i) 2 (normal (Edge a)) :=
  (BrownianGrid.eval_law i).hasGaussianLaw.memLp_two

private theorem cov_eval (i j : Edge a) :
    cov[fun x => x i, fun x => x j; normal (Edge a)] = if i = j then 1 else 0 := by
  by_cases h : i = j
  · subst j
    have hl := BrownianGrid.eval_law i
    rw [ite_eq_left rfl,covariance_self hl.aemeasurable,hl.variance_eq,variance_id_gaussianReal]
    rfl
  rw [ite_eq_right h]
  exact ((BrownianGrid.eval_independent _).indepFun h).covariance_eq_zero
    (memLp_eval i) (memLp_eval j)

theorem cov_G_W (i : Index a) :
    cov[G a, W a i.val; normal (Edge a)] = (i.val:ℝ) / Real.sqrt (2*a) := by
  have h (j : Edge a) :
      MemLp (fun x => ψ i.val j.val * x j) 2 (normal (Edge a)) :=
    (memLp_eval j).const_mul _
  unfold G W
  rw [covariance_const_mul_left,covariance_fun_sum_fun_sum memLp_eval h]
  simp_rw [covariance_const_mul_right,cov_eval]
  simp only [mul_ite,mul_one,mul_zero,Finset.sum_ite_eq,Finset.mem_univ,ite_true]
  rw [signed_count i,inv_mul_eq_div]

theorem cov_G_self (ha : 0 < a) : cov[G a,G a; normal (Edge a)] = 1 := by
  rw [covariance_self (G_law ha).aemeasurable,(G_law ha).variance_eq,variance_id_gaussianReal]
  rfl

theorem cov_G_residual (ha : 0 < a) (i : Index a) :
    cov[G a, fun x => residual a x i; normal (Edge a)] = 0 := by
  have hw : MemLp (W a i.val) 2 (normal (Edge a)) :=
    memLp_finsetSum _ (fun j _ => (memLp_eval j).const_mul (ψ i.val j.val))
  unfold residual
  rw [covariance_fun_sub_right (memLp_G ha) hw ((memLp_G ha).const_mul _),cov_G_W i,
    covariance_const_mul_right,cov_G_self ha,mul_one,sub_self]

end LPP.GaussianProjection
