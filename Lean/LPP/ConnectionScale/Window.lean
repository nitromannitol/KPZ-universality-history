module

public import LPP.ConnectionScale.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-! # Uniform width of the station windows at fixed record parameter -/

@[expose] public section
noncomputable section
open Set Filter

namespace LPP.ConnectionScale

/-- After the threshold for N is fixed, the radius can be chosen
simultaneously for all the finitely many possible values of N. -/
theorem choose_radius {L g C Y ν : ℝ} (hg : 0 < g)
    (hC : 0 < C) (hY : 0 < Y) (hν : 0 < ν) :
    ∃ a₀ : ℝ, 0 < a₀ ∧ ∀ {a : ℝ}, 0 < a → a ≤ a₀ →
    ∀ N : ℝ, 0 < N → 4*L/g ≤ N → N ≤ Y →
      a ≤ 1/(N+1) ∧ 2*a+L/N ≤ g/2 ∧
      ∀ {W u : ℝ}, W/u ≤ C*N → 2*a*W/u ≤ min 1 ν := by
  refine ⟨min (1/(Y+1)) (min (g/8) (min 1 ν/(2*(C*Y)))),by positivity,?_⟩
  intro a ha ha₀ N hN hl hu
  obtain ⟨h₁,h₂'⟩ := le_min_iff.mp ha₀
  obtain ⟨h₂,h₃⟩ := le_min_iff.mp h₂'
  refine ⟨h₁.trans (div_le_div_of_nonneg_left zero_le_one (by positivity)
    (add_le_add hu le_rfl)),?_,?_⟩
  · have he : L/N ≤ g/4 := by
      rw [div_le_iff₀ hN]
      linarith only [(div_le_iff₀ hg).mp hl]
    linarith only [he,h₂]
  · intro W u h
    rw [mul_div_assoc]
    have h' := h.trans (mul_le_mul_of_nonneg_left hu hC.le)
    refine (mul_le_mul_of_nonneg_left h' (by positivity : 0 ≤ 2*a)).trans ?_
    linarith only [(le_div_iff₀ (by positivity)).mp h₃]

theorem rounding {a W : ℝ} (ha : 0 < a) (hW : 1/a < W) : 1/(2*W) ≤ a := by
  have hw := (by positivity : 0 < 1/a).trans hW
  rw [div_le_iff₀ (by positivity)]
  linarith only [(div_lt_iff₀ ha).mp hW]

end LPP.ConnectionScale
