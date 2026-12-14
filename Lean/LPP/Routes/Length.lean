module

public import LPP.Routes.Time
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Comparing the prescribed lengths with the reference height, p. 106 -/

@[expose] public section
noncomputable section

namespace LPP.Routes.Plan

variable {p : Plan} {T : ℤ} {R : ℝ}

theorem remaining_bounds (hτ : 0 < p.τ) (hq : 4*((p.N:ℤ)+1)*p.τ ≤ p.total) :
    p.total ≤ 2*p.remaining ∧ p.remaining ≤ p.total := by
  unfold remaining
  have h : 0 ≤ ((p.N:ℤ)+1)*p.τ := by positivity
  constructor <;> linarith only [h,hq]

theorem timed (hN : 0 < p.N) (hτ : 0 < p.τ) (hq : 4*((p.N:ℤ)+1)*p.τ ≤ p.total)
    (hR : 0 < R) (hl : (T:ℝ)/R ≤ p.total) (hbig : 4*R*p.N ≤ T) : p.Timed := by
  have ht : 4*(p.N:ℝ) ≤ p.total := by
    refine le_trans ((le_div_iff₀ hR).mpr ?_) hl
    exact le_trans (le_of_eq (by ring)) hbig
  have ht' : 4*(p.N:ℤ) ≤ p.total := by exact_mod_cast ht
  exact ⟨hN,hτ,by linarith only [ht',(remaining_bounds hτ hq).1]⟩

theorem Timed.length_scale (h : p.Timed) (hq : 4*((p.N:ℤ)+1)*p.τ ≤ p.total)
    (_hR : 0 < R) (hl : (T:ℝ)/R ≤ p.total) (hu : (p.total:ℝ) ≤ R*T) (j : ℕ) :
    (T:ℝ)/((4*R)*p.N) ≤ p.length j ∧ (p.length j:ℝ) ≤ (4*R)*T/p.N := by
  have hn : 0 < (p.N:ℝ) := Nat.cast_pos.mpr h.count
  have hh : 0 ≤ (p.remaining:ℝ) := Int.cast_nonneg h.remaining_pos.le
  obtain ⟨ha,hb⟩ := remaining_bounds h.duration hq
  have ha' : (p.total:ℝ) ≤ 2*p.remaining := by exact_mod_cast ha
  have hb' : (p.remaining:ℝ) ≤ p.total := by exact_mod_cast hb
  obtain ⟨h₁,h₂⟩ := h.length_bounds j
  constructor
  · refine le_trans ?_ h₁
    calc
      (T:ℝ)/((4*R)*p.N) = ((T:ℝ)/R)/(4*p.N) := by rw [div_div]; ring
      _ ≤ (2*(p.remaining:ℝ))/(4*p.N) :=
        div_le_div_of_nonneg_right (hl.trans ha') (by positivity)
      _ = (p.remaining:ℝ)/(2*p.N) := by ring
  exact h₂.trans (div_le_div_of_nonneg_right (by linarith only [hh,hb',hu]) hn.le)

end LPP.Routes.Plan
