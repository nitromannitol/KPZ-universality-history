module

public import LPP.Record.EntranceBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The cells containing slab entrances, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record
open Stationary LowerTail

/-- Index of the interval containing x at the bottom of slab l. -/
def slabIndex (H : ℤ) (ρ : ℝ) (w : ℕ) (l : ℕ) (x : ℤ) : ℤ :=
  ⌊((x:ℝ)-ρ*l*H)/w⌋

/-- First integer station of the interval indexed by k. -/
def slabLeft (H : ℤ) (ρ : ℝ) (w : ℕ) (l : ℕ) (k : ℤ) : ℤ :=
  ⌈ρ*l*H + k*(w:ℝ)⌉

/-- The shifted weight field, before restricting to the counted rows. -/
def slabField (H : ℤ) (ρ : ℝ) (w : ℕ) (l : ℕ) (k : ℤ) (s : State) : Site → ℝ :=
  translate (slabLeft H ρ w l k,(l:ℤ)*H) (weights s)

theorem measurable_slabField (H : ℤ) (ρ : ℝ) (w : ℕ) (l : ℕ) (k : ℤ) :
    Measurable (slabField H ρ w l k) :=
  Measurable.of_eval fun v => (measurable_pi_apply (v+(slabLeft H ρ w l k,(l:ℤ)*H))).snd

theorem slabField_preserving {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    (hν : RecoveringLaw (iidLaw μ) ν) (H : ℤ) (ρ : ℝ) (w : ℕ) (l : ℕ) (k : ℤ) :
    MeasurePreserving (slabField H ρ w l k) (ν : Measure State) (iid μ) :=
  (iid_translate μ _).comp (hν.weights_preserving rfl)

@[simp] theorem slabIndex_zero (H : ℤ) (ρ : ℝ) (w : ℕ) : slabIndex H ρ w 0 0 = 0 := by
  simp [slabIndex]

theorem measurable_slabIndex_K (H : ℤ) (ρ : ℝ) (w l : ℕ) :
    Measurable (fun s => slabIndex H ρ w l (K H l s)) :=
  (measurable_of_countable (slabIndex H ρ w l)).comp (measurable_K H l)

variable {H x y k : ℤ} {ρ : ℝ} {w l : ℕ}

/-- Real interval before rounding its left endpoint. -/
theorem slabIndex_bounds (hw : 0 < w) (h : slabIndex H ρ w l x = k) :
    ρ*l*H + k*(w:ℝ) ≤ x ∧ (x:ℝ) < ρ*l*H + k*(w:ℝ) + w := by
  subst k
  have hw' : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  have hl := (le_div_iff₀ hw').mp (Int.floor_le (((x:ℝ)-ρ*l*H)/w))
  have hu := (div_lt_iff₀ hw').mp (Int.lt_floor_add_one (((x:ℝ)-ρ*l*H)/w))
  unfold slabIndex
  constructor <;> linarith only [hl,hu]

theorem slabIndex_offset (hw : 0 < w) (h : slabIndex H ρ w l x = k) :
    ∃ i : ℕ, i < w ∧ slabLeft H ρ w l k + (i:ℤ) = x := by
  obtain ⟨hl,hu⟩ := slabIndex_bounds hw h
  have hle : slabLeft H ρ w l k ≤ x := Int.ceil_le.mpr hl
  have hlt : x < slabLeft H ρ w l k + w := by
    have hi := Int.le_ceil (ρ*l*H + k*(w:ℝ))
    unfold slabLeft
    exact_mod_cast hu.trans_le (add_le_add hi le_rfl)
  exact ⟨(x - slabLeft H ρ w l k).toNat,by omega,by omega⟩

theorem slabIndex_translate (hw : 0 < w) (h : slabIndex H ρ w l x = k) (s : State) :
    ∃ i : ℕ, i < w ∧ translate (i,0) (slabField H ρ w l k s) =
      translate (x,(l:ℤ)*H) (weights s) := by
  obtain ⟨i,hi,he⟩ := slabIndex_offset hw h
  refine ⟨i,hi,?_⟩
  funext v
  simp only [slabField,translate,add_assoc,Prod.mk_add_mk,zero_add,
    (add_comm _ _).trans he]

/-- The normalized displacement controls one step of the variation. -/
theorem slabIndex_step (hw : 0 < w) (H : ℤ) (ρ : ℝ) (l : ℕ) (x y : ℤ) :
    |(slabIndex H ρ w (l+1) y:ℝ) - slabIndex H ρ w l x| - 1 ≤
      |(y:ℝ)-x-ρ*H| / w := by
  have hw' : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  obtain ⟨hl,hu⟩ := slabIndex_bounds (H := H) (ρ := ρ) (l := l) (x := x) hw rfl
  obtain ⟨hl',hu'⟩ := slabIndex_bounds (H := H) (ρ := ρ) (l := l+1) (x := y) hw rfl
  rw [Nat.cast_succ] at hl' hu'
  rw [le_div_iff₀ hw',sub_mul,one_mul]
  nth_rw 1 [← abs_of_pos hw']
  rw [← abs_mul,sub_le_iff_le_add,abs_le]
  constructor <;> linarith only [hl,hu,hl',hu',le_abs_self ((y:ℝ)-x-ρ*H),
    neg_le_abs ((y:ℝ)-x-ρ*H)]

end LPP.Record

