module

public import LPP.TightWindow.Corners
public import LPP.Landscape.Reference
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Approximation of real spacetime coordinates at common integer layers -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.LimitCut
open Landscape Layer Shape Contact TightGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure Landscape.Field}
  {v α β d b R θ ψ c B s t u x y z : ℝ}
  {ω : Site → ℝ} {N : ℕ} {a i w : Site}

open TightWindow
variable {k : ℕ → ℕ}

def snap (N : ℕ) (v β s x : ℝ) : Site :=
  site ⌊v*(N*s)+space N β*x⌋ ⌊N*s⌋

@[simp] theorem layer_snap (N : ℕ) (v β s x : ℝ) :
    layer (snap N v β s x) = ⌊N*s⌋ := layer_site ..

theorem snap_near (N : ℕ) (v β s x : ℝ) : Near N v β (s,x) (snap N v β s x) := by
  have hh (t : ℝ) : |(⌊t⌋:ℝ)-t| ≤ 1 := by
    rw [abs_le]
    constructor <;> linarith [Int.lt_floor_add_one t,Int.floor_le t]
  exact near_site (hh _) (hh _)

theorem tendsto_time (hk : Tendsto k atTop atTop) (v β s x : ℝ) :
    Tendsto (fun n => (layer (snap (k n) v β s x):ℝ)/k n) atTop (𝓝 s) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_
    ((tendsto_const_nhds (x := (1:ℝ))).div_atTop (tendsto_natCast_atTop_atTop.comp hk))
  filter_upwards [hk.eventually (eventually_gt_atTop 0)] with n hn
  have hp : 0 < (k n:ℝ) := by exact_mod_cast hn
  rw [Real.norm_eq_abs,div_sub' hp.ne',abs_div,abs_of_pos hp]
  exact div_le_div_of_nonneg_right (snap_near _ _ _ _ _).1 hp.le

theorem tendsto_pos (hk : Tendsto k atTop atTop) (hβ : 0 < β) (v s x : ℝ) :
    Tendsto (fun n => pos (k n) v β (snap (k n) v β s x)) atTop (𝓝 x) := by
  have hw : Tendsto (fun n => space (k n) β) atTop atTop :=
    ((tendsto_rpow_atTop (by norm_num : (0:ℝ) < 2/3)).comp
      (tendsto_natCast_atTop_atTop.comp hk)).const_mul_atTop hβ
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_
    ((tendsto_const_nhds (x := 1+|v|)).div_atTop hw)
  filter_upwards [hk.eventually (eventually_gt_atTop 0)] with n hn
  rw [Real.norm_eq_abs]
  exact (snap_near _ _ _ _ _).error hn hβ

end LPP.LimitCut
