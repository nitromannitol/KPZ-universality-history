module

public import LPP.BrownianSupport.Covariance
public import Mathlib.Probability.Independence.Process.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The increment on a single interval is independent of the regression residual -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianSupport

open Evolution TwoSided

variable {W : ProbabilityMeasure Curve} {f g : Curve} {a b ε δ : ℝ}

open scoped NNReal

private def project {ι : Type} (a b : ℝ) (p : ι → ℝ) :
    (Bool ⊕ ι → ℝ) →ₗ[ℝ] ((Unit → ℝ) × (ι → ℝ)) where
  toFun x := (fun _ => x (.inl true) - x (.inl false),
    fun i => x (.inr i) - (ramp a b (p i) / (b-a)) * (x (.inl true) - x (.inl false)))
  map_add' x y := by
    ext i <;> simp only [Pi.add_apply,Prod.fst_add,Prod.snd_add] <;> ring
  map_smul' c x := by
    ext i <;> simp only [Pi.smul_apply,Prod.smul_fst,Prod.smul_snd,RingHom.id_apply,
      smul_eq_mul] <;> ring

theorem indep_finite {ι : Type} [Fintype ι] (hW : IsBrownian W) (hab : a < b) (p : ι → ℝ) :
    IndepFun (increment a b) (fun w => fun i => residual a b w (p i)) (W : Measure Curve) := by
  have hG : HasGaussianLaw
      (fun w => (fun _ : Unit => increment a b w,fun i => residual a b w (p i)))
      (W : Measure Curve) :=
    (hW.joint (Sum.elim (fun i : Bool => if i then b else a) p)).map
      (project a b p).toContinuousLinearMap
  have hi := HasGaussianLaw.indepFun_of_covariance_eval
    (X:=fun _ : Unit => increment a b) (Y:=fun i w => residual a b w (p i))
    hG (fun _ i => cov_residual hW hab (p i))
  exact hi.comp (measurable_pi_apply ()) measurable_id

theorem independent (hW : IsBrownian W) (hab : a < b) :
    IndepFun (increment a b) (residual a b) (W : Measure Curve) := by
  have hi : IndepFun (increment a b) (fun w x => residual a b w x) (W : Measure Curve) :=
    IndepFun.indepFun_process (Y:=fun x w => residual a b w x)
      (continuous_increment a b).measurable
      (fun x => ((continuous_eval_const x).comp (continuous_residual a b)).measurable)
      (fun I => indep_finite hW hab (fun i : I => i.val))
  refine indepFun_iff_measure_inter_preimage_eq_mul.mpr ?_
  intro E F hE hF
  let ev := fun f : Curve => (f : ℝ → ℝ)
  have he : (inferInstance : MeasurableSpace Curve) =
      MeasurableSpace.comap ev (inferInstance : MeasurableSpace (ℝ → ℝ)) := by
    rw [ContinuousMap.measurableSpace_eq_iSup_comap_eval,MeasurableSpace.pi,
      MeasurableSpace.comap_iSup]
    simp_rw [MeasurableSpace.comap_comp]
    rfl
  have ha : MeasurableSet[MeasurableSpace.comap ev inferInstance] F := by rw [← he]; exact hF
  obtain ⟨D,hD,rfl⟩ := MeasurableSpace.measurableSet_comap.mp ha
  exact indepFun_iff_measure_inter_preimage_eq_mul.mp hi E D hE hD

theorem joint_law (hW : IsBrownian W) (hab : a < b) :
    (W : Measure Curve).map (fun w => (increment a b w,residual a b w)) =
      (gaussianReal 0 ‖b-a‖₊).prod ((W : Measure Curve).map (residual a b)) := by
  rw [(independent hW hab).map_prod_eq_prod_map_map
    (continuous_increment a b).measurable.aemeasurable
    (continuous_residual a b).measurable.aemeasurable]
  exact congrArg (fun P : Measure ℝ => P.prod ((W : Measure Curve).map (residual a b)))
    (hW.increments a b).map_eq

end LPP.BrownianSupport
