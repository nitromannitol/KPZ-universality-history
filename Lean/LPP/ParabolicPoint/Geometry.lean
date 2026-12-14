module

public import LPP.FieldLimit.Snap
public import LPP.Curvature.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Directions of moving lattice pairs -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ParabolicPoint
open Landscape

open FieldLimit TightGrid Layer Shape Contact NeighborWidth
variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b s t x y R : ℝ} {ν : ProbabilityMeasure Landscape.Field}
  {k : ℕ → ℕ} {a z : ℕ → Site}

def duration (a z : Site) : ℤ := layer z - layer a

def direction (a z : Site) : ℝ := ((z.1:ℝ) - a.1) / duration a z

def slopeAt (μ : Measure ℝ) [IsProbabilityMeasure μ] (a z : Site) : ℝ :=
  deriv (simplex μ) (direction a z)

theorem duration_div (ha : Approaches k v β a (s,x)) (hz : Approaches k v β z (t,y)) :
    Tendsto (fun n => (duration (a n) (z n):ℝ) / k n) atTop (𝓝 (t-s)) := by
  simpa only [duration,Int.cast_sub,sub_div] using hz.1.sub ha.1

theorem cube_power {N : ℕ} (hN : 0 < N) :
    (N:ℝ)^(1/3:ℝ) * (N:ℝ)^(2/3:ℝ) = N := by
  rw [← Real.rpow_add (by positivity : (0:ℝ) < N)]
  norm_num

theorem direction_rescale {N : ℕ} (hN : 0 < N) (hβ : 0 < β) (v : ℝ)
    {a z : Site} (ht : 0 < duration a z) :
    (N:ℝ)^(1/3:ℝ) * (direction a z - v) =
      β * (pos N v β z - pos N v β a) / ((duration a z:ℝ)/N) := by
  have hN' : (0:ℝ) < N := by positivity
  have hT : (0:ℝ) < duration a z := by positivity
  simp only [direction,pos,Layer.x,space]
  field_simp
  have e : (duration a z:ℝ) = (layer z:ℝ) - layer a := Int.cast_sub ..
  rw [e]
  linear_combination ((z.1:ℝ) - a.1 - v * ((layer z:ℝ) - layer a)) * cube_power hN

theorem scaled_direction_limit (hk : Tendsto k atTop atTop) (hβ : 0 < β) (hst : s < t)
    (ha : Approaches k v β a (s,x)) (hz : Approaches k v β z (t,y)) :
    Tendsto (fun n => (k n:ℝ)^(1/3:ℝ) * (direction (a n) (z n) - v))
      atTop (𝓝 (β*(y-x)/(t-s))) := by
  apply ((tendsto_const_nhds.mul (hz.2.sub ha.2)).div (duration_div ha hz)
    (sub_pos.mpr hst).ne').congr'
  filter_upwards [hk.eventually (eventually_gt_atTop 0),
    LimitCut.eventually_layer_lt hk hst ha.1 hz.1] with n hn h
  exact (direction_rescale hn hβ v (sub_pos.mpr h)).symm

theorem direction_limit (hk : Tendsto k atTop atTop) (hβ : 0 < β) (hst : s < t)
    (ha : Approaches k v β a (s,x)) (hz : Approaches k v β z (t,y)) :
    Tendsto (fun n => direction (a n) (z n)) atTop (𝓝 v) := by
  have hn := (tendsto_rpow_atTop (show (0:ℝ) < 1/3 by norm_num)).comp
    (tendsto_natCast_atTop_atTop.comp hk)
  have h := ((scaled_direction_limit hk hβ hst ha hz).div_atTop hn).add_const v
  rw [zero_add] at h
  apply h.congr'
  filter_upwards [hk.eventually (eventually_gt_atTop 0)] with n hN
  dsimp
  field_simp
  ring

theorem aligned (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1)
    (hk : Tendsto k atTop atTop) (hβ : 0 < β) (hst : s < t)
    (ha : Approaches k v β a (s,x)) (hz : Approaches k v β z (t,y)) :
    ∀ᶠ n in atTop, 0 < duration (a n) (z n) ∧ a n ≤ z n ∧
      |slopeAt μ (a n) (z n)| ≤ |deriv (simplex μ) v| + 1 ∧
      ((z n).1:ℝ) - (a n).1 = velocity μ (slopeAt μ (a n) (z n)) * duration (a n) (z n) := by
  have hh := direction_limit hk hβ hst ha hz
  have hq := (Curvature.continuousAt_deriv_simplex hμ hv).tendsto.comp hh
  filter_upwards [LimitCut.eventually_layer_lt hk hst ha.1 hz.1,
    hh.eventually (isOpen_Ioo.mem_nhds hv),
    hq.abs.eventually (gt_mem_nhds (lt_add_one _))] with n hn hw hd
  have ht : (0:ℝ) < duration (a n) (z n) := Int.cast_pos.mpr (sub_pos.mpr hn)
  have h : Communicate (layer (a n)) (layer (z n)) (a n).1 (z n).1 := by
    have hlo := (div_pos_iff_of_pos_right ht).mp hw.1
    have hhi := (div_lt_one ht).mp hw.2
    unfold Communicate
    unfold duration at hhi
    constructor
    · exact_mod_cast hlo.le
    · exact_mod_cast hhi.le
  refine ⟨sub_pos.mpr hn,by simpa only [site_layer] using site_le_site_iff.mpr h,
    le_of_lt hd,?_⟩
  rw [slopeAt,Curvature.velocity_deriv_simplex hμ hw,direction,div_mul_cancel₀ _ ht.ne']

end LPP.ParabolicPoint
