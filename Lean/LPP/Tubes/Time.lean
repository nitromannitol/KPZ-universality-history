module

public import LPP.Alternation.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Successive rounded cuts for Corollary 7.9 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Tubes

def time (T : ℤ) (m i : ℕ) : ℤ := (i:ℤ)*T / m

variable {T t : ℤ} {m i j : ℕ}

theorem time_floor (T : ℤ) (m i : ℕ) : time T m i = ⌊(i:ℝ)*T/m⌋ := by
  rw [Int.floor_div_natCast,← Int.cast_natCast i,← Int.cast_mul,Int.floor_intCast]
  rfl

@[simp] theorem time_zero (T : ℤ) (m : ℕ) : time T m 0 = 0 := by simp [time]

theorem time_last (T : ℤ) (hm : 0 < m) : time T m m = T := by
  rw [time_floor,mul_div_cancel_left₀ _ (by positivity),Int.floor_intCast]

theorem time_mono (hT : 0 < T) (m : ℕ) : Monotone (time T m) := by
  intro i j hij
  rw [time_floor,time_floor]
  exact Int.floor_mono (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hij) (by positivity)) (by positivity))

theorem time_inside (hT : 0 < T) (hm : 0 < m) (hi : i ≤ m) :
    time T m i ∈ Icc (0:ℤ) T :=
  ⟨(time_zero T m).ge.trans (time_mono hT m (Nat.zero_le i)),
   (time_mono hT m hi).trans (time_last T hm).le⟩

theorem time_spacing (hm : 0 < m) (h : 2*(m:ℤ) ≤ T) (i : ℕ) :
    (T:ℝ)/(2*m) ≤ (time T m (i+1):ℝ) - time T m i ∧
    (time T m (i+1):ℝ) - time T m i ≤ 2*T/m := by
  have hm' : 0 < (m:ℝ) := by positivity
  have h₀ : 2 ≤ (T:ℝ)/m := (le_div_iff₀ hm').mpr (by exact_mod_cast h)
  have ht : (T:ℝ)/(2*m) = ((T:ℝ)/m)/2 := by ring
  rw [time_floor,time_floor,Nat.cast_add,Nat.cast_one,ht,mul_div_assoc,
    mul_div_assoc (i:ℝ),mul_div_assoc (2:ℝ)]
  have hs := Int.lt_floor_add_one ((i:ℝ)*((T:ℝ)/m))
  have hs' := Int.lt_floor_add_one (((i:ℝ)+1)*((T:ℝ)/m))
  have hu := Int.floor_le ((i:ℝ)*((T:ℝ)/m))
  have hu' := Int.floor_le (((i:ℝ)+1)*((T:ℝ)/m))
  constructor <;> linarith only [h₀,hs,hs',hu,hu']


theorem time_cover (hm : 0 < m) (ht : t ∈ Icc (0:ℤ) T) :
    ∃ i : Fin m, t ∈ Icc (time T m i.val) (time T m (i.val+1)) := by
  have hh : ∃ i : ℕ, i < m ∧ t ≤ time T m (i+1) :=
    ⟨m-1,by omega,by rw [Nat.sub_add_cancel hm,time_last T hm]; exact ht.2⟩
  let i := Nat.find hh
  have hi : i < m ∧ t ≤ time T m (i+1) := Nat.find_spec hh
  refine ⟨⟨i,hi.1⟩,?_,hi.2⟩
  change time T m i ≤ t
  by_cases he : i = 0
  · rw [he,time_zero]
    exact ht.1
  by_contra! h
  have h' : i-1 < Nat.find hh := by change i-1 < i; omega
  exact Nat.find_min hh h' ⟨by omega,by rw [Nat.sub_add_cancel (by omega : 1 ≤ i)]; exact h.le⟩

end LPP.Tubes
