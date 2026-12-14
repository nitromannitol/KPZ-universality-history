module

public import LPP.Layer.StationaryBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Splitting a stationary increment at a rounded characteristic -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Directional

/-- Round down at the later layer. When the time difference is positive
this leaves at least one vertical step, even at distance one. -/
def along (v : ℝ) (a z : Site) : Site :=
  site (a.1 + ⌊v * ((layer z:ℝ) - layer a)⌋) (layer z)

@[simp] theorem layer_along (v : ℝ) (a z : Site) : layer (along v a z) = layer z :=
  layer_site ..

variable {a z : Site} {v ρ : ℝ}

theorem along_same (v : ℝ) (h : layer a = layer z) : along v a z = a := by
  simp [along, ← h]

theorem along_vertical (hv : v ∈ Ioo (0:ℝ) 1) (h : layer a < layer z) :
    a.2 < (along v a z).2 ∧ (along v a z).2 - a.2 ≤ layer z - layer a := by
  have h' : 0 < (layer z:ℝ) - layer a := sub_pos.mpr (Int.cast_lt.mpr h)
  have hl := Int.floor_nonneg.mpr (mul_pos hv.1 h').le
  have hu : ⌊v * ((layer z:ℝ) - layer a)⌋ < layer z - layer a := by
    apply Int.floor_lt.mpr
    rw [Int.cast_sub]
    exact mul_lt_of_lt_one_left h' hv.2
  simp only [along,site]
  unfold layer at *
  omega

theorem along_approx (v : ℝ) (a z : Site) :
    |((along v a z).1:ℝ) - a.1 - v*((layer z:ℝ) - layer a)| ≤ 1 := by
  simp only [along,site,Int.cast_add,add_sub_cancel_left]
  let t := v*((layer z:ℝ) - layer a)
  rw [abs_le]
  constructor <;> linarith only [Int.floor_le t,Int.lt_floor_add_one t]

theorem along_residual (hρ : 0 < ρ) (a z : Site) :
    let b := along (fraction ρ) a z
    |((b.1 - a.1:ℤ):ℝ) - ρ*(b.2 - a.2:ℤ)| ≤ ρ + 1 := by
  intro b
  have he : ((b.1-a.1:ℤ):ℝ) - ρ*(b.2 - a.2:ℤ) =
      (ρ+1)*((b.1:ℝ) - a.1 - fraction ρ*((layer z:ℝ) - layer a)) := by
    have ht : layer b = layer z := layer_along ..
    rw [← ht]
    simp only [layer,Int.cast_sub,Int.cast_add,fraction]
    field_simp
    ring
  rw [he,abs_mul,abs_of_pos (by positivity : 0 < ρ+1)]
  exact mul_le_of_le_one_right (by positivity) (along_approx ..)

end LPP.Layer
