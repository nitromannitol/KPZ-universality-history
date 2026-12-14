module

public import LPP.SmoothMax.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Derivatives of the interpolated coordinate test in §11.3, p. 136 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SmoothMax
open Profile (testPartial)

variable {ι : Type*} [Fintype ι] {s t : ℝ}

variable [DecidableEq ι]

omit [Fintype ι] in
theorem deriv_blend_axis (t : ℝ) (z : ι → ℝ) (b : ι) (y : ι → ℝ) :
    HasDerivAt (fun q => blend t z (axis b y q)) (Real.sqrt t • Pi.single b (1:ℝ)) 0 := by
  apply hasDerivAt_pi.mpr
  intro i
  exact (((hasDerivAt_pi.mp (deriv_axis b y) i).const_mul (Real.sqrt t)).add_const
    (Real.sqrt (1-t)*z i))

theorem along_blend {G : (ι → ℝ) → ℝ} (hG : ContDiff ℝ 1 G)
    (t : ℝ) (z : ι → ℝ) (b : ι) (y : ι → ℝ) :
    HasDerivAt (fun q => G (blend t z (axis b y q)))
      (Real.sqrt t * testPartial G b (blend t z y)) 0 := by
  have h := (hG.differentiable one_ne_zero _).hasFDerivAt.comp_hasDerivAt 0
    (deriv_blend_axis t z b y)
  rw [axis_zero,map_smul,smul_eq_mul] at h
  exact h

theorem partial_F (s : ℝ) (u : ι → ℝ) (a : ι) (t : ℝ) (z : ι → ℝ) (b : ι) (y : ι → ℝ) :
    testPartial (F s u a t z) b y =
      Real.sqrt t * testPartial (π s u a) b (blend t z y) :=
  (along_axis (contDiff_F s u a t z) b y).unique
    (along_blend (contDiff_π s u a) t z b y)

@[fun_prop] theorem contDiff_partial_F {n : WithTop ENat} (s : ℝ) (u : ι → ℝ)
    (a : ι) (t : ℝ) (z : ι → ℝ) (b : ι) : ContDiff ℝ n (testPartial (F s u a t z) b) := by
  rw [funext (partial_F s u a t z b)]
  exact contDiff_const.mul ((contDiff_partial_π s u a b).comp (contDiff_blend t z))

theorem partial_partial_F (s : ℝ) (u : ι → ℝ) (a : ι) (t : ℝ) (z : ι → ℝ)
    (b c : ι) (y : ι → ℝ) :
    testPartial (testPartial (F s u a t z) b) c y =
      Real.sqrt t * (Real.sqrt t * testPartial (testPartial (π s u a) b) c (blend t z y)) := by
  have h := along_axis (contDiff_partial_F s u a t z b) c y
  rw [funext (partial_F s u a t z b)] at h ⊢
  exact h.unique ((along_blend (contDiff_partial_π s u a b) t z c y).const_mul _)

theorem partial_F_bound (hs : 0 < s) (u : ι → ℝ) (a : ι)
    (ht : t ∈ Icc (0:ℝ) 1) (z : ι → ℝ) (b : ι) (y : ι → ℝ) :
    |testPartial (F s u a t z) b y| ≤ s := by
  rw [partial_F,abs_mul,abs_of_nonneg (Real.sqrt_nonneg _)]
  exact (mul_le_of_le_one_left (abs_nonneg _) (Real.sqrt_le_one.mpr ht.2)).trans
    (partial_π_bound hs u a b _)

theorem partial_partial_F_bound (hs : 0 < s) (u : ι → ℝ) (a : ι)
    (ht : t ∈ Icc (0:ℝ) 1) (z : ι → ℝ) (b c : ι) (y : ι → ℝ) :
    |testPartial (testPartial (F s u a t z) b) c y| ≤ 2*s^2 := by
  rw [partial_partial_F,← mul_assoc,Real.mul_self_sqrt ht.1,abs_mul,abs_of_nonneg ht.1]
  exact (mul_le_of_le_one_left (abs_nonneg _) ht.2).trans
    (partial_partial_π_bound hs u a b c _)

theorem smooth (hs : 0 < s) (u : ι → ℝ) (a : ι) (ht : t ∈ Icc (0:ℝ) 1) (z : ι → ℝ) :
    let G := F s u a t z
    ContDiff ℝ 1 G ∧
    (∀ b, ContDiff ℝ 1 (testPartial G b)) ∧
    (∀ b y, |testPartial G b y| ≤ s) ∧
    ∀ b c y, |testPartial (testPartial G b) c y| ≤ 2*s^2 :=
  ⟨contDiff_F ..,contDiff_partial_F s u a t z,
    partial_F_bound hs u a ht z,partial_partial_F_bound hs u a ht z⟩

end LPP.SmoothMax
