module

public import LPP.Landscape.Reference
import Mathlib.Tactic.Ring

/-! # Uniform parabolic tails at a point and on unit rectangles, pp. 147–148 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ParabolicBox
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h p b x y z s t u a A C c : ℝ}

def Prescribed (ν : ProbabilityMeasure Landscape.Field) : Prop :=
  ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ {s t : ℝ} (hst : s < t) (x y a : ℝ), 1 ≤ a →
    (ν : Measure Landscape.Field).real {M | a*(t-s)^(1/3:ℝ) <
      |M (atTimes hst (x,y)) + (y-x)^2/(t-s)|} ≤ C * Real.exp (-c*a)

/-- Rescaling the length h time interval to unit duration. -/
def kh (hh : 0 < h) (M : Landscape.Field) : Sheet := scaleSheet h⁻¹ (slice hh M)

theorem kh_apply (hh : 0 < h) (M : Landscape.Field) (x y : ℝ) :
    kh hh M (x,y) = h^((-1:ℝ)/3) *
      M (atTimes hh (h^(2/3:ℝ)*x,h^(2/3:ℝ)*y)) := by
  change (h⁻¹)^((1:ℝ)/3) * M (atTimes hh
    ((h⁻¹)^((-2:ℝ)/3)*x,(h⁻¹)^((-2:ℝ)/3)*y)) = _
  rw [Real.inv_rpow hh.le,Real.inv_rpow hh.le,← Real.rpow_neg hh.le,← Real.rpow_neg hh.le,
    neg_div,neg_div,neg_neg]

def T2 (ν : ProbabilityMeasure Landscape.Field) : Prop :=
  ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ {h : ℝ} (hh : 0 < h) (u v a : ℝ), 1 ≤ a →
    (ν : Measure Landscape.Field).real {M | ∃ x ∈ Icc u (u+1), ∃ y ∈ Icc v (v+1),
      a < |kh hh M (x,y) + (x-y)^2|} ≤ C * Real.exp (-c*a)

/-- Composition is needed here only in the comparison direction. -/
def Joins (M : Landscape.Field) : Prop :=
  ∀ ⦃s u t : ℝ⦄ (hs : s < u) (ht : u < t) (x z y : ℝ),
    M (atTimes hs (x,z)) + M (atTimes ht (z,y)) ≤ M (atTimes (hs.trans ht) (x,y))

def PointTail (ν : ProbabilityMeasure Landscape.Field)
    (F : Landscape.Field → Landscape.Field) (C c : ℝ) : Prop :=
  ∀ ⦃s t : ℝ⦄ (hst : s < t) (x y a : ℝ), 1 ≤ a →
    (ν : Measure Landscape.Field).real {M | a*(t-s)^(1/3:ℝ) <
      |F M (atTimes hst (x,y)) + (y-x)^2/(t-s)|} ≤ C * Real.exp (-c*a)

end LPP.ParabolicBox
