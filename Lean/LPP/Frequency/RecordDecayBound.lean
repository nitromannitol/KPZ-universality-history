module

public import LPP.Frequency.RecordDecayBasic
public import LPP.Record.Proposition
import Mathlib.Tactic.Linarith

/-! # Exponential decay of running widths below a record, p. 83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Frequency
open Slab LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B U : ℝ}

/-- Use the lower bound for width growth above the last record of
exponent α/2, then compare the three costs. -/
theorem record_decay_of_cost (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hU : 0 < U)
    (hcost : ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ}, IsRecord μ p (dyadic_pos j) α B →
      ∀ i : ℕ, i ≤ j → F μ p i ≤ U * F μ p j * (Wbar μ p i / Wbar μ p j)^α) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {j : ℕ},
      IsRecord μ p (dyadic_pos j) α B → ∀ m : ℕ, m ≤ j →
        Wbar μ p m / Wbar μ p j ≤ C * (2:ℝ)^(-c*((j:ℝ)-m)) := by
  obtain ⟨D,hD,hw⟩ := Wbar_le hμ hp₀ hI
  obtain ⟨K,hK,hf⟩ := F_ratio_Wbar hμ hp₀ hI
  obtain ⟨V,hV,hrec⟩ := record_of_mem hμ hp₀ hI
  have ha : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨c,_,β,hc,_,hβ,h⟩ := Record.proposition_6_7 hμ hp₀ hI ha hV
  let η := 1/(1+2*β)
  have hη : 0 < η := one_div_pos.mpr (by linarith only [hβ.1])
  refine ⟨α/2*η,exp (log K + log U + α/2 * (log D - log c)),
    mul_pos ha.1 hη,exp_pos _,?_⟩
  intro p hp j hj m hm
  let l := lastIndex μ p (α/2) m
  have hl : l ≤ m := lastIndex_le ..
  have hp' := hp₀.trans_le hp.1
  have hr := hrec p hp ⟨ha.1.le,ha.2.le⟩ (lastIndex_mem μ p (α/2) m)
  have hu := (h p hp (dyadic_pos l) (dyadic_pos j)
    (pow_le_pow_right₀ (by norm_num) (hl.trans hm)) hr).2
  rw [dyadic_ratio_eq,← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2)] at hu
  have ht : c * (2:ℝ)^(η*((j:ℝ)-m)) ≤ D * (Wbar μ p j / Wbar μ p l) := by
    refine le_trans ?_ (hu.trans (W_ratio_Wbar hμ hp' (hw p hp l)))
    apply mul_le_mul_of_nonneg_left _ hc.le
    apply rpow_le_rpow_of_exponent_le (by norm_num : 1 ≤ (2:ℝ))
    rw [mul_comm η]
    exact mul_le_mul_of_nonneg_right
      (sub_le_sub_left (Nat.cast_le.mpr hl) _) hη.le
  exact record_decay_step (Wbar_pos hμ hp' l) (Wbar_pos hμ hp' m)
    (Wbar_mono μ p hm) (F_pos hμ hp' l) (F_pos hμ hp' m) (F_pos hμ hp' j)
    hα.1 hc (zero_lt_one.trans_le hD) hK hU (hf p hp hm)
    (F_ratio_le_lastIndex hμ hp' (α/2) (le_refl m))
    (hcost p hp hj l (hl.trans hm)) ht

end LPP.Frequency
