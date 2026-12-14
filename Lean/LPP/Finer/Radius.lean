module

public import LPP.Finer.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Rounding the capture radius in units of the smaller width -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter

namespace LPP.Finer
open InnerBox

variable {β R F : ℝ}

/-- Absorb the sublinear term, then round up to an integer. The index bound
is chosen before any of the finitely many capture tests. -/
theorem radius_selection (hβ : β ∈ Ico (0:ℝ) 1) (hR : 1 ≤ R) (hF : 0 < F) :
    ∃ D₀ : ℝ, 1 ≤ D₀ ∧ ∀ M : ℝ, ∃ N : ℕ, ∀ D ∈ Icc D₀ M,
      F*D^β ≤ D-1 ∧ ∃ n : ℕ, 1 ≤ n ∧ n ≤ N ∧ F*D^β*R ≤ n ∧ ((n:ℝ)+2)*R ≤ D := by
  have hr := zero_lt_one.trans_le hR
  obtain ⟨K,hK⟩ := eventually_atTop.1 ((tendsto_rpow_atTop (sub_pos.mpr hβ.2)).eventually
    (eventually_ge_atTop (F*R*R+4*R)))
  refine ⟨max 1 K,le_max_left ..,fun M => ⟨⌈F*M^β*R⌉₊+1,?_⟩⟩
  intro D hD
  obtain ⟨h₁,h₂⟩ := max_le_iff.mp hD.1
  have hd := zero_lt_one.trans_le h₁
  have hx := Real.one_le_rpow h₁ hβ.1
  have hh := mul_le_mul_of_nonneg_left (hK D h₂) (by positivity : 0 ≤ D^β)
  rw [← Real.rpow_add hd,show β+(1-β)=1 by ring,Real.rpow_one] at hh
  have h₃ : (F*D^β*R+4)*R ≤ D := by
    linarith only [hh,mul_le_mul_of_nonneg_right hx hr.le]
  refine ⟨?_,⌈F*D^β*R⌉₊+1,by omega,Nat.succ_le_succ ?_,?_,?_⟩
  · have h₄ := le_mul_of_one_le_right (by positivity : 0 ≤ F*D^β) hR
    have h₅ := le_mul_of_one_le_right (by positivity : 0 ≤ F*D^β*R+4) hR
    linarith only [h₃,h₄,h₅]
  · exact Nat.ceil_mono (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow hd.le hD.2 hβ.1) hF.le) hr.le)
  · exact (Nat.le_ceil _).trans (Nat.cast_le.mpr (by omega))
  · refine le_trans (mul_le_mul_of_nonneg_right ?_ hr.le) h₃
    rw [Nat.cast_add,Nat.cast_one]
    linarith only [Nat.ceil_lt_add_one (by positivity : 0 ≤ F*D^β*R)]

theorem radius_power {f : Frame} (hg : f.Good) (hD : 1 ≤ f.g.D)
    (hβ : 0 ≤ β) (C : ℝ) :
    radius f (C*f.g.D^β) ≤ radius f C * f.g.D^β := by
  have he : radius f (C*f.g.D^β) = radius f 0 + 2*C*f.g.D^β/f.b₀ := by
    unfold radius
    ring
  have hf : radius f C * f.g.D^β = radius f 0 * f.g.D^β + 2*C*f.g.D^β/f.b₀ := by
    unfold radius
    ring
  rw [he,hf]
  have hp : 0 ≤ radius f 0 := by
    have := hg.side
    have := hg.center
    have := hg.pos
    have := hg.rate
    have := hg.tilt.1
    unfold radius
    positivity
  exact add_le_add (le_mul_of_one_le_right hp (Real.one_le_rpow hD hβ)) le_rfl

end LPP.Finer

