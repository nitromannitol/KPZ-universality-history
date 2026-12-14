module

public import LPP.SmoothMax.Basic
public import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Coordinate derivatives of the normalized exponential weights, p. 136 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.SmoothMax
open Profile (testPartial)

variable {ι : Type*} [Fintype ι] {s t : ℝ}

variable [DecidableEq ι]

def axis (b : ι) (y : ι → ℝ) (q : ℝ) : ι → ℝ :=
  fun a => y a + q*(Pi.single b (1:ℝ) : ι → ℝ) a

omit [Fintype ι] in
@[simp] theorem axis_zero (b : ι) (y : ι → ℝ) : axis b y 0 = y := by
  ext i
  simp [axis]

omit [Fintype ι] in
theorem deriv_axis (b : ι) (y : ι → ℝ) :
    HasDerivAt (axis b y) (Pi.single b (1:ℝ)) 0 := by
  apply hasDerivAt_pi.mpr
  intro a
  simpa only [one_mul] using!
    (((hasDerivAt_id' (0:ℝ)).mul_const ((Pi.single b (1:ℝ) : ι → ℝ) a)).const_add (y a))

theorem along_axis {G : (ι → ℝ) → ℝ} (hG : ContDiff ℝ 1 G) (b : ι) (y : ι → ℝ) :
    HasDerivAt (fun q => G (axis b y q)) (testPartial G b y) 0 := by
  have h := (hG.differentiable one_ne_zero (axis b y 0)).hasFDerivAt.comp_hasDerivAt 0
    (deriv_axis b y)
  rw [axis_zero] at h
  exact h

omit [Fintype ι] in
theorem deriv_exp_axis (s : ℝ) (u : ι → ℝ) (a b : ι) (y : ι → ℝ) :
    HasDerivAt (fun q => Real.exp (s*(axis b y q a + u a)))
      (Real.exp (s*(y a + u a))*(s*(Pi.single b (1:ℝ) : ι → ℝ) a)) 0 := by
  have h := ((((hasDerivAt_pi.mp (deriv_axis b y)) a).add_const (u a)).const_mul s).exp
  rw [axis_zero] at h
  exact h

theorem deriv_mass_axis (s : ℝ) (u : ι → ℝ) (b : ι) (y : ι → ℝ) :
    HasDerivAt (fun q => mass s u (axis b y q)) (Real.exp (s*(y b+u b))*s) 0 := by
  have h := HasDerivAt.fun_sum (u:=Finset.univ) (fun a _ => deriv_exp_axis s u a b y)
  simpa only [Pi.single_apply,mul_ite,mul_one,mul_zero,Finset.sum_ite_eq',
    Finset.mem_univ,ite_true] using! h

theorem partial_U (hs : 0 < s) (u : ι → ℝ) (a : ι) (y : ι → ℝ) :
    testPartial (U s u) a y = π s u a y := by
  have : Nonempty ι := ⟨a⟩
  have hp := mass_pos s u y
  have h := ((deriv_mass_axis s u a y).log
    (mass_pos s u (axis a y 0)).ne').div_const s
  rw [axis_zero] at h
  refine ((along_axis (contDiff_U s u) a y).unique h).trans ?_
  unfold π
  field_simp

theorem partial_π (s : ℝ) (u : ι → ℝ) (a b : ι) (y : ι → ℝ) :
    testPartial (π s u a) b y = s*π s u a y*((if a = b then 1 else 0)-π s u b y) := by
  have : Nonempty ι := ⟨a⟩
  have hp := mass_pos s u y
  have h := (deriv_exp_axis s u a b y).div (deriv_mass_axis s u b y)
    (mass_pos s u (axis b y 0)).ne'
  rw [axis_zero] at h
  refine ((along_axis (contDiff_π s u a) b y).unique h).trans ?_
  rw [Pi.single_apply]
  unfold π
  field_simp

@[fun_prop] theorem contDiff_partial_π {n : WithTop ENat} (s : ℝ) (u : ι → ℝ) (a b : ι) :
    ContDiff ℝ n (testPartial (π s u a) b) := by
  rw [show testPartial (π s u a) b = _ from funext (partial_π s u a b)]
  exact (contDiff_const.mul (contDiff_π s u a)).mul (contDiff_const.sub (contDiff_π s u b))

theorem partial_partial_π (s : ℝ) (u : ι → ℝ) (a b c : ι) (y : ι → ℝ) :
    testPartial (testPartial (π s u a) b) c y =
      s * testPartial (π s u a) c y * ((if a = b then 1 else 0) - π s u b y) -
      s * π s u a y * testPartial (π s u b) c y := by
  have h := ((along_axis (contDiff_π s u a) c y).const_mul s).mul
    ((along_axis (contDiff_π s u b) c y).const_sub (if a = b then 1 else 0))
  have hh := along_axis (contDiff_partial_π s u a b) c y
  simp only [partial_π] at hh
  rw [axis_zero] at h
  rw [partial_π,partial_π]
  simp only [partial_π] at h
  exact (hh.unique h).trans (by ring)

end LPP.SmoothMax
