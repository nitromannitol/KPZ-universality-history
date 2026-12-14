module

public import LPP.HeightChange.Proposition
public import LPP.Evolution.Sublinear
public import LPP.Evolution.Transition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Returning to the original units for the evolution -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.HeightChange

open Evolution TwoSided Landscape ParabolicBox

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {h x y u l z C c : ℝ} {hh : 0 < h} {M : Landscape.Field} {f w : Curve} {K : Sheet}

def zoom (r : ℝ) (f : Curve) : Curve :=
  ⟨fun x => f (r^2*x) / r,by fun_prop⟩

theorem zoom_add {r : ℝ} (hr : 0 < r) (w f : Curve) :
    zoom r (input 0 w + f) = input 0 (scale (r^2) w) + zoom r f := by
  ext x
  simp only [zoom,ContinuousMap.add_apply,input_apply,scale_apply,Real.sqrt_sq hr.le,
    zero_mul,add_zero,add_div,mul_div_assoc]
  rfl

theorem Lipschitz.zoom {r R : ℝ} (hf : Lipschitz l f) (hr : 0 < r) (hR : r ≤ R)
    (hl : 0 ≤ l) : Lipschitz (l*R) (HeightChange.zoom r f) := by
  intro x y
  change |f (r^2*x)/r - f (r^2*y)/r| ≤ _
  rw [← sub_div,abs_div,abs_of_pos hr,div_le_iff₀ hr]
  refine (hf _ _).trans ?_
  rw [← mul_sub,abs_mul,abs_of_nonneg (sq_nonneg r)]
  have := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hR hl) (by positivity :
    0 ≤ r * |x-y|)
  linarith only [this]

theorem Lipschitz.growth (hf : Lipschitz l f) (hl : 0 ≤ l) (hw : Sublinear w) :
    LinearGrowth (input 0 w + f) := by
  obtain ⟨C,hC,hc⟩ := hw.input 0
  refine ⟨C+|f 0|+l,by positivity,fun t => ?_⟩
  have hh := (abs_le.mp (hf t 0)).2
  rw [sub_zero] at hh
  rw [ContinuousMap.add_apply]
  linarith only [hh,hc t,le_abs_self (f 0),mul_nonneg (abs_nonneg (f 0)) (abs_nonneg t),hl]

def Fits (h : ℝ) (f : Curve) (M : Landscape.Field) (y z d : ℝ) : Prop :=
  |evolve h f M y - f y| ≤ z ∧
    ∀ hh : 0 < h, Localized hh f M ∧
      ∀ x, score hh f M x y = value hh f M y → |x-y| ≤ d

theorem physical {r : ℝ} (hr : 0 < r) (he : r = h^(1/3:ℝ)) (_hz : 0 ≤ z)
    (hl : Localized hh f M)
    (hg : Good (kh hh M) (zoom r f) (u/r^2) (z/4)) (hy : y ∈ Icc u (u+r^2)) :
    Fits h f M y (r*z) (r^2*Real.sqrt z) := by
  have hr₂ : 0 < r^2 := by positivity
  have hq : h^(2/3:ℝ) = r^2 := by
    rw [he,← Real.rpow_mul_natCast hh.le]
    norm_num
  have hk (x : ℝ) : kh hh M (x/r^2,y/r^2) = slice hh M (x,y) / r := by
    rw [kh_apply,hq,mul_div_cancel₀ _ hr₂.ne',mul_div_cancel₀ _ hr₂.ne',
      neg_div,Real.rpow_neg hh.le,← he,inv_mul_eq_div]
    rfl
  have ht (x : ℝ) : zoom r f (x/r^2) = f x / r := by
    change f (r^2*(x/r^2)) / r = _
    rw [mul_div_cancel₀ _ hr₂.ne']
  have hy' : y/r^2 ∈ Icc (u/r^2) (u/r^2+1) := by
    exact ⟨div_le_div_of_nonneg_right hy.1 hr₂.le,
      (div_le_div_of_nonneg_right hy.2 hr₂.le).trans_eq
        (by rw [add_div,div_self hr₂.ne'])⟩
  obtain ⟨hd,hv⟩ := hg _ hy'
  rw [hk,le_div_iff₀ hr] at hd
  have hb (x : ℝ) (hx : score hh f M x y = value hh f M y) :
      (value hh f M y - f y)/r ≤ z/4 - ((x-y)/r^2)^2/2 := by
    specialize hv (x/r^2)
    rw [ht,ht,hk,← sub_div,← add_div,← sub_div] at hv
    rw [← hx,score,add_sub_right_comm]
    exact hv
  have h₂ : -z/4 ≤ (value hh f M y - f y)/r := by
    rw [le_div_iff₀ hr]
    have ha := (hl.exists_max y).2 y
    unfold score at ha
    linarith only [hd,ha]
  constructor
  · rw [evolve_of_pos hh,hl.out_apply,abs_le]
    obtain ⟨x,hx⟩ := (hl.exists_max y).1
    have ht' : (value hh f M y - f y)/r ≤ z/4 :=
      (hb x hx).trans (sub_le_self _ (by positivity))
    rw [div_le_iff₀ hr] at ht'
    rw [le_div_iff₀ hr] at h₂
    constructor <;> linarith only [h₂,ht']
  intro hh'
  refine ⟨hl,fun x hx => ?_⟩
  have ht' : ((x-y)/r^2)^2 ≤ z := by linarith only [h₂,hb x hx]
  rw [mul_comm,← div_le_iff₀ hr₂,
    show |x-y| / r^2 = |(x-y)/r^2| by rw [abs_div,abs_of_pos hr₂]]
  exact Real.le_sqrt_of_sq_le (by rw [sq_abs]; exact ht')

end LPP.HeightChange
