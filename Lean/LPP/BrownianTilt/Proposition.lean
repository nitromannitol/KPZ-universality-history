module

public import LPP.BrownianTilt.Pieces
public import LPP.BrownianTilt.Holder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Removing both barrier drifts by Hölder's inequality, (14.6) -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BrownianTilt

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b t : ℝ}

def ridge (a b : ℝ) : Curve :=
  ramp a (clip a b 0) + (-1 : ℝ) • ramp (clip a b 0) b

def ridgeScore (a b : ℝ) (w : Curve) : ℝ :=
  increment a (clip a b 0) w + (-1) * increment (clip a b 0) b w

theorem ridge_tilt (hW : IsBrownian W) (hab : a ≤ b) :
    Tilt (W : Measure Curve) (move (ridge a b)) (ridgeScore a b) (b-a) := by
  let c := clip a b 0
  have h₁ : a ≤ c := le_min hab (le_max_left _ _)
  have h₂ : c ≤ b := min_le_left _ _
  have he := move_add (single hW h₁) (scaled hW h₂ (-1)) (by
    intro q w
    rw [show ramp a c = (1:ℝ) • ramp a c from (one_smul _ _).symm,
      increment_fixed h₂ (Or.inl le_rfl)])
  rw [show c-a+(-1:ℝ)^2*(b-c) = b-a by ring] at he
  exact he

theorem ridge_apply (ht : t ∈ Icc a b) : ridge a b t = |clip a b 0| - |t| := by
  have h := ht.1.trans ht.2
  simp only [ridge,ContinuousMap.add_apply,ContinuousMap.smul_apply,smul_eq_mul,ramp_apply]
  rcases le_total b 0 with hb|hb
  · have he : clip a b 0 = b := min_eq_left (hb.trans (le_max_right _ _))
    rw [he,clip,max_eq_right ht.1,min_eq_right ht.2,he,
      clip,max_eq_left ht.2,min_self,clip,max_eq_right hb,min_eq_left hb,
      abs_of_nonpos hb,abs_of_nonpos (ht.2.trans hb)]
    ring
  rcases le_total 0 a with ha|ha
  · have he : clip a b 0 = a := by rw [clip,max_eq_left ha,min_eq_right h]
    rw [he,clip,max_eq_right ht.1,min_eq_left ht.1,clip,max_eq_left ha,min_self,
      clip,max_eq_right ht.1,min_eq_right ht.2,he,abs_of_nonneg ha,abs_of_nonneg (ha.trans ht.1)]
    ring
  have he : clip a b 0 = 0 := by rw [clip,max_eq_right ha,min_eq_right hb]
  rw [he,abs_zero,clip,max_eq_right ht.1,clip,max_eq_right ha,min_self,clip,min_eq_right
    (max_le hb ht.2),clip,max_self,min_eq_right hb]
  rcases le_total 0 t with ht|ht
  · rw [min_eq_left ht,max_eq_right ht,abs_of_nonneg ht]
    ring
  rw [min_eq_right ht,max_eq_left ht,abs_of_nonpos ht]
  ring

def shift (a b : ℝ) := move (ridge a b) (Real.sqrt 2)⁻¹

@[fun_prop] theorem measurable_shift (a b : ℝ) : Measurable (shift a b) := by
  unfold shift move
  fun_prop

theorem input_shift (ht : t ∈ Icc a b) (w : Curve) :
    input 0 (shift a b w) t = input 0 w t - |t| + |clip a b 0| := by
  have hs : Real.sqrt 2 ≠ 0 := by positivity
  rw [input_apply,input_apply,shift,move,ContinuousMap.add_apply,ContinuousMap.smul_apply,
    smul_eq_mul,ridge_apply ht,mul_add,← mul_assoc,mul_inv_cancel₀ hs]
  ring

variable {Ω : Type*} [MeasurableSpace Ω]

abbrev joint (W : ProbabilityMeasure Curve) (P : Measure Ω) :=
  ((W : Measure Curve).prod (W : Measure Curve)).prod P

def both (a b : ℝ) (z : (Curve × Curve) × Ω) : (Curve × Curve) × Ω :=
  ((shift a b z.1.1,shift a b z.1.2),z.2)

@[fun_prop] theorem measurable_both (a b : ℝ) : Measurable (both (Ω:=Ω) a b) := by
  unfold both
  fun_prop

theorem pair_bound (hW : IsBrownian W) (P : Measure Ω) [IsProbabilityMeasure P]
    (ha : 0 ≤ a) (x : ℝ) {E : Set ((Curve × Curve) × Ω)} (hE : MeasurableSet E) :
    (joint W P).real (both (x-a) (x+a) ⁻¹' E) ≤
      Real.exp (5*a) * (joint W P).real E ^ (5/6:ℝ) := by
  have hr := ridge_tilt hW (show x-a ≤ x+a by linarith)
  have hh := ((hr.prod hr).left P).bound (Real.sqrt 2)⁻¹ hE
  have he : 5 * (Real.sqrt 2)⁻¹ ^ 2 * (x+a-(x-a)+(x+a-(x-a))) / 2 = 5*a := by
    rw [inv_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
    ring
  rw [he] at hh
  exact hh

end LPP.BrownianTilt
