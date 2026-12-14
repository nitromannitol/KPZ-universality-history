module

public import LPP.Landscape.Limits
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Reference-landscape inputs and the strip exit event

The symmetry identities and the one global parabolic bound are the only
literature hypotheses in this file. Numbering follows DOV22, arXiv:1812.00309v7.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LandscapeBounds
open Landscape ParabolicBox

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h s t u v x y z r a c C : ℝ} {hh : 0 < h}

def rescalePoint (hh : 0 < h) (p : Domain) : Domain :=
  ⟨((h*p.val.1.1,h^(2/3:ℝ)*p.val.1.2),(h*p.val.2.1,h^(2/3:ℝ)*p.val.2.2)),
    mul_lt_mul_of_pos_left p.property hh⟩

@[fun_prop] theorem continuous_rescalePoint (hh : 0 < h) : Continuous (rescalePoint hh) := by
  unfold rescalePoint
  fun_prop

def rescale (hh : 0 < h) (M : Landscape.Field) : Landscape.Field :=
  ⟨fun p => M (rescalePoint hh p) / h^(1/3:ℝ),
    (M.continuous.comp (continuous_rescalePoint hh)).div_const _⟩

@[simp] theorem rescale_apply (hh : 0 < h) (M : Landscape.Field) (p : Domain) :
    rescale hh M p = M (rescalePoint hh p) / h^(1/3:ℝ) := rfl

@[fun_prop] theorem continuous_rescale (hh : 0 < h) : Continuous (rescale hh) :=
  ContinuousMap.continuous_of_continuous_uncurry _
    ((continuous_fst.eval ((continuous_rescalePoint hh).comp continuous_snd)).div_const _)

theorem slice_rescale (hh : 0 < h) (M : Landscape.Field) :
    slice (show (0:ℝ) < 1 from zero_lt_one) (rescale hh M) = kh hh M := by
  ext ⟨x,y⟩
  rw [kh_apply,neg_div,Real.rpow_neg hh.le,mul_comm,← div_eq_mul_inv]
  change M (rescalePoint hh (atTimes zero_lt_one (x,y))) / _ = _
  congr 2
  apply Subtype.ext
  simp [rescalePoint,atTimes]

/-- The time-zero to time-one specialization of DOV22, Lemma 10.2 (4). -/
def skew (c : ℝ) (S : Sheet) : Sheet :=
  ⟨fun z => S (z.1,z.2+c) + ((z.1-z.2-c)^2 - (z.1-z.2)^2),by fun_prop⟩

@[fun_prop] theorem continuous_skew (c : ℝ) : Continuous (skew c) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  unfold Function.uncurry skew
  simp only [ContinuousMap.coe_mk]
  fun_prop

def size (s x t y : ℝ) := Real.sqrt (x^2+s^2+y^2+t^2) + 2

def penalty (s x t y : ℝ) : ℝ :=
  (t-s)^(1/3:ℝ) * (Real.log (2*size s x t y/(t-s)))^(4/3:ℝ) *
    (Real.log (size s x t y))^(2/3:ℝ)

def bounded (M : Landscape.Field) (a : ℝ) : Prop :=
  ∀ (s t : ℝ) (hst : s < t) (x y : ℝ),
    |M (atTimes hst (x,y)) + (x-y)^2/(t-s)| ≤ a * penalty s x t y

/-- DOV22, Lemma 10.2 and Corollary 10.7. The scale parameter here is h = q⁻³.
The bound uses the event formulation of the single random constant in the corollary. -/
structure Bounds (ν : ProbabilityMeasure Landscape.Field) : Prop where
  translation : ∀ u z, ν.map (FieldLimit.shift u z) = ν
  reversal : ν.map FieldLimit.reverse = ν
  skew : ∀ c, ν.map (slice (show (0:ℝ) < 1 from zero_lt_one)) =
    ν.map (LandscapeBounds.skew c ∘ slice (show (0:ℝ) < 1 from zero_lt_one))
  scale : ∀ {h : ℝ} (hh : 0 < h), ν.map (rescale hh) = ν
  tail : ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ a : ℝ, 0 < a →
    (ν : Measure Landscape.Field).real {M | ¬ bounded M a} ≤
      C * Real.exp (-c*a^(3/2:ℝ))

/-- Crossing the boundary of the strip along a path attaining composition. -/
def exit (r : ℝ) : Set Landscape.Field :=
  {M | ∃ x z u : ℝ, |x| ≤ r/2 ∧ |z| = r ∧ ∃ hu : 0 < u, ∃ ht : u < 1,
    M (atTimes zero_lt_one (x,0)) = M (atTimes hu (x,z)) + M (atTimes ht (z,0))}

def corrected (r a : ℝ) (M : Landscape.Field) : Prop :=
  ∀ (s t : ℝ) (hst : s < t), 0 ≤ s → t ≤ 1 → ∀ x y : ℝ, |x| ≤ r → |y| ≤ r →
    |M (atTimes hst (x,y)) + (x-y)^2/(t-s)| ≤ a * (Real.log (2+r))^2

theorem measurableSet_corrected (r a : ℝ) :
    MeasurableSet {M | corrected r a M} := by
  simp only [corrected,ofPred_forall]
  apply IsClosed.measurableSet
  repeat' (apply isClosed_iInter; intro)
  exact isClosed_le (by fun_prop) continuous_const

end LPP.LandscapeBounds
