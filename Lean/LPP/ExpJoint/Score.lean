module

public import LPP.ExpStart.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Passing individual exponential grid scores to the limit, p. 157 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ExpJoint
open Landscape Layer TightGrid Burke ExpTight
open Evolution (Curve)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h x y a b ε : ℝ} {n : ℕ} {i j : ℤ} {k : ℕ → ℕ}

open ExpStart LimitCut

variable {z : ℕ → Space} {J I : ℕ → ℤ} {M : Landscape.Field} {f : Curve}


def data (n : ℕ) (z : Space) : Curve × Landscape.Field :=
  (H n (1/2) z.1, interpolant n (1/2) 2 1 0 2 z.2)

theorem measurable_data (n : ℕ) : Measurable (data n) :=
  ((measurable_H ..).comp measurable_fst).prodMk
    ((continuous_interpolant ..).measurable.comp measurable_snd)

def evalScore (n : ℕ) (h : ℝ) (z : Space) (i j : ℤ) :=
  H n (1/2) z.1 (i / space n 1) +
    TightGrid.value n 2 0 2 z.2 (site i 0) (target n h j)

theorem terminal (hk : Tendsto k atTop atTop) (hh : 0 < h)
    (hj : Tendsto (fun n => coord (k n) h (J n)) atTop (𝓝 y)) :
    FieldLimit.Approaches k (1/2) 1 (fun n => target (k n) h (J n)) (h,y) := by
  constructor
  · simpa only [target_layer,Int.cast_mul,Int.cast_ofNat,Int.cast_natCast,Function.comp_def]
      using (level_time hh).comp hk
  simpa only [pos_target] using hj

theorem initial
    (hi : Tendsto (fun n => (I n:ℝ)/space (k n) 1) atTop (𝓝 x)) :
    FieldLimit.Approaches k (1/2) 1 (fun n => site (I n) 0) (0,x) := by
  constructor
  · simp
  simp only [pos,Layer.x,layer_site,Int.cast_zero,mul_zero,sub_zero]
  exact hi

theorem valid (hk : Tendsto k atTop atTop) (hh : 0 < h)
    (hi : Tendsto (fun n => (I n:ℝ)/space (k n) 1) atTop (𝓝 x))
    (hj : Tendsto (fun n => coord (k n) h (J n)) atTop (𝓝 y)) :
    ∀ᶠ n in atTop, I n ∈ Icc (J n - 2*level (k n) h) (J n) := by
  filter_upwards [DV.feasible hk hh (initial hi) (terminal hk hh hj)] with n hn
  have hm := site_le_site_iff.mp hn.1
  unfold Communicate at hm
  constructor <;> omega

theorem score_limit (hk : Tendsto k atTop atTop) (hh : 0 < h)
    (hp : Tendsto (fun n => data (k n) (z n)) atTop (𝓝 (f,M)))
    (hi : Tendsto (fun n => (I n:ℝ)/space (k n) 1) atTop (𝓝 x))
    (hj : Tendsto (fun n => coord (k n) h (J n)) atTop (𝓝 y)) :
    Tendsto (fun n => evalScore (k n) h (z n) (I n) (J n)) atTop
      (𝓝 (Evolution.score hh f M x y)) := by
  have h₁ := initial hi
  have h₂ := terminal hk hh hj
  have ha := ((continuous_fst.tendsto _).comp hp).eval hi
  have hb := ((continuous_snd.tendsto _).comp hp).eval
    (tendsto_gridPoint hh h₁.1 h₂.1 h₁.2 h₂.2)
  refine (ha.add hb).congr' ?_
  filter_upwards [hk.eventually (eventually_gt_atTop 0),hk.eventually (level_pos hh)] with n hn hl
  have hlt : layer (site (I n) 0) < layer (target (k n) h (J n)) := by
    rw [layer_site,target_layer]; omega
  exact congrArg (H (k n) (1/2) (z n).1 ((I n:ℝ)/space (k n) 1) + ·)
    (interpolant_grid hn zero_lt_one hlt)

end LPP.ExpJoint
