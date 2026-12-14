module

public import LPP.TwoSided.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # The Gaussian law of each real-time increment -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

private theorem grid_increment (h : IsBrownian ν) (hL : 0 < L)
    {i j : ℤ} (hij : i ≤ j) :
    (ν : Measure C(ℝ,ℝ)).map (fun w => w (j/L)-w (i/L)) =
      (gaussianReal 0 1).map (fun z => Real.sqrt ((j:ℝ)/L-i/L)*z) := by
  let n := max i.natAbs j.natAbs
  have hi : -(n:ℤ) ≤ i := by unfold n; omega
  have hj : j ≤ (n:ℤ) := by unfold n; omega
  let a : Index n := ⟨i,Finset.mem_Icc.mpr ⟨hi,hij.trans hj⟩⟩
  let b : Index n := ⟨j,Finset.mem_Icc.mpr ⟨hi.trans hij,hj⟩⟩
  let g := fun x : Index n → ℝ => x b-x a
  have hg : Measurable g := (measurable_pi_apply b).sub (measurable_pi_apply a)
  have he := congrArg (fun P : Measure (Index n → ℝ) => P.map g) (h hL n)
  rw [Measure.map_map hg (measurable_grid ..),Measure.map_map hg (measurable_walk ..)] at he
  refine he.trans ?_
  have hm : g ∘ walk L n = (fun z : ℝ => z/Real.sqrt L) ∘ (W n j - W n i) := by
    funext x
    simp only [Function.comp_apply,g,walk,a,b,Pi.sub_apply,sub_div]
  have hd : Measurable (fun z : ℝ => z/Real.sqrt L) := by fun_prop
  have hc := scale_normal (j-i).toNat
  rw [hm,← Measure.map_map hd ((measurable_W ..).sub (measurable_W ..)),
    (interval_law hi hj hij).map_eq,← hc.map_eq,Measure.map_map hd hc.measurable]
  congr 1
  funext z
  dsimp only [Function.comp_apply,Pi.smul_apply,id_eq,smul_eq_mul]
  have hd' : ((j-i).toNat:ℝ) = (j:ℝ)-i := by
    exact_mod_cast Int.toNat_of_nonneg (sub_nonneg.mpr hij)
  rw [← sub_div,Real.sqrt_div (sub_nonneg.mpr (Int.cast_le.mpr hij)),hd']
  ring

private theorem increment_map (h : IsBrownian ν) {x y : ℝ} (hxy : x ≤ y) :
    (ν : Measure C(ℝ,ℝ)).map (fun w => w y - w x) =
      gaussianReal 0 ‖y-x‖₊ := by
  let P : ProbabilityMeasure ℝ := ⟨gaussianReal 0 1,inferInstance⟩
  let a (t : ℝ) (n : ℕ) := (⌊(n:ℝ)*t⌋:ℝ)/n
  have ha (t : ℝ) : Tendsto (a t) atTop (𝓝 t) := by
    simpa only [LimitCut.layer_snap,id_eq,a] using
      LimitCut.tendsto_time (k:=id) tendsto_id (0:ℝ) 1 t 0
  have h₁ := moving_test (P:=fun _ => ν) (Q:=ν) tendsto_const_nhds
    ((ha x).prodMk_nhds (ha y)) (F:=fun z => z.1 z.2.2 - z.1 z.2.1)
    ((continuous_fst.eval continuous_snd.snd).sub (continuous_fst.eval continuous_snd.fst))
  have h₂ := moving_test (P:=fun _ => P) (Q:=P) tendsto_const_nhds
    ((ha y).sub (ha x)) (F:=fun z => Real.sqrt z.2*z.1)
    (continuous_snd.sqrt.mul continuous_fst)
  have he := tendsto_nhds_unique_of_eventuallyEq h₁ h₂ (by
    filter_upwards [eventually_gt_atTop 0] with n hn
    exact ProbabilityMeasure.toMeasure_injective
      (grid_increment h (Nat.cast_pos.mpr hn)
        (Int.floor_mono (mul_le_mul_of_nonneg_left hxy (Nat.cast_nonneg _)))))
  refine (congrArg ProbabilityMeasure.toMeasure he).trans ?_
  change (gaussianReal 0 1).map (fun z => Real.sqrt (y-x)*z) = _
  rw [gaussianReal_map_const_mul,mul_zero,mul_one]
  congr 1
  exact NNReal.eq (by simp [Real.sq_sqrt (sub_nonneg.mpr hxy),Real.norm_eq_abs,abs_of_nonneg (sub_nonneg.mpr hxy)])

theorem IsBrownian.increments (h : IsBrownian ν) (x y : ℝ) :
    HasLaw (fun w : C(ℝ,ℝ) => w y - w x) (gaussianReal 0 ‖y-x‖₊)
      (ν : Measure C(ℝ,ℝ)) := by
  refine ⟨by fun_prop,?_⟩
  rcases le_total x y with hxy|hyx
  · exact increment_map h hxy
  have he : (fun w : C(ℝ,ℝ) => w y - w x) =
      (fun z : ℝ => -z) ∘ (fun w : C(ℝ,ℝ) => w x - w y) := by ext; simp
  rw [he,← Measure.map_map (show Measurable (fun z : ℝ => -z) by fun_prop) (by fun_prop),
    increment_map h hyx,gaussianReal_map_neg,neg_zero]
  congr 1
  exact NNReal.eq (by rw [coe_nnNorm,coe_nnNorm,norm_sub_rev])

theorem IsBrownian.second (h : IsBrownian ν) (x y : ℝ) :
    (∫ w, (w y - w x)^2 ∂(ν : Measure C(ℝ,ℝ))) = |y-x| := by
  let q := ‖y-x‖₊
  have he := variance_eq_integral (μ:=gaussianReal 0 q) (X:=id) aemeasurable_id
  rw [variance_id_gaussianReal] at he
  have hl := h.increments x y
  have hi := integral_map (μ:=(ν : Measure C(ℝ,ℝ))) hl.aemeasurable
    (f:=fun z : ℝ => z^2) (by fun_prop)
  rw [hl.map_eq] at hi
  refine hi.symm.trans ?_
  simpa only [q,id_eq,integral_id_gaussianReal,sub_zero,coe_nnNorm,Real.norm_eq_abs] using he.symm

end LPP.TwoSided
