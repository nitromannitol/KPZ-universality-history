module

public import LPP.Record.Fourth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # From stretched-exponential count tails to uniform first moments -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Rectangles
open Record

variable {D c θ : ℝ}

theorem tail_of_stretched (hD : 0 < D) (hc : 0 < c) (hθ : 0 < θ)
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    {N : Ω → ℕ}
    (ht : ∀ k : ℕ, 1 ≤ k → μ.real {ω | k ≤ N ω} ≤ D*Real.exp (-c*(k:ℝ)^θ))
    (z : ℝ) (hz : 1 ≤ z) :
    μ.real {ω | z < (N ω:ℝ)} ≤ D*Real.exp (-c*z^θ) := by
  have hz' := zero_lt_one.trans_le hz
  refine (measureReal_mono (s₂ := {ω | ⌈z⌉₊ ≤ N ω})
    (fun ω h => Nat.ceil_le.mpr (le_of_lt h)) (measure_ne_top _ _)).trans ?_
  refine (ht ⌈z⌉₊ (Nat.ceil_pos.mpr hz')).trans (mul_le_mul_of_nonneg_left
    (Real.exp_le_exp.mpr ?_) hD.le)
  exact mul_le_mul_of_nonpos_left
    (Real.rpow_le_rpow hz'.le (Nat.le_ceil _) hθ.le) (neg_nonpos.mpr hc.le)

theorem mean_of_stretched (hD : 0 < D) (hc : 0 < c) (hθ : 0 < θ) :
    ∃ K : ℝ, 0 < K ∧ ∀ {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
      [IsProbabilityMeasure μ] {N : Ω → ℕ}, Measurable N →
      (∀ k : ℕ, 1 ≤ k → μ.real {ω | k ≤ N ω} ≤ D*Real.exp (-c*(k:ℝ)^θ)) →
      Integrable (fun ω => (N ω:ℝ)) μ ∧ (∫ ω, (N ω:ℝ) ∂μ) ≤ K := by
  obtain ⟨M,hM,h⟩ := fourth_of_stretched hc D hθ
  refine ⟨M,hM,?_⟩
  intro Ω inst μ hμ N hm ht
  have hm' : Measurable fun ω => (N ω:ℝ) := (measurable_of_countable (Nat.cast : ℕ → ℝ)).comp hm
  obtain ⟨h₄,h₄'⟩ := h μ _ hm' (by
    intro z hz
    simp only [Nat.abs_cast]
    exact tail_of_stretched hD hc hθ μ ht z hz)
  have hle (ω : Ω) : (N ω:ℝ) ≤ (N ω:ℝ)^4 := by
    exact_mod_cast (show N ω ≤ (N ω)^4 by exact Nat.le_self_pow (by decide) _)
  have hi : Integrable (fun ω => (N ω:ℝ)) μ := by
    refine h₄.mono' hm'.aestronglyMeasurable (.of_forall fun ω => ?_)
    rw [Real.norm_eq_abs,abs_of_nonneg (Nat.cast_nonneg _)]
    exact hle ω
  exact ⟨hi,(integral_mono hi h₄ hle).trans h₄'⟩

end LPP.Rectangles
