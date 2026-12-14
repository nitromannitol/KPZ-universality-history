module

public import LPP.Priced.FarCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform polynomial density bound for bounded heights, p. 93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer Shape LowerTail Directional Contact BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C P : ℝ} {k : ℕ}

/-- The whole real-line law, including the zero measure in the absence
of a communicating pair. No record condition is needed here. -/
theorem small_density (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀)
    (_hI : p₀ ≤ p₁) (hk : Regular μ k) (_hC : 1 ≤ C) (hP : 1 ≤ P) :
    ∃ K Q : ℝ, 1 ≤ K ∧ 1 ≤ Q ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T),
      ∀ R : ℝ, 2 ≤ R → (T:ℝ) ≤ C*R^P → ∀ {s₀ s t : ℤ} {c₀ : ℝ} {D : Prices},
      D.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t →
      (T:ℝ)/R ≤ (t:ℝ)-s → (k:ℤ) ≤ t-s →
      D.law μ s t (Shape.slope μ p) (price μ p) (costScale μ p hT) ≤
        ENNReal.ofReal (K*R^Q) • (volume : Measure ℝ) := by
  obtain ⟨M,hM,hm⟩ := coarse_count hμ hp₀ k
  refine ⟨max 1 (M*C^3),1+P*3,le_max_left ..,by linarith only [hP],?_⟩
  intro p hp T hT R hR ht s₀ s t c₀ D hw _ hk'
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hr := zero_lt_one.trans_le (one_le_two.trans hR)
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hl : M*R*(T:ℝ)^3 ≤ max 1 (M*C^3)*R^(1+P*3) := by
    refine (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hT'.le ht 3)
      (by positivity : 0 ≤ M*R)).trans ?_
    refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity))
    rw [Real.rpow_add hr,Real.rpow_one,Real.rpow_mul hr.le,Real.rpow_ofNat]
    exact le_of_eq (by ring)
  refine Measure.le_iff.mpr fun E hE => ?_
  rw [Prices.law_apply _ _ _ _ _ _ _ hE,smul_apply,smul_eq_mul]
  refine (hit_density_univ hμ hk D (le_refl s) (by omega : s+k ≤ t)
    _ _ hA hE).trans ?_
  exact mul_le_mul_left (ENNReal.ofReal_le_ofReal
    ((hm p hp.1 hT (one_le_two.trans hR) hw le_rfl (by omega)).trans hl)) _

end LPP.Priced
