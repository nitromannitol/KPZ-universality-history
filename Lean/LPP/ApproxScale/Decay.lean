module

public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Summing a polynomial number of prescribed-list estimates, p. 100 -/

@[expose] public section
noncomputable section
open Filter Real
open scoped Topology

namespace LPP.ApproxScale

variable {η t B C c δ : ℝ}

/-- Fix the short-height parameter L before taking the large-height
limit. Every admissible number of pieces then gives an error at most δ. -/
theorem polynomial_exp_small (hη : 0 < η) (ht : 0 < t) (hB : 0 < B) (_hC : 0 < C)
    (hc : 0 < c) (D : ℝ) (k : ℕ) (hδ : 0 < δ) :
    ∃ L : ℝ, 2 ≤ L ∧ ∀ M : ℕ, L-1 ≤ (M:ℝ) →
      ∀ {A F : ℝ}, 0 < F → A ≤ C*(M:ℝ)^(1-η)*F →
        D*(M:ℝ)^k * exp (t*(B*A/F)-c*(M:ℝ)) ≤ δ := by
  obtain ⟨m₁,hm₁⟩ := tendsto_atTop_atTop.mp (tendsto_rpow_atTop hη) (t*B*C / (c/2))
  have hlim := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (k:ℝ) (c/2) (half_pos hc)).const_mul |D|
  rw [mul_zero] at hlim
  obtain ⟨m₂,hm₂⟩ := eventually_atTop.1 (hlim.eventually (gt_mem_nhds hδ))
  let L := max 2 (max m₁ m₂ + 1)
  have hL : 2 ≤ L := le_max_left ..
  have hL' : max m₁ m₂ + 1 ≤ L := le_max_right ..
  refine ⟨L,hL,?_⟩
  intro M hM A F hF hAF
  have hx : 0 < (M:ℝ) := by linarith only [hL,hM]
  have h₀ : max m₁ m₂ ≤ (M:ℝ) := by linarith only [hL',hM]
  have h₁ := hm₁ M ((le_max_left ..).trans h₀)
  have h₂ : |D| * ((M:ℝ)^(k:ℝ)*exp (-(c/2)*(M:ℝ))) < δ :=
    hm₂ M ((le_max_right ..).trans h₀)
  have ha : t*(B*A/F) ≤ t*B*C*(M:ℝ)^(1-η) := by
    rw [← mul_div_assoc,div_le_iff₀ hF]
    calc
      _ ≤ t*(B*(C*(M:ℝ)^(1-η)*F)) := mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left hAF hB.le) ht.le
      _ = _ := by ring
  have hb : t*B*C*(M:ℝ)^(1-η) ≤ c/2*(M:ℝ) := by
    refine le_trans (mul_le_mul_of_nonneg_right ((div_le_iff₀' (half_pos hc)).mp h₁)
      (by positivity)) ?_
    rw [mul_assoc,← rpow_add hx,show η + (1-η)=1 by ring,rpow_one]
  rw [rpow_natCast,← mul_assoc] at h₂
  exact le_trans (mul_le_mul (mul_le_mul_of_nonneg_right (le_abs_self _) (by positivity))
    (exp_le_exp.mpr (by linarith only [ha,hb])) (exp_pos _).le (by positivity)) h₂.le

end LPP.ApproxScale
