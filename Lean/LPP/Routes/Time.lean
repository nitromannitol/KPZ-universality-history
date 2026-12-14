module

public import LPP.Routes.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Equalized integer connection lengths, pp. 105–106 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Routes.Plan
open Priced

variable {p : Plan} {j k : ℕ}

@[simp] theorem start_zero (p : Plan) : p.start 0 = p.t₀ := by simp [start]

theorem stop_last (hN : 0 < p.N) : p.stop p.N = p.t₀+p.total := by
  rw [stop,start,Tubes.time_last _ hN,remaining]
  ring

theorem length_eq (p : Plan) (j : ℕ) :
    p.length j = Tubes.time p.remaining p.N (j+1) - Tubes.time p.remaining p.N j := by
  simp only [length,stop,start,Nat.cast_add,Nat.cast_one]
  ring

theorem Timed.length_bounds (h : p.Timed) (j : ℕ) :
    (p.remaining:ℝ)/(2*p.N) ≤ p.length j ∧ (p.length j:ℝ) ≤ 2*p.remaining/p.N := by
  rw [length_eq,Int.cast_sub]
  exact Tubes.time_spacing h.count h.enough j

theorem length_approx (p : Plan) (j : ℕ) :
    (p.remaining:ℝ)/p.N-1 < p.length j ∧
      (p.length j:ℝ) < (p.remaining:ℝ)/p.N+1 := by
  rw [length_eq,Int.cast_sub,Tubes.time_floor,Tubes.time_floor,
    Nat.cast_add,Nat.cast_one,mul_div_assoc,mul_div_assoc (j:ℝ)]
  let r := (p.remaining:ℝ)/p.N
  have h₁ := Int.lt_floor_add_one ((j:ℝ)*r)
  have h₂ := Int.lt_floor_add_one (((j:ℝ)+1)*r)
  have h₃ := Int.floor_le ((j:ℝ)*r)
  have h₄ := Int.floor_le (((j:ℝ)+1)*r)
  constructor <;> linarith only [h₁,h₂,h₃,h₄]

theorem Timed.length_ge (h : p.Timed) (j : ℕ) : 2 ≤ p.length j := by
  have hn : 0 < (p.N:ℝ) := by exact_mod_cast h.count
  have he : 2 ≤ (p.remaining:ℝ)/p.N :=
    (le_div_iff₀ hn).mpr (by exact_mod_cast h.enough)
  have hx : (1:ℝ) < p.length j := by linarith only [he,(p.length_approx j).1]
  have : (1:ℤ) < p.length j := by exact_mod_cast hx
  omega

theorem Timed.length_close (_h : p.Timed) (j k : ℕ) : |p.length j - p.length k| ≤ 1 := by
  have hl : (p.length k:ℝ) - p.length j < 2 := by
    linarith only [(length_approx p k).2,(length_approx p j).1]
  have hu : (p.length j:ℝ) - p.length k < 2 := by
    linarith only [(length_approx p j).2,(length_approx p k).1]
  have : p.length k - p.length j < 2 := by exact_mod_cast hl
  have : p.length j - p.length k < 2 := by exact_mod_cast hu
  rw [abs_le]
  omega

theorem Timed.reward_lt (h : p.Timed) (j : ℕ) : p.start j < p.stop j :=
  lt_add_of_pos_right _ h.duration

theorem Timed.link_lt (h : p.Timed) (j : ℕ) : p.stop j < p.start (j+1) :=
  sub_pos.mp (lt_of_lt_of_le (by decide : (0:ℤ) < 2) (h.length_ge j))

theorem Timed.start_mono (h : p.Timed) : StrictMono p.start :=
  strictMono_nat_of_lt_succ fun j => (h.reward_lt j).trans (h.link_lt j)

theorem Timed.stop_mono (h : p.Timed) : StrictMono p.stop :=
  fun _ _ hj => add_lt_add_left (h.start_mono hj) _

theorem Timed.separated (h : p.Timed) (hjk : j < k) : p.stop j < p.start k :=
  (h.link_lt j).trans_le (h.start_mono.monotone hjk)

theorem Timed.reward_bounds (h : p.Timed) (hj : j ≤ p.N) :
    p.t₀ ≤ p.start j ∧ p.stop j ≤ p.t₀+p.total := by
  exact ⟨p.start_zero.ge.trans (h.start_mono.monotone (Nat.zero_le _)),
    (h.stop_mono.monotone hj).trans_eq (stop_last h.count)⟩

theorem Timed.remaining_pos (h : p.Timed) : 0 < p.remaining :=
  lt_of_lt_of_le (mul_pos (by decide) (Int.natCast_pos.mpr h.count)) h.enough

/-- The two halves in the conditional tail estimate are both long.
The common reference time remains the total connection budget. -/
theorem Timed.halves (h : p.Timed) (j : ℕ) :
    let u := midpoint (p.stop j) (p.start (j+1))
    1 ≤ u - p.stop j ∧ 1 ≤ p.start (j+1) - u ∧
    (p.remaining:ℝ)/(3*(2*p.N)) ≤ ((u - p.stop j : ℤ):ℝ) ∧
    (p.remaining:ℝ)/(3*(2*p.N)) ≤ ((p.start (j+1) - u : ℤ):ℝ) := by
  have h₁ := h.length_ge j
  have h₂ := (h.length_bounds j).1
  rw [length] at h₁
  rw [length,Int.cast_sub] at h₂
  obtain ⟨a,b⟩ := midpoint_halves (k := 1) (s := p.stop j) (t := p.start (j+1))
    (by simpa only [Nat.cast_one,mul_one] using h₁)
  intro u
  rw [Int.cast_sub,Int.cast_sub]
  exact ⟨a,b,midpoint_gap h₁ h₂⟩

end LPP.Routes.Plan
