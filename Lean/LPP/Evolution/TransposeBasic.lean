module

public import LPP.Evolution.Increments
public import LPP.FieldLimit.Transform
public import LPP.TwoSided.Symmetry

/-! # The transposed evolution as the reflection of the time-reversed evolution -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Evolution
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h m x y r R C ε : ℝ} {M : Landscape.Field} {f w : Curve} {hh : 0 < h}

open TwoSided (reflect)

def transposePoint (h : ℝ) (p : Domain) : Domain :=
  ⟨((h-p.val.2.1,p.val.2.2),(h-p.val.1.1,p.val.1.2)),sub_lt_sub_left p.property h⟩

@[fun_prop] theorem continuous_transposePoint (h : ℝ) : Continuous (transposePoint h) := by
  unfold transposePoint
  fun_prop

def transpose (h : ℝ) (M : Landscape.Field) : Landscape.Field :=
  M.comp ⟨transposePoint h,continuous_transposePoint h⟩

@[fun_prop] theorem continuous_transpose (h : ℝ) : Continuous (transpose h) :=
  ContinuousMap.continuous_of_continuous_uncurry _
    (continuous_fst.eval ((continuous_transposePoint h).comp continuous_snd))

@[simp] theorem slice_transpose (hh : 0 < h) (M : Landscape.Field) (x y : ℝ) :
    slice hh (transpose h M) (x,y) = slice hh M (y,x) := by
  change M (transposePoint h (atTimes hh (x,y))) = M (atTimes hh (y,x))
  congr 1
  apply Subtype.ext
  simp [transposePoint,atTimes]

def reversed (h : ℝ) := FieldLimit.reverse ∘ FieldLimit.shift h 0

@[fun_prop] theorem continuous_reversed (h : ℝ) : Continuous (reversed h) :=
  FieldLimit.continuous_reverse.comp (FieldLimit.continuous_shift h 0)

theorem score_transpose (hh : 0 < h) (f : Curve) (M : Landscape.Field) (x y : ℝ) :
    score hh f (transpose h M) x y = score hh (reflect f) (reversed h M) (-x) (-y) := by
  rw [score,score,slice_transpose,TwoSided.reflect_apply,neg_neg]
  congr 1
  change M (atTimes hh (y,x)) =
    M (FieldLimit.shiftPoint h 0 (FieldLimit.reversePoint (atTimes hh (-x,-y))))
  congr 1
  apply Subtype.ext
  simp [FieldLimit.shiftPoint,FieldLimit.reversePoint,atTimes]

theorem localized_transpose (hh : 0 < h) (f : Curve) (M : Landscape.Field) :
    Localized hh f (transpose h M) ↔ Localized hh (reflect f) (reversed h M) := by
  constructor
  · intro hl n
    obtain ⟨l,h⟩ := hl n
    refine ⟨l,fun y hy x hx => ?_⟩
    have ht := h (-y) (by simpa) (-x) (by simpa)
    simpa only [score_transpose,neg_neg,neg_zero] using ht
  · intro hl n
    obtain ⟨l,h⟩ := hl n
    refine ⟨l,fun y hy x hx => ?_⟩
    rw [score_transpose,score_transpose,neg_zero]
    exact h (-y) (by simpa) (-x) (by simpa)

theorem value_transpose (hh : 0 < h) (f : Curve) (M : Landscape.Field) (y : ℝ) :
    value hh f (transpose h M) y = value hh (reflect f) (reversed h M) (-y) := by
  unfold value
  congr 1
  ext b
  constructor
  · rintro ⟨x,rfl⟩
    exact ⟨-x,(score_transpose ..).symm⟩
  · rintro ⟨x,rfl⟩
    exact ⟨-x,by simp only [score_transpose,neg_neg]⟩

theorem out_transpose (hh : 0 < h) (f : Curve) (M : Landscape.Field) :
    out hh f (transpose h M) = reflect (out hh (reflect f) (reversed h M)) := by
  ext y
  rw [TwoSided.reflect_apply]
  by_cases hl : Localized hh f (transpose h M)
  · rw [hl.out_apply,((localized_transpose hh f M).mp hl).out_apply,value_transpose]
  have hr := mt (localized_transpose hh f M).mpr hl
  simp [out,hl,hr]

end LPP.Evolution
