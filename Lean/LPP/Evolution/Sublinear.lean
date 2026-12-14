module

public import LPP.Evolution.Log
public import LPP.Evolution.Growth
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Evolution preserves sublinear data, §14.7 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open ParabolicBox Real

def KernelSublinear (hh : 0 < h) (M : Landscape.Field) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 ≤ C ∧ ∀ x y : ℝ,
    |slice hh M (x,y) + (x-y)^2/h| ≤ C + ε*(|x|+|y|)

theorem LogGrowth.sublinear (hg : LogGrowth hh M) : KernelSublinear hh M := by
  intro ε hε
  obtain ⟨C,hC,hb⟩ := hg
  let s := h^(1/3:ℝ)
  let q := h^(2/3:ℝ)
  have hs : 0 < s := by unfold s; positivity
  have hq : 0 < q := by unfold q; positivity
  have hp : q^2 = s*h := by
    unfold s q
    rw [← Real.rpow_mul_natCast hh.le,show (2/3:ℝ)*((2:ℕ):ℝ) = 1/3+1 by norm_num,
      Real.rpow_add hh,Real.rpow_one]
  have hr : s*h^((-1:ℝ)/3) = 1 := by
    unfold s
    rw [← Real.rpow_add hh]; norm_num
  let d := ε*q/(s*C)
  have hd : 0 < d := by unfold d; positivity
  refine ⟨s*C*(2*d + |log d|),by positivity,?_⟩
  intro x y
  have he : s*(kh hh M (x/q,y/q)+(x/q-y/q)^2) =
      slice hh M (x,y)+(x-y)^2/h := by
    rw [kh_apply,mul_div_cancel₀ _ hq.ne',mul_div_cancel₀ _ hq.ne',mul_add,
      ← mul_assoc,hr,one_mul,← sub_div,div_pow,hp]
    congr 1
    field_simp
  rw [← he,abs_mul,abs_of_pos hs]
  refine (mul_le_mul_of_nonneg_left (hb _ _) hs.le).trans ?_
  rw [← mul_assoc,abs_div,abs_div,abs_of_pos hq]
  have h₁ := log_le_sub_one_of_pos (show 0 < d*(2+|x|/q+|y|/q) by positivity)
  rw [log_mul hd.ne' (by positivity)] at h₁
  have h₂ : log (2+|x|/q+|y|/q) ≤ 2*d+|log d|+d*((|x|+|y|)/q) := by
    rw [add_div]
    linarith only [h₁,neg_le_abs (log d)]
  refine (mul_le_mul_of_nonneg_left h₂ (mul_pos hs hC).le).trans_eq ?_
  rw [mul_add]
  congr 1
  unfold d
  field_simp

theorem ae_kernelSublinear (hT : T2 ν) (hh : 0 < h) :
    ∀ᵐ M ∂(ν : Measure Landscape.Field), KernelSublinear hh M :=
  (ae_logGrowth hT hh).mono fun _ hg => hg.sublinear

theorem KernelSublinear.growth (hg : KernelSublinear hh M) : KernelGrowth hh M := by
  obtain ⟨K,hK,hk⟩ := hg 1 zero_lt_one
  refine ⟨K+1,by positivity,fun x y => (hk x y).trans ?_⟩
  linarith only [mul_nonneg hK (abs_nonneg x),mul_nonneg hK (abs_nonneg y)]

theorem KernelSublinear.transpose (hg : KernelSublinear hh M) :
    KernelSublinear hh (Evolution.transpose h M) := by
  intro ε hε
  obtain ⟨C,hC,hg⟩ := hg ε hε
  refine ⟨C,hC,fun x y => ?_⟩
  rw [slice_transpose,show (x-y)^2 = (y-x)^2 by ring,add_comm |x| |y|]
  exact hg _ _

theorem Sublinear.linearBound (hf : Sublinear f) : LinearBound f := by
  obtain ⟨K,hK,hk⟩ := hf 1 zero_lt_one
  refine ⟨K+1,by positivity,fun x => (hk x).trans ?_⟩
  linarith only [mul_nonneg hK (abs_nonneg x)]

theorem Sublinear.add_const (hf : Sublinear f) (c : ℝ) :
    Sublinear (f + ContinuousMap.const ℝ c) := by
  intro ε hε
  obtain ⟨C,hC,h⟩ := hf ε hε
  refine ⟨C+|c|,by positivity,fun x => (abs_add_le (f x) c).trans ?_⟩
  linarith only [h x]

theorem Sublinear.out (hf : Sublinear f) (hg : KernelSublinear hh M) :
    Sublinear (out hh f M) := by
  have hl := localized_of_growth hf.linearBound.upper hg.growth
  intro ε hε
  obtain ⟨C,hC,hf⟩ := hf (ε/3) (by positivity)
  obtain ⟨K,hK,hg⟩ := hg (ε/3) (by positivity)
  refine ⟨C+K+h*(2*ε/3)^2,by positivity,?_⟩
  intro y
  rw [hl.out_apply,abs_le]
  obtain ⟨⟨x,hx⟩,hy⟩ := hl.exists_max y
  constructor
  · refine le_trans ?_ (hy y)
    have h₁ := (abs_le.mp (hg y y)).1
    rw [sub_self,zero_pow (by decide : 2 ≠ 0),zero_div,add_zero] at h₁
    unfold score
    linarith only [(abs_le.mp (hf y)).1,h₁,mul_nonneg hh.le (sq_nonneg (2*ε/3))]
  rw [← hx,score]
  have h₂ : |x| ≤ |x-y|+|y| := by simpa using abs_add_le (x-y) y
  have h₃ : 2*ε/3*|x-y| ≤ (x-y)^2/h + h*(2*ε/3)^2 := by
    rw [← sub_le_iff_le_add,le_div_iff₀ hh]
    have hs := sq_nonneg (|x-y|-h*(2*ε/3))
    rw [sub_sq,sq_abs] at hs
    linarith only [hs,sq_nonneg (x-y),sq_nonneg (h*(2*ε/3))]
  linarith only [(abs_le.mp (hf x)).2,(abs_le.mp (hg x y)).2,h₃,
    mul_le_mul_of_nonneg_left h₂ hε.le]

end LPP.Evolution
