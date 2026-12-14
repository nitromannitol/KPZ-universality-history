module

public import LPP.GaussianProjection.Covariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Independence of the normalized sum and the orthogonal component, p. 142 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.GaussianProjection

open RecoveryBox (Index)
open GaussianMax (normal peak)
open BrownianGrid (Edge W)

variable {a : ℕ}

private def joint (a : ℕ) :
    (Edge a → ℝ) →ₗ[ℝ] ((Unit → ℝ) × (Index a → ℝ)) where
  toFun x := (fun _ => G a x,residual a x)
  map_add' x y := by
    ext i
    · simp only [Pi.add_apply,Prod.fst_add,G,Finset.sum_add_distrib,mul_add]
    simp only [Pi.add_apply,Prod.snd_add,residual,G,W,mul_add,Finset.sum_add_distrib]
    ring
  map_smul' c x := by
    ext i
    · simp only [Pi.smul_apply,Prod.smul_fst,RingHom.id_apply,smul_eq_mul,G,← Finset.mul_sum]
      ring
    simp only [Pi.smul_apply,Prod.smul_snd,RingHom.id_apply,smul_eq_mul,residual,G,W,
      mul_left_comm _ c,← Finset.mul_sum]
    ring

theorem joint_gaussian (a : ℕ) :
    HasGaussianLaw (fun x => (fun _ : Unit => G a x,residual a x)) (normal (Edge a)) := by
  have hh := (BrownianGrid.eval_independent (Edge a)).hasGaussianLaw
    (fun i => (BrownianGrid.eval_law i).hasGaussianLaw)
  exact hh.map (joint a).toContinuousLinearMap

theorem independent (ha : 0 < a) : IndepFun (G a) (residual a) (normal (Edge a)) := by
  have h := HasGaussianLaw.indepFun_of_covariance_eval
    (X:=fun _ : Unit => G a) (Y:=fun i x => residual a x i)
    (joint_gaussian a) (fun _ => cov_G_residual ha)
  exact h.comp (measurable_pi_apply ()) measurable_id

theorem joint_law (ha : 0 < a) :
    (normal (Edge a)).map (fun x => (G a x,residual a x)) =
      (gaussianReal 0 1).prod ((normal (Edge a)).map (residual a)) := by
  rw [(independent ha).map_prod_eq_prod_map_map
    (measurable_G _).aemeasurable (measurable_residual _).aemeasurable,(G_law ha).map_eq]

end LPP.GaussianProjection
