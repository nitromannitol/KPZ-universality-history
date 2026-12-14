module

public import LPP.TightConnections.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Partition by duration and grid ordinates, p. 145 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.TightGrid

open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b v R Y : ℝ}
  {ω : Site → ℝ} {s t : ℤ} {N : ℕ} {a z : Site}

namespace Connection

variable {k : ℕ} {H : ℤ}

/-- The bin index is the integer part of the full duration divided by the path duration. -/
def chunk (N : ℕ) (R : ℝ) (k : ℕ) : ℤ := max 1 ⌈2*R*N/((k:ℝ)+1)⌉

theorem chunk_pos (N : ℕ) (R : ℝ) (k : ℕ) : 0 < chunk N R k :=
  lt_of_lt_of_le zero_lt_one (le_max_left ..)

theorem chunk_scale (N : ℕ) (R : ℝ) (k : ℕ) :
    2*R*N ≤ ((k:ℝ)+1) * (chunk N R k:ℝ) := by
  rw [mul_comm ((k:ℝ)+1),← div_le_iff₀ (by positivity)]
  exact (Int.le_ceil _).trans (Int.cast_le.mpr (le_max_right ..))

theorem partition (hH : 0 < H) (h : (H:ℝ) ≤ 2*R*N) :
    ∃ k : ℕ, chunk N R k ≤ H ∧ H ≤ 2 * chunk N R k ∧ ((k:ℝ)+1)*H ≤ 4*R*N := by
  have h₀ : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  let k := ⌊2*R*N/(H:ℝ)⌋₊
  have h₁ : k * (H:ℝ) ≤ 2*R*N :=
    (le_div_iff₀ h₀).mp (Nat.floor_le (div_nonneg (h₀.le.trans h) h₀.le))
  have h₂ : 2*R*N < ((k:ℝ)+1) * H :=
    (div_lt_iff₀ h₀).mp (Nat.lt_floor_add_one _)
  have h₃ := chunk_scale N R k
  refine ⟨k,?_,?_,by linarith only [h₁,h]⟩
  · refine max_le hH (Int.ceil_le.mpr ?_)
    rw [div_le_iff₀ (by positivity),mul_comm (H:ℝ)]
    exact h₂.le
  · apply Int.cast_le (R:=ℝ) |>.mp
    push_cast
    exact le_of_mul_le_mul_left (by linarith only [h,h₁,h₃])
      (show 0 < (k:ℝ)+1 by positivity)

def indices (k : ℕ) := Finset.Icc (-(k:ℤ)-2) (k+2)

theorem card_indices (k : ℕ) : (indices k).card = 2*k+5 := by
  rw [indices,Int.card_Icc]
  omega

theorem cover {u x : ℝ} (hu : 0 < u) (hx : |x| ≤ ((k:ℝ)+1)*u) :
    ∃ i ∈ indices k, (i:ℝ)*u ≤ x ∧ x ≤ (i:ℝ)*u+u := by
  let i := ⌊x/u⌋
  have h₁ : (i:ℝ)*u ≤ x := (le_div_iff₀ hu).mp (Int.floor_le _)
  have h₂ : x < ((i:ℝ)+1)*u := (div_lt_iff₀ hu).mp (Int.lt_floor_add_one _)
  obtain ⟨h₃,h₄⟩ := abs_le.mp hx
  refine ⟨i,?_,h₁,by linarith only [h₂]⟩
  rw [indices,Finset.mem_Icc]
  constructor
  · apply Int.cast_le (R:=ℝ) |>.mp
    push_cast
    exact le_of_mul_le_mul_right (by linarith only [h₂,h₃]) hu
  · apply Int.cast_le (R:=ℝ) |>.mp
    push_cast
    exact le_of_mul_le_mul_right (by linarith only [h₁,h₄,hu]) hu

end Connection

end LPP.TightGrid
