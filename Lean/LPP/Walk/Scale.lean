module

public import LPP.Walk.Upper
public import LPP.Walk.Step
public import LPP.Layer.UpperVariable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Two comparable height and width normalizations -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory Layer LowerTail Directional Contact Slab
open Real (log)
open scoped Classical

/-- A is the requested normalization, A' the one used for estimates. -/
structure Comparable (A W A' W' K : ℝ) : Prop where
  one : 1 ≤ K
  cost : 0 < A
  width : 0 < W
  cost' : 0 < A'
  width' : 0 < W'
  up : A' ≤ K*A
  down : A ≤ K*A'
  wide : W' ≤ K*W
  narrow : W ≤ K*W'

def scaleLog (K : ℝ) := K*(1+K/log 2)

variable {A W A' W' K d : ℝ}

theorem scaleLog_pos (h : 1 ≤ K) : 0 < scaleLog K := by
  have h₂ : 0 < log 2 := Real.log_pos (by norm_num)
  have hk := zero_lt_one.trans_le h
  unfold scaleLog
  positivity

theorem Comparable.x_le (h : Comparable A W A' W' K) (v c : ℝ) (z : Site) :
    |x v c W' z| ≤ K*|x v c W z| := by
  have hw := h.width
  have hw' := h.width'
  have he : x v c W' z = W/W' * x v c W z := by
    unfold x
    field_simp
  rw [he,abs_mul,abs_of_pos (by positivity : 0 < W/W')]
  exact mul_le_mul_of_nonneg_right ((div_le_iff₀ hw').mpr h.narrow) (abs_nonneg _)

theorem Comparable.span (h : Comparable A W A' W' K) (v c : ℝ) (z y : Site) :
    |x v c W z-x v c W y| ≤ K*|x v c W' z-x v c W' y| := by
  have hw := h.width
  have hw' := h.width'
  have he : x v c W z-x v c W y = W'/W * (x v c W' z-x v c W' y) := by
    unfold x
    field_simp
  rw [he,abs_mul,abs_of_pos (by positivity : 0 < W'/W)]
  exact mul_le_mul_of_nonneg_right ((div_le_iff₀ hw).mpr h.wide) (abs_nonneg _)

theorem Comparable.log_le (h : Comparable A W A' W' K) (v c : ℝ) (z : Site) :
    log (2+|x v c W' z|) ≤ (1+K/log 2)*log (2+|x v c W z|) := by
  have hk := zero_lt_one.trans_le h.one
  have h₂ : 0 < log 2 := Real.log_pos (by norm_num)
  have he : 2+|x v c W' z| ≤ K*(2+|x v c W z|) := by linarith only [h.one,h.x_le v c z]
  refine (Real.log_le_log (by positivity) he).trans ?_
  rw [Real.log_mul hk.ne' (by positivity),add_mul,one_mul,add_comm]
  have hh : K ≤ K/log 2 * log (2+|x v c W z|) :=
    (div_mul_cancel₀ K h₂.ne').symm.le.trans (mul_le_mul_of_nonneg_left (log2_le _) (by positivity))
  exact add_le_add le_rfl ((Real.log_le_sub_one_of_pos hk).trans ((sub_le_self _ zero_le_one).trans hh))

theorem Comparable.score (h : Comparable A W A' W' K) {e M D : ℝ} (hM : 0 ≤ M)
    (hd : 0 ≤ d) (hD : 0 ≤ D) (v c : ℝ) (z : Site)
    (he : e/A' ≤ M * log (2+|x v c W' z|) - d*D) :
    e/A ≤ scaleLog K * M * log (2+|x v c W z|) - d/K^2*(K*D) := by
  have hk := zero_lt_one.trans_le h.one
  have ha := h.cost
  have ha' := h.cost'
  have hq := mul_le_mul_of_nonneg_left he (div_pos ha' ha).le
  rw [show A'/A*(e/A') = e/A by field_simp,mul_sub] at hq
  refine hq.trans (sub_le_sub ?_ ?_)
  · have hh := mul_le_mul ((div_le_iff₀ ha).mpr h.up)
      (mul_le_mul_of_nonneg_left (h.log_le v c z) hM)
      (mul_nonneg hM (log_pos _).le) hk.le
    exact hh.trans_eq (by unfold scaleLog; ring)
  have hl : 1/K ≤ A'/A := (div_le_div_iff₀ hk ha).mpr (by simpa [mul_comm] using h.down)
  exact (show d/K^2*(K*D) = 1/K*(d*D) by field_simp).le.trans
    (mul_le_mul_of_nonneg_right hl (mul_nonneg hd hD))

end LPP.Walk
