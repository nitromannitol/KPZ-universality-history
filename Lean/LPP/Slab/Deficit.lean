module

public import LPP.Slab.DeficitBasic
public import LPP.Slab.RecordLarge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Uniform control of approximate contacts on a compact label interval, p. 76 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Directional Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ D ε : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)

include hμ hp₀ hI

/-- The ratio of the cost to the width tends uniformly to zero. -/
theorem cost_width_small (hε : 0 < ε) :
    ∃ H₀ : ℤ, 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H →
      costScale μ p hH < ε * width μ p hH := by
  obtain ⟨C,hC,h⟩ := cost_upper hμ hp₀ hI
  obtain ⟨H₀,hH₀,hh⟩ := costScale_large hμ hp₀ hI (C^2/ε)
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH h₀
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hH
  have h₁ := (div_lt_iff₀' hε).mp (hh p hp hH h₀)
  have h₂ := pow_le_pow_left₀ hA.le (h p hp hH) 2
  rw [mul_pow,Real.sq_sqrt (Nat.cast_nonneg _)] at h₂
  apply lt_of_mul_lt_mul_left _ (sq_pos_of_pos hC).le
  linarith only [mul_lt_mul_of_pos_right h₁ hA,mul_le_mul_of_nonneg_left h₂ hε.le]

/-- The ratio of the cost to the height tends uniformly to zero. -/
theorem cost_height_small (hε : 0 < ε) :
    ∃ H₀ : ℤ, 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H →
      costScale μ p hH < ε * H := by
  obtain ⟨C,hC,h⟩ := scales_linear hμ hp₀
  obtain ⟨H₀,hH₀,hh⟩ := cost_width_small hμ hp₀ hI (div_pos hε hC)
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH h₀
  refine (hh p hp hH h₀).trans_le ?_
  refine (mul_le_mul_of_nonneg_left (h p hp.1 hH).2 (div_pos hε hC).le).trans_eq ?_
  rw [← mul_assoc,div_mul_cancel₀ _ hC.ne']

/-- The compact interval is fixed before D and ε. Both the cutoff and
the derivative bound are uniform in the label and the approximate contact.
No record assumption is needed for this preliminary bound. -/
theorem deficit_regular :
    ∃ a b : ℝ, 0 < a ∧ a ≤ b ∧
    ∀ D : ℝ, 1 ≤ D → ∀ ε : ℝ, 0 < ε → ∃ H₀ : ℤ, 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H →
      ∀ x : ℝ, 0 ≤ x → H * deficit μ p x ≤ D * costScale μ p hH →
        x ∈ Icc a b ∧ |deriv (crossSection μ) x - p| < ε := by
  obtain ⟨a,b,δ,ha,hab,hδ,hloc⟩ := deficit_interior hμ hp₀ hI
  obtain ⟨K,hK,hk⟩ := (cross_regular hμ).2 (a/2) (b+1) (half_pos ha)
    (by linarith only [ha,hab])
  refine ⟨a,b,ha,hab,?_⟩
  intro D hD ε hε
  have hD' := zero_lt_one.trans_le hD
  let t := min (a/2) (min 1 ((ε/3/K)^2))
  have ht : 0 < t := by unfold t; positivity
  have ht₁ : t ≤ 1 := (min_le_right ..).trans (min_le_left ..)
  have hte : t ≤ (ε/3/K)^2 := (min_le_right ..).trans (min_le_right ..)
  have hk' : K * Real.sqrt t ≤ ε/3 :=
    (le_div_iff₀' hK).mp (Real.sqrt_le_iff.mpr ⟨by positivity,hte⟩)
  let u := min δ (ε/3*t)
  have hu : 0 < u := by unfold u; positivity
  obtain ⟨H₀,hH₀,hh⟩ := cost_height_small hμ hp₀ hI (div_pos hu hD')
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH h₀ x hx hd
  have hl : deficit μ p x ≤ u := by
    apply le_of_mul_le_mul_left _ (show 0 < (H:ℝ) from Int.cast_pos.mpr hH)
    refine hd.trans ((mul_le_mul_of_nonneg_left (hh p hp hH h₀).le hD'.le).trans_eq ?_)
    rw [← mul_assoc,mul_div_cancel₀ _ hD'.ne',mul_comm]
  have hi := hloc p hp x hx (hl.trans (min_le_left ..))
  refine ⟨hi,?_⟩
  have he := deficit_secants hμ (hp₀.trans_le hp.1) ha hi hk ht (min_le_left ..) ht₁
    (hl.trans (min_le_right ..))
  linarith only [he,hk',hε]

theorem deficit_deriv_small (hD : 1 ≤ D) (hε : 0 < ε) :
    ∃ H₀ : ℤ, 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H →
      ∀ x : ℝ, 0 ≤ x → H * deficit μ p x ≤ D * costScale μ p hH →
        0 < x ∧ |deriv (crossSection μ) x - p| < ε := by
  obtain ⟨a,b,ha,_,h⟩ := deficit_regular hμ hp₀ hI
  obtain ⟨H₀,hH₀,hh⟩ := h D hD ε hε
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH h₀ x hx hd
  obtain ⟨hi,he⟩ := hh p hp hH h₀ x hx hd
  exact ⟨ha.trans_le hi.1,he⟩

end LPP.Slab
