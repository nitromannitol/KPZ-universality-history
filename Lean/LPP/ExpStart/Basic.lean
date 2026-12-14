module

public import LPP.ExpTight.Basic
public import LPP.Burke.Tilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Ordered leftmost starts and the drift comparison, p. 157 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ExpStart
open Landscape Layer TightGrid Burke ExpTight
open Evolution (Curve)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h x y a b ε : ℝ} {n : ℕ} {i j : ℤ} {k : ℕ → ℕ}


def start (n : ℕ) (h : ℝ) (z : Space) (j : ℤ) : ℤ :=
  Profile.ancestor (layers z.2) (2*level n h) (Burke.input (1/2) z.1) j

def loc (n : ℕ) (h : ℝ) (z : Space) (j : ℤ) : ℝ :=
  (start n h z j : ℝ) / space n 1

theorem loc_mono (n : ℕ) (h : ℝ) (z : Space) : Monotone (loc n h z) := by
  intro i j hij
  exact div_le_div_of_nonneg_right
    (Int.cast_le.mpr (Profile.ancestor_mono _ _ _ hij)) (by unfold space; positivity)

theorem start_mem (n : ℕ) (h : ℝ) (z : Space) (j : ℤ) :
    start n h z j ∈ Icc (j-2*level n h) j := by
  simpa only [start,Nat.cast_mul,Nat.cast_ofNat] using
    Profile.ancestor_mem (layers z.2) (2*level n h) (Burke.input (1/2) z.1) j

def response (n : ℕ) (h p : ℝ) (z : Space) (j : ℤ) :=
  V n h p z.1 z.2 (coord n h j)

theorem best (hn : 0 < n) (hm : 0 < level n h) (z : Space) (j : ℤ) :
    H n (1/2) z.1 (loc n h z j) +
      TightGrid.value n 2 0 2 z.2 (site (start n h z j) 0) (target n h j) =
        response n h (1/2) z j := by
  have ht : 0 < 2*level n h := by omega
  unfold response coord loc target
  rw [V_grid hn (show ⌊(n:ℝ)*h/2⌋₊ = level n h from rfl),
    show (2:ℤ)*level n h = ((2*level n h:ℕ):ℤ) by norm_cast]
  have hmem := Profile.ancestor_mem (layers z.2) (2*level n h) (Burke.input (1/2) z.1) j
  unfold start
  rw [route_grid hn ht _ _ _ hmem,Profile.ancestor_attains]

theorem compare (hn : 0 < n) (hm : 0 < level n h) (p : ℝ) (z : Space) (j : ℤ) :
    H n p z.1 (loc n h z j) - H n (1/2) z.1 (loc n h z j) ≤
      response n h p z j - response n h (1/2) z j := by
  have h₁ : H n p z.1 (loc n h z j) +
      TightGrid.value n 2 0 2 z.2 (site (start n h z j) 0) (target n h j) ≤
        response n h p z j :=
    (variational (h:=h) (m:=level n h) hn rfl hm p z.1 z.2 j).2
      (mem_image_of_mem _ (start_mem n h z j))
  linarith only [h₁,best hn hm z j]

theorem level_pos (hh : 0 < h) : ∀ᶠ n : ℕ in atTop, 0 < level n h := by
  filter_upwards [((tendsto_natCast_atTop_atTop (R:=ℝ)).atTop_mul_const hh).eventually
    (eventually_ge_atTop 2)] with n hn
  exact Nat.floor_pos.mpr (by linarith)

end LPP.ExpStart
