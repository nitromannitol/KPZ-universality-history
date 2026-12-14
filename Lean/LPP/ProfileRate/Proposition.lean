module

public import LPP.ProfileRate.Holder
public import LPP.ProfileRate.Scale
public import LPP.InitialRatio.Proposition
public import Mathlib.Topology.MetricSpace.Holder
import Mathlib.Tactic.Linarith

/-! # The unconditional estimates of §11.2 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Topology NNReal ENNReal

namespace LPP.ProfileRate
open Profile Shape Landscape LowerTail
open ReportRatio (D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v R p₀ p₁ : ℝ}

theorem directional_rate (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) :
    DirectionalRate μ v (D μ (deriv (simplex μ) v)) :=
  ReportRatio.directional_rate hμ (abs_nonneg _) (InitialRatio.local_rate hμ _ (abs_nonneg _)) hv le_rfl

theorem variance_approx (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ ρ C : ℝ, ρ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < C ∧
    ∀ {v} (r : Realization μ v), |deriv (simplex μ) v| ≤ R →
      ∀ k : ℕ, 1 ≤ k → |horizontalVariance μ r.B k / (k:ℝ) - D μ (deriv (simplex μ) v)| ≤
        C * (k:ℝ)^(-ρ) :=
  ReportRatio.variance_approx hμ hR (InitialRatio.local_rate hμ _ hR)

theorem V_rate (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ ρ C : ℝ, ρ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < C ∧
    ∀ {v} (r : Realization μ v), |deriv (simplex μ) v| ≤ R → ∀ k : ℤ, 0 < k →
      |V r.ν (deriv (simplex μ) v) k / (k:ℝ) - D μ (deriv (simplex μ) v)| ≤
        C * (k:ℝ)^(-ρ) := by
  obtain ⟨ρ,C,hρ,hC,ha⟩ := variance_approx hμ hR
  refine ⟨ρ,C,hρ,hC,?_⟩
  intro v r hd k hk
  have he := ha r hd k.toNat (by omega)
  rw [r.variance_eq,Int.toNat_of_nonneg hk.le,
    show (k.toNat:ℝ) = k by exact_mod_cast Int.toNat_of_nonneg hk.le] at he
  exact he

theorem variance_lower (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ c : ℝ, 0 < c ∧ ∀ {v} (r : Realization μ v), |deriv (simplex μ) v| ≤ R →
      ∀ k : ℤ, 0 < k → c*k ≤ V r.ν (deriv (simplex μ) v) k :=
  ReportRatio.variance_lower hμ hR (InitialRatio.local_rate hμ _ hR)

theorem D_bounds (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ d : ℝ, |d| ≤ R → d^2+c ≤ D μ d ∧ D μ d ≤ C :=
  ReportRatio.D_bounds hμ hR (InitialRatio.local_rate hμ _ hR)

theorem sq_lt_D (hμ : ConditionB μ) (d : ℝ) : d^2 < D μ d := by
  obtain ⟨_,_,hc,_,h⟩ := D_bounds hμ (abs_nonneg d)
  exact (lt_add_of_pos_right _ hc).trans_le (h d le_rfl).1

theorem D_pos (hμ : ConditionB μ) (d : ℝ) : 0 < D μ d :=
  (sq_nonneg d).trans_lt (sq_lt_D hμ d)

theorem scale_bounds (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      c * Real.sqrt (width μ p hm) ≤ costScale μ p hm ∧
      costScale μ p hm ≤ C * Real.sqrt (width μ p hm) :=
  ReportRatio.scale_bounds hμ hp₀ hI (InitialRatio.local_rate hμ)

theorem D_holder (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ β K : ℝ, β ∈ Ioo (0:ℝ) 1 ∧ 0 < K ∧
      ∀ d : ℝ, |d| ≤ R → ∀ d' : ℝ, |d'| ≤ R → |D μ d-D μ d'| ≤ K * |d-d'|^β :=
  ReportRatio.D_holder hμ hR (InitialRatio.local_rate hμ _ hR)

theorem holderOnWith_D (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ β K : ℝ≥0, 0 < β ∧ HolderOnWith K β (D μ) (Icc (-R) R) := by
  obtain ⟨β,K,hβ,hK,h⟩ := D_holder hμ hR
  refine ⟨⟨β,hβ.1.le⟩,Real.toNNReal K,hβ.1,?_⟩
  intro d hd d' hd'
  have hh := ENNReal.ofReal_le_ofReal (h d (abs_le.mpr hd) d' (abs_le.mpr hd'))
  rw [ENNReal.ofReal_mul hK.le,← ENNReal.ofReal_rpow_of_nonneg (abs_nonneg _) hβ.1.le] at hh
  rw [edist_dist,edist_dist,Real.dist_eq,Real.dist_eq]
  exact hh

theorem continuous_D (hμ : ConditionB μ) : Continuous (D μ) := by
  rw [continuous_iff_continuousAt]
  intro d
  obtain ⟨_,_,hβ,h⟩ := holderOnWith_D hμ (show 0 ≤ |d|+1 by positivity)
  have hl : -(|d|+1) < d := by linarith only [neg_le_abs d]
  have hu : d < |d|+1 := (le_abs_self d).trans_lt (lt_add_one _)
  exact (h.continuousOn hβ d ⟨hl.le,hu.le⟩).continuousAt (Icc_mem_nhds hl hu)

end LPP.ProfileRate
