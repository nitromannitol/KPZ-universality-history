module

public import LPP.Targets.Accuracy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform bounds on all prescribed kernel entries, pp. 108–109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

variable {A B N F VL₀ VR₀ VR y₀ m x t : ℝ} {U : Set ℝ}

structure Scale (A B N F : ℝ) : Prop where
  long : 0 < A
  budget : 2 ≤ B
  count : 2 ≤ N
  short : 0 < F
  enough : 10*B/N ≤ F/A
  le : F/A ≤ 1

theorem Scale.small (h : Scale A B N F) : F ≤ A := (div_le_one h.long).mp h.le

theorem Scale.aim (h : Scale A B N F) (hy : y₀ ∈ Icc (-4*B) (4*B))
    (hV : |VL₀/A - VR₀/A| ≤ 4*B+1) : |Targets.aim A N y₀ VL₀ VR₀| ≤ F :=
  (aim_le h.long h.budget (by linarith [h.count]) hy hV).trans ((le_div_iff₀ h.long).mp h.enough)

theorem Scale.extend (h : Scale A B N F) (hy : y₀ ∈ Icc (-4*B) (4*B))
    (hV : |VL₀/A - VR₀/A| ≤ 4*B+1)
    (ht : |t - Targets.aim A N y₀ VL₀ VR₀| ≤ 3/N^2*A) :
    |t| ≤ 10*B/N*A + 3/N^2*A := by
  have ha := aim_le h.long h.budget (by linarith [h.count] : 0 < N) hy hV
  rw [abs_le] at ha ht ⊢
  constructor <;> linarith

theorem Scale.room (h : Scale A B N F)
    (ht : |t| ≤ 10*B/N*A + 3/N^2*A) : t ∈ Icc (-2*F) (2*F) := by
  have hn : 0 < N := by linarith [h.count]
  have he := (le_div_iff₀ h.long).mp h.enough
  have hs := slack h.long h.count h.budget
  rw [show 20*B/N*A = 2*(10*B/N*A) by ring] at hs
  have hp := mul_pos (Real.rpow_pos_of_pos hn (-3:ℝ)) h.long
  rw [abs_le] at ht
  constructor <;> linarith

theorem Scale.zero (h : Scale A B N F) :
    |(0:ℝ)| ≤ 10*B/N*A + 3/N^2*A := by
  have hn : 0 < N := by linarith [h.count]
  have hb : 0 < B := by linarith [h.budget]
  have ha := h.long
  rw [abs_zero]
  positivity

theorem Scale.entries (h : Scale A B N F)
    (ht : |t| ≤ 10*B/N*A + 3/N^2*A) (hx : |x-t| ≤ N^(-3:ℝ)*F) :
    |x| ≤ 20*B*A/N := by
  rw [mul_div_right_comm]
  exact close_entry h.long h.count h.budget h.small ht hx

end LPP.Targets
