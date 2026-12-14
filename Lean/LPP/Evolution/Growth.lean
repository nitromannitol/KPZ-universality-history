module

public import LPP.Evolution.TransposeBasic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Preservation of profiles of at most linear growth, §14.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

/-- Two-sided control of a continuous initial profile. -/
def LinearBound (f : Curve) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ x : ℝ, |f x| ≤ C*(1+|x|)

theorem LinearBound.upper (hf : LinearBound f) : LinearGrowth f := by
  obtain ⟨C,hC,h⟩ := hf
  exact ⟨C,hC,fun x => (le_abs_self _).trans (h x)⟩

theorem measurableSet_linearBound : MeasurableSet {f | LinearBound f} := by
  have he : {f | LinearBound f} =
      ⋃ n : ℕ, {f : Curve | ∀ x, |f x| ≤ ((n:ℝ)+1)*(1+|x|)} := by
    ext f
    rw [mem_iUnion]
    constructor
    · rintro ⟨C,hC,h⟩
      obtain ⟨N,hN⟩ := exists_nat_gt C
      exact ⟨N,fun x => (h x).trans
        (mul_le_mul_of_nonneg_right (hN.le.trans (le_add_of_nonneg_right zero_le_one))
          (by positivity))⟩
    · rintro ⟨n,h⟩
      exact ⟨n+1,by positivity,h⟩
  rw [he]
  refine MeasurableSet.iUnion fun n => IsClosed.measurableSet ?_
  rw [ofPred_forall]
  exact isClosed_iInter fun x => isClosed_le (continuous_eval_const x).abs continuous_const

theorem KernelGrowth.transpose (hg : KernelGrowth hh M) : KernelGrowth hh (transpose h M) := by
  obtain ⟨C,hC,hg⟩ := hg
  refine ⟨C,hC,fun x y => ?_⟩
  rw [slice_transpose,show (x-y)^2 = (y-x)^2 by ring,show 1+|x|+|y| = 1+|y|+|x| by ring]
  exact hg _ _

theorem Sublinear.input_bound (hw : Sublinear w) (m : ℝ) : LinearBound (Evolution.input m w) := by
  obtain ⟨C,hC,h⟩ := hw 1 zero_lt_one
  refine ⟨1+Real.sqrt 2*(C+1)+|m|,by positivity,?_⟩
  intro x
  rw [input_apply]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_of_nonneg (Real.sqrt_nonneg _),abs_mul]
  linarith only [mul_le_mul_of_nonneg_left (h x) (Real.sqrt_nonneg 2),
    Real.sqrt_nonneg 2,abs_nonneg m,abs_nonneg x,
    mul_nonneg (mul_nonneg (Real.sqrt_nonneg 2) hC) (abs_nonneg x)]

private theorem quadratic (hh : 0 < h) (C x y : ℝ) :
    C*|x-y| ≤ (x-y)^2/h + h*C^2 := by
  rw [← sub_le_iff_le_add,le_div_iff₀ hh]
  have hs := sq_nonneg (|x-y|-h*C)
  rw [sub_sq,sq_abs] at hs
  linarith only [hs,sq_nonneg (x-y),sq_nonneg (h*C)]

theorem LinearBound.out (hf : LinearBound f) (hg : KernelGrowth hh M) :
    LinearBound (out hh f M) := by
  have hl := localized_of_growth hf.upper hg
  obtain ⟨L,hL,hl'⟩ := hf
  obtain ⟨K,hK,hk⟩ := hg
  refine ⟨L+2*K+h*(L+K)^2,by positivity,?_⟩
  intro y
  rw [hl.out_apply,abs_le]
  obtain ⟨⟨x,hx⟩,hy⟩ := hl.exists_max y
  constructor
  · refine le_trans ?_ (hy y)
    have h₁ := (abs_le.mp (hk y y)).1
    rw [sub_self,zero_pow (by decide : 2 ≠ 0),zero_div,add_zero] at h₁
    unfold score
    linarith only [(abs_le.mp (hl' y)).1,h₁,hK,
      mul_nonneg hh.le (sq_nonneg (L+K)),
      mul_nonneg (mul_nonneg hh.le (sq_nonneg (L+K))) (abs_nonneg y)]
  rw [← hx,score]
  have h₂ : |x| ≤ |x-y|+|y| := by simpa using abs_add_le (x-y) y
  linarith only [(abs_le.mp (hl' x)).2,(abs_le.mp (hk x y)).2,hK,
    mul_le_mul_of_nonneg_left h₂ (add_nonneg hL.le hK.le),quadratic hh (L+K) x y,
    mul_nonneg (mul_nonneg hh.le (sq_nonneg (L+K))) (abs_nonneg y)]

end LPP.Evolution
