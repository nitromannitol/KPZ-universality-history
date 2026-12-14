module

public import LPP.SelectedCoordinates.Basic
public import LPP.Profile.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Selected heights during one oriented segment -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}

def action (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (j l : ℤ) (T : Row → ℝ) : ℝ := signedD μ ν j l T - signedD μ ν l j T

theorem segment_advance (j : ℤ) (q : ℝ) (s : State) (l : ℤ) :
    Profile.segment (H 0 s) j 0 (J j s * q + H 0 s j) l =
      H 0 s l + advance j q l s := by
  unfold Profile.segment advance J
  split_ifs <;> subst_vars <;> ring

theorem Y_segment (n : ℕ) (d : ℝ) (r : ι → ℤ) (j : ℤ) (q : ℝ) (s : State) :
    Y n d r (Profile.segment (H 0 s) j 0 (J j s*q + H 0 s j)) =
    Y n d r (H 0 s) + changeY n r j q s := by
  funext b
  simp only [Y,changeY,Pi.add_apply,segment_advance]
  ring

theorem translate_Y (n : ℕ) (d : ℝ) (r : ι → ℤ) (j : ℤ) (G : (ι → ℝ) → ℝ) (s : State) :
    translateIntegral j 0 0 (G ∘ Y n d r) s =
      ∫ q in (0:ℝ)..1, J j s * G (Y n d r (H 0 s) + changeY n r j q s) := by
  rw [translateIntegral_eq_unpinned _ _ _
    (show ∀ h c, (G ∘ Y n d r) (fun k => h k + c) = (G ∘ Y n d r) h from
      fun h c => congrArg G (Y_add_const ..))]
  simp only [Nat.cast_zero,sub_zero,neg_zero,Finset.Icc_self,Finset.sum_singleton,
    segmentIntegral,Qs_zero,lineIntegral,segment_at,deriv_id'',mul_one,add_zero]
  have hr := intervalIntegral.smul_integral_comp_mul_add (a:=0) (b:=1)
    (fun t => G (Y n d r (Profile.segment (H 0 s) j 0 t))) (J j s) (H 0 s j)
  have hj : J j s + H 0 s j = H 0 s (j+1) := sub_add_cancel ..
  simp only [smul_eq_mul,mul_zero,zero_add,mul_one,hj,Y_segment] at hr
  rw [intervalIntegral.integral_const_mul]
  exact hr.symm

end LPP.SelectedCoordinates
