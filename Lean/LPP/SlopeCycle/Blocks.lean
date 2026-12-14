module

public import LPP.BrownianSupport.Covariance
public import LPP.FieldIndep.Restriction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Whole Brownian increment profiles on disjoint intervals -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped NNReal

namespace LPP.SlopeCycle
open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {ι : Type} {a b : ι → ℝ}

/-- Restrict the Brownian path by continuing constantly outside the interval
and normalizing at its left endpoint. -/
def block (a b : ℝ) (w : Curve) : Curve :=
  ⟨fun x => w (clip a b x) - w a,by unfold clip; fun_prop⟩

@[fun_prop] theorem continuous_block (a b : ℝ) : Continuous (block a b) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous fun t : Curve × ℝ => t.1 (clip a b t.2) - t.1 a
  unfold clip
  fun_prop

theorem block_apply {a b x : ℝ} (hx : x ∈ Icc a b) (w : Curve) :
    block a b w x = w x - w a := by
  simp only [block,clip,ContinuousMap.coe_mk,max_eq_right hx.1,min_eq_right hx.2]

private def difference (ι : Type) : (ι ⊕ ι → ℝ) →ₗ[ℝ] (ι → ℝ) where
  toFun t i := t (.inl i) - t (.inr i)
  map_add' f g := by ext i; simp only [Pi.add_apply]; ring
  map_smul' c f := by ext i; simp only [Pi.smul_apply,RingHom.id_apply,smul_eq_mul]; ring

private theorem block_gaussian (hW : IsBrownian W) (a b : ι → ℝ) :
    IsGaussianProcess (fun t : (_i : ι) × ℝ => fun w => block (a t.1) (b t.1) w t.2)
      (W : Measure Curve) := by
  constructor
  intro I
  let x (i : I) := clip (a i.val.1) (b i.val.1) i.val.2
  let y (i : I) := a i.val.1
  exact (hW.joint (Sum.elim x y)).map (difference I).toContinuousLinearMap

theorem independent_blocks (hW : IsBrownian W) (hab : ∀ i, a i ≤ b i)
    (hd : Pairwise fun i j => b i ≤ a j ∨ b j ≤ a i) :
    iIndepFun (fun i => block (a i) (b i)) (W : Measure Curve) := by
  apply FieldIndep.independent_of_eval
  refine IsGaussianProcess.iIndepFun_of_covariance_eq_zero
    (X := fun i x w => block (a i) (b i) w x) (block_gaussian hW a b)
    (fun _ _ => by fun_prop) ?_
  intro i j hij x y
  have h₁ (i : ι) (x : ℝ) : a i ≤ clip (a i) (b i) x :=
    le_min (hab i) (le_max_left ..)
  have h₂ (i : ι) (x : ℝ) : clip (a i) (b i) x ≤ b i := min_le_left ..
  let X := clip (a i) (b i) x
  let Y := clip (a j) (b j) y
  change cov[increment (a i) X, fun w => w Y - w (a j); (W : Measure Curve)] = 0
  have H : MemLp (increment (a i) X) 2 (W : Measure Curve) :=
    (hW.increments (a i) X).hasGaussianLaw.memLp_two
  rw [covariance_fun_sub_right H
    (hW.eval_law Y).hasGaussianLaw.memLp_two (hW.eval_law (a j)).hasGaussianLaw.memLp_two,
    cov_increment hW (h₁ i x),cov_increment hW (h₁ i x),ramp_apply,ramp_apply]
  suffices he : clip (a i) X Y = clip (a i) X (a j) by rw [he,sub_self]
  rcases hd hij with h|h
  · have hx : X ≤ a j := (h₂ i x).trans h
    have hy : a j ≤ Y := h₁ j y
    exact (min_eq_left ((hx.trans hy).trans (le_max_right ..))).trans
      (min_eq_left (hx.trans (le_max_right ..))).symm
  have hy : Y ≤ a i := (h₂ j y).trans h
  rw [clip,clip,max_eq_left hy,max_eq_left ((hab j).trans h)]

end LPP.SlopeCycle
