module

public import LPP.Profile.Basic
public import LPP.Landscape.Interpolation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Interpolation of the centered stationary profile on a real grid, p. 150 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileTight

open Landscape Profile Stationary

variable {L e R : ℝ} {ν : ProbabilityMeasure State}

def path (L : ℝ) (X : ℤ → ℝ) : C(ℝ,ℝ) :=
  ⟨fun x => blend (L*x) X / Real.sqrt L,
    (continuous_blend (v:=fun _ => X) (continuous_const.mul continuous_id)
      (fun _ => continuous_const)).div_const _⟩

theorem path_apply (L : ℝ) (X : ℤ → ℝ) (x : ℝ) :
    path L X x = blend (L*x) X / Real.sqrt L := rfl

theorem path_grid (hL : 0 < L) (X : ℤ → ℝ) (i : ℤ) :
    path L X (i/L) = X i / Real.sqrt L := by
  rw [path_apply,mul_div_cancel₀ _ hL.ne',blend_int]

@[fun_prop] theorem continuous_path (L : ℝ) : Continuous (path L) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact (continuous_blend (v:=fun p : (ℤ → ℝ) × ℝ => p.1)
    (continuous_const.mul continuous_snd)
    (fun i => (continuous_apply i).comp continuous_fst)).div_const _

@[fun_prop] theorem measurable_path (L : ℝ) : Measurable (path L) :=
  (continuous_path L).measurable

def profile (L e : ℝ) (s : State) : C(ℝ,ℝ) := path L (fun i => Z e i s)

@[fun_prop] theorem measurable_profile (L e : ℝ) : Measurable (profile L e) :=
  (measurable_path L).comp (Measurable.of_eval (fun _ => measurable_Z ..))

theorem profile_grid (hL : 0 < L) (e : ℝ) (s : State) (i : ℤ) :
    profile L e s (i/L) = Z e i s / Real.sqrt L :=
  path_grid hL _ _

@[simp] theorem profile_zero (L e : ℝ) (s : State) : profile L e s 0 = 0 := by
  rw [profile,path_apply,mul_zero,← Int.cast_zero (R:=ℝ),blend_int,Z_zero,zero_div,Int.cast_zero]

def law (L e : ℝ) (ν : ProbabilityMeasure State) : ProbabilityMeasure C(ℝ,ℝ) :=
  ν.map (profile L e)

end LPP.ProfileTight
