module

public import LPP.HeightChange.Unit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The unit-interval localization estimate (14.2) -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.HeightChange

open Evolution TwoSided Landscape ParabolicBox

variable {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {h x y u l z C c : ℝ} {hh : 0 < h} {M : Landscape.Field} {f w : Curve} {K : Sheet}

def A (K : Sheet) (f : Curve) (y : ℝ) : ℝ := sSup (range fun x => f x + K (x,y))

def D (K : Sheet) (f : Curve) (y : ℝ) : ℝ := A K f y - f y

theorem Good.height (hg : Good K f u z) (hy : y ∈ Icc u (u+1)) :
    |D K f y| ≤ z := by
  have hm : ∀ x, f x + K (x,y) ≤ f y + z :=
    fun x => by linarith only [(hg y hy).2 x,sq_nonneg (x-y)]
  have hb : BddAbove (range fun x => f x + K (x,y)) := by
    exact ⟨f y + z,by rintro _ ⟨x,rfl⟩; exact hm x⟩
  have h₁ : f y + K (y,y) ≤ A K f y := le_csSup hb (mem_range_self _)
  have h₂ : A K f y ≤ f y + z := csSup_le (range_nonempty _)
    (by rintro _ ⟨x,rfl⟩; exact hm x)
  rw [D,abs_le]
  constructor <;> linarith only [h₁,h₂,(hg y hy).1]

theorem Good.start (hg : Good K f u z) (hy : y ∈ Icc u (u+1))
    (hx : f x + K (x,y) = A K f y) : (x-y)^2 ≤ 4*z := by
  have ht := (abs_le.mp (hg.height hy)).1
  rw [D] at ht
  linarith only [(hg y hy).2 x,hx,ht]

theorem good_tail (hW : IsBrownian W) (hT : T2 ν) (l : ℝ) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (r : Bool) {h : ℝ} (hh : 0 < h) (u z : ℝ), 0 ≤ z →
      ∀ {f : Curve}, Lipschitz l f →
        (WK W ν).real {p | ¬Good (kh hh (orient r h p.2)) (input 0 p.1 + f) u z} ≤
          C*Real.exp (-c*z) := by
  obtain ⟨C,c,hC,hc,ht⟩ := raw hW hT
  let b := 4+(l+2)^2
  refine ⟨(C+1)*Real.exp (c/2*b),c/2,by positivity,by positivity,?_⟩
  intro r h hh u z _ f hf
  rw [mul_assoc,← Real.exp_add]
  rcases le_total b z with hz|hz
  · have he := ht r hh u ((z-b)/2) (by linarith) hf
    rw [show 2*((z-b)/2)+4+(l+2)^2 = z by unfold b; ring,
      show -c*((z-b)/2) = c/2*b + -(c/2)*z by ring] at he
    exact he.trans (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one)
      (Real.exp_pos _).le)
  refine measureReal_le_one.trans (one_le_mul_of_one_le_of_one_le (by linarith)
    (Real.one_le_exp_iff.mpr ?_))
  nlinarith only [mul_le_mul_of_nonneg_left hz hc.le]

def bad_height (r : Bool) (hh : 0 < h) (f : Curve) (u z : ℝ) :
    Set (Curve × Landscape.Field) :=
  {p | ∃ y ∈ Icc u (u+1), z < |D (kh hh (orient r h p.2)) (input 0 p.1 + f) y|}

def bad_start (r : Bool) (hh : 0 < h) (f : Curve) (u z : ℝ) :
    Set (Curve × Landscape.Field) :=
  {p | ∃ y ∈ Icc u (u+1), ∃ x : ℝ,
    (input 0 p.1 + f) x + kh hh (orient r h p.2) (x,y) =
      A (kh hh (orient r h p.2)) (input 0 p.1 + f) y ∧ Real.sqrt z < |x-y|}

theorem localization (hW : IsBrownian W) (hT : T2 ν) (l : ℝ) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ (r : Bool) {h : ℝ} (hh : 0 < h) (u z : ℝ), 0 ≤ z →
      ∀ {f : Curve}, Lipschitz l f →
        (WK W ν).real (bad_height r hh f u z) + (WK W ν).real (bad_start r hh f u z) ≤
          C*Real.exp (-c*z) := by
  obtain ⟨C,c,hC,hc,ht⟩ := good_tail hW hT l
  refine ⟨2*C,c/4,by positivity,by positivity,?_⟩
  intro r h hh u z hz f hf
  have hb := ht r hh u (z/4) (by positivity) hf
  rw [show -c*(z/4) = -(c/4)*z by ring] at hb
  rw [mul_assoc,two_mul]
  refine add_le_add ((measureReal_mono ?_).trans hb) ((measureReal_mono ?_).trans hb)
  · rintro p ⟨y,hy,he⟩ hg
    exact he.not_ge ((hg.height hy).trans (by linarith))
  rintro p ⟨y,hy,x,hx,he⟩ hg
  have he' := pow_lt_pow_left₀ he (Real.sqrt_nonneg z) (show (2:ℕ) ≠ 0 by decide)
  rw [Real.sq_sqrt hz,sq_abs] at he'
  linarith only [hg.start hy hx,he']

end LPP.HeightChange
