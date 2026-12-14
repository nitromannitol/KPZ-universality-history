module

public import LPP.Walk.Clean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The one-step costs and moving coordinates for all options -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Walk
open BlockDensity ProbabilityTheory
open scoped Classical

variable {d b v c A W : ℝ} {μ : Measure ℝ} {ω : ArrayEnv}
    {s : ℤ} {o : Option Site} {π : Trace}

theorem value_unit (μ : Measure ℝ) (o : Option Site) {z : Site}
    (h : ω z ∈ Icc (0:ℝ) 1) : value μ o ω z ∈ Icc (0:ℝ) 1 := by
  cases o
  · exact h
  rw [value]
  split
  · exact ⟨cdf_nonneg ..,cdf_le_one ..⟩
  exact h

theorem step_cast (h : Valid o s (s+1) π) : |(π (s+1):ℝ)-π s| ≤ 1 := by
  have h₀ := (h (s+1) ⟨by omega,le_rfl⟩).step
  rw [add_sub_cancel_right] at h₀
  exact_mod_cast h₀

theorem step_energy (h : Valid o s (s+1) π) (hA : 0 < A) (μ : Measure ℝ)
    (hw : ω (vertex π (s+1)) ∈ Icc (0:ℝ) 1) (d b : ℝ) :
    |energy μ o ω d b A s (s+1) π| ≤ (1+|d|+|b|)/A := by
  have hx : |value μ o ω (vertex π (s+1))| ≤ 1 :=
    (abs_of_nonneg (value_unit μ o hw).1).le.trans (value_unit μ o hw).2
  rw [energy_one,abs_div,abs_of_pos hA]
  refine div_le_div_of_nonneg_right ((abs_sub ..).trans (add_le_add
    ((abs_sub ..).trans (add_le_add hx ?_)) le_rfl)) hA.le
  rw [abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) (step_cast h)

theorem step_x (h : Valid o s (s+1) π) (hv : |v| ≤ 1) (c : ℝ) (hW : 0 < W) :
    |Layer.x v c W (vertex π s)-Layer.x v c W (vertex π (s+1))| ≤ 2/W := by
  rw [abs_sub_comm,Layer.x,Layer.x,fst_vertex,fst_vertex,layer_vertex,layer_vertex,← sub_div,
    abs_div,abs_of_pos hW]
  refine div_le_div_of_nonneg_right ?_ hW.le
  push_cast
  rw [show (π (s+1):ℝ)-v*((s:ℝ)+1)-c-((π s:ℝ)-v*s-c) =
    ((π (s+1):ℝ)-π s)-v by ring]
  exact (abs_sub ..).trans ((add_le_add (step_cast h) hv).trans_eq (by norm_num))

theorem stay (o : Option Site) (s i : ℤ) : Valid o s (s+1) (fun _ => i) :=
  fun u _ => allowed_stay o u i

end LPP.Walk
