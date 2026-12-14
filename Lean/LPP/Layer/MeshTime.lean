module

public import LPP.Layer.Beyond
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Mesh layers covering every possible ending time, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Stationary Directional Shape Contact LowerTail Slab
open scoped Classical

variable {R : ℝ} {T s₀ t : ℤ}

/-- Round the evenly spaced real mesh down. Repeated layers cause no
problem, including when the nominal spacing is less than one. -/
def meshTime (s₀ T : ℤ) (R : ℝ) (i : ℕ) : ℤ :=
  s₀ + ⌊(i:ℝ)*T/(16*R)⌋

def meshGrid (R : ℝ) : Finset ℕ := Finset.range (⌈16*R⌉₊+1)

theorem mesh_card (hR : 2 ≤ R) : ((meshGrid R).card:ℝ) ≤ 18*R := by
  rw [meshGrid,Finset.card_range,Nat.cast_add,Nat.cast_one]
  linarith only [hR,Nat.ceil_lt_add_one (by linarith : 0 ≤ 16*R)]

theorem mesh_time (hT : 0 < T) (hR : 2 ≤ R) (hl : s₀ ≤ t) (hu : t ≤ s₀+T) :
    ∃ i ∈ meshGrid R, t ≤ meshTime s₀ T R i ∧
      (meshTime s₀ T R i:ℝ)-t ≤ (T:ℝ)/(16*R) := by
  have hT' : (0:ℝ) < T := Int.cast_pos.mpr hT
  have hr : 0 < 16*R := by linarith
  let y := ((t:ℝ)-s₀)*(16*R)/T
  have h₀ : 0 ≤ y := div_nonneg
    (mul_nonneg (sub_nonneg.mpr (Int.cast_le.mpr hl)) hr.le) hT'.le
  have hle : (t:ℝ)-s₀ ≤ T := by exact_mod_cast (show t-s₀ ≤ T by omega)
  have hy : y ≤ 16*R := (div_le_iff₀ hT').mpr
    ((mul_le_mul_of_nonneg_right hle hr.le).trans_eq (mul_comm ..))
  refine ⟨⌈y⌉₊,Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.ceil_mono hy)),?_,?_⟩
  · rw [meshTime,← sub_le_iff_le_add',Int.le_floor,Int.cast_sub,le_div_iff₀ hr]
    exact (div_le_iff₀ hT').mp (Nat.le_ceil y)
  · have h := (lt_div_iff₀ hT').mp
      (show (⌈y⌉₊:ℝ)-1 < ((t:ℝ)-s₀)*(16*R)/T by
        change (⌈y⌉₊:ℝ)-1 < y
        linarith only [Nat.ceil_lt_add_one h₀])
    have hx : (⌈y⌉₊:ℝ)*T/(16*R) ≤ (t:ℝ)-s₀+T/(16*R) := by
      rw [div_le_iff₀ hr,add_mul,div_mul_cancel₀ _ hr.ne']
      linarith only [h]
    rw [meshTime,Int.cast_add]
    linarith only [(Int.floor_le _).trans hx]

end LPP.Layer
