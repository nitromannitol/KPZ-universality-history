module

public import LPP.Profile.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Normalized selected heights and oriented intervals, p. 136 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}

def Y (n : ℕ) (d : ℝ) (r : ι → ℤ) (h : Row) : ι → ℝ :=
  fun a => (h (r a) - h 0 - d * r a) / Real.sqrt n

@[fun_prop] theorem measurable_Y (n : ℕ) (d : ℝ) (r : ι → ℤ) :
    Measurable (Y n d r) := by
  unfold Y
  exact Measurable.of_eval fun _ => by fun_prop

@[fun_prop] theorem continuous_Y (n : ℕ) (d : ℝ) (r : ι → ℤ) :
    Continuous (Y n d r) := by
  unfold Y
  fun_prop

theorem Y_add_const (n : ℕ) (d : ℝ) (r : ι → ℤ) (h : Row) (c : ℝ) :
    Y n d r (fun i => h i + c) = Y n d r h := by
  funext a
  simp [Y]

theorem Y_Z (n : ℕ) (d : ℝ) (r : ι → ℤ) (s : State) (a : ι) :
    Y n d r (H 0 s) a = Z d (r a) s / Real.sqrt n := rfl

/-- Oriented interval, including the left endpoint and excluding the right. -/
def ψ (r j : ℤ) : ℝ :=
  (if j < r then 1 else 0) - (if j < 0 then 1 else 0)

theorem ψ_formula (r j : ℤ) :
    ψ r j = (if 0 ≤ j ∧ j < r then 1 else 0) - (if r ≤ j ∧ j < 0 then 1 else 0) := by
  unfold ψ
  split_ifs <;> first | omega | norm_num

theorem abs_ψ (r j : ℤ) : |ψ r j| ≤ 1 := by
  unfold ψ
  split_ifs <;> norm_num

theorem ψ_diff (r j : ℤ) :
    ψ r (j-1) - ψ r j = (if j = r then 1 else 0) - (if j = 0 then 1 else 0) := by
  unfold ψ
  split_ifs <;> first | omega | norm_num

def advance (j : ℤ) (q : ℝ) (l : ℤ) (s : State) : ℝ :=
  if l < j then J l s else if l = j then q * J j s else 0

def changeY (n : ℕ) (r : ι → ℤ) (j : ℤ) (q : ℝ) (s : State) : ι → ℝ :=
  fun b => (advance j q (r b) s - advance j q 0 s) / Real.sqrt n

end LPP.SelectedCoordinates
