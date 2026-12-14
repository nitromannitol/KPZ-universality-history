module

public import LPP.BrownianTilt.Pieces
public import LPP.BrownianTilt.Holder
public import LPP.HeightChange.Integrable
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # Three successive changes of slope, pp. 160–161 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.SlopeCycle
open Landscape Evolution TwoSided ParabolicBox HeightChange BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h r a b x y z p q s : ℝ}

/-- The slope is p outside [x,z], q between x and y, and s between y and z. -/
def drift (x y z p q s : ℝ) : Curve :=
  line p + ((q-p) • ramp x y + (s-p) • ramp y z)

theorem drift_sub (x y z p q s a b : ℝ) :
    drift x y z p q s a - drift x y z p q s b =
      p*(a-b)+(q-p)*(clip x y a - clip x y b)+(s-p)*(clip y z a - clip y z b) := by
  simp only [drift,line,ContinuousMap.add_apply,ContinuousMap.smul_apply,smul_eq_mul,ramp_apply,
    ContinuousMap.coe_mk]
  ring

private theorem clip_le (x y a b : ℝ) : clip x y a ≤ clip x y b + |a-b| := by
  unfold clip
  rw [← min_add_add_right]
  refine le_min ((min_le_left _ _).trans (le_add_of_nonneg_right (abs_nonneg _))) ?_
  apply (min_le_right _ _).trans
  rw [← max_add_add_right]
  refine max_le_max (le_add_of_nonneg_right (abs_nonneg _)) ?_
  linarith only [le_abs_self (a-b)]

private theorem clip_lip (x y a b : ℝ) : |clip x y a - clip x y b| ≤ |a-b| := by
  have h := clip_le x y b a
  rw [abs_sub_comm b a] at h
  rw [abs_le]
  constructor <;> linarith only [h,clip_le x y a b]

theorem drift_lipschitz (x y z p q s : ℝ) :
    Lipschitz (|p|+|q-p|+|s-p|) (drift x y z p q s) := by
  intro a b
  rw [drift_sub,add_mul,add_mul]
  refine (abs_add_le ..).trans (add_le_add ((abs_add_le ..).trans ?_) ?_)
  · rw [abs_mul,abs_mul]
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_left (clip_lip ..) (abs_nonneg _))
  · rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (clip_lip ..) (abs_nonneg _)

theorem drift₁ (hr : 0 ≤ r) (p q s : ℝ) {u : ℝ} (hu : |u| ≤ r) :
    drift 0 (4*r) (8*r) p q s (0+u) - drift 0 (4*r) (8*r) p q s 0 =
      if u ≤ 0 then p*u else q*u := by
  rw [drift_sub,zero_add]
  obtain ⟨hl,hh⟩ := abs_le.mp hu
  have h (t : ℝ) (ht : t ≤ r) : clip (4*r) (8*r) t = 4*r := by
    rw [clip,max_eq_left (by linarith),min_eq_right (by linarith)]
  rw [h u hh,h 0 hr,show clip 0 (4*r) 0 = 0 by simp [clip,min_eq_right (by positivity : 0 ≤ 4*r)]]
  split_ifs with he
  · rw [clip,max_eq_left he,min_eq_right (by positivity)]
    ring
  rw [clip,max_eq_right (le_of_not_ge he),min_eq_right (by linarith)]
  ring

theorem drift₂ (hr : 0 ≤ r) (p q s : ℝ) {u : ℝ} (hu : |u| ≤ r) :
    drift 0 (4*r) (8*r) p q s (4*r+u) - drift 0 (4*r) (8*r) p q s (4*r) =
      if u ≤ 0 then q*u else s*u := by
  rw [drift_sub]
  obtain ⟨hl,hh⟩ := abs_le.mp hu
  have h₁ : clip 0 (4*r) (4*r) = 4*r := by rw [clip,max_eq_right (by positivity),min_self]
  have h₂ : clip (4*r) (8*r) (4*r) = 4*r := by rw [clip,max_self,min_eq_right (by linarith)]
  rw [h₁,h₂,clip,clip,max_eq_right (by linarith : 0 ≤ 4*r+u)]
  split_ifs with he
  · rw [max_eq_left (by linarith),min_eq_right (by linarith),min_eq_right (by linarith)]
    ring
  rw [max_eq_right (by linarith),min_eq_left (by linarith),min_eq_right (by linarith)]
  ring

theorem drift₃ (hr : 0 ≤ r) (p q s : ℝ) {u : ℝ} (hu : |u| ≤ r) :
    drift 0 (4*r) (8*r) p q s (8*r+u) - drift 0 (4*r) (8*r) p q s (8*r) =
      if u ≤ 0 then s*u else p*u := by
  rw [drift_sub]
  obtain ⟨hl,hh⟩ := abs_le.mp hu
  have h (t : ℝ) (ht : 4*r ≤ t) : clip 0 (4*r) t = 4*r := by
    rw [clip,min_eq_left (ht.trans (le_max_right ..))]
  rw [h (8*r+u) (by linarith),h (8*r) (by linarith),clip,clip,
    max_eq_right (by linarith : 4*r ≤ 8*r+u),max_eq_right (by linarith : 4*r ≤ 8*r),min_self]
  split_ifs with he
  · rw [min_eq_right (by linarith)]
    ring
  rw [min_eq_left (by linarith)]
  ring

end LPP.SlopeCycle
