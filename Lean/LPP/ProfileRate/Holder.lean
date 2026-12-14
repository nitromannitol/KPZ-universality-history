module

public import LPP.ProfileRate.Difference
public import LPP.ProfileRate.Modulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Local Hölder continuity of the variance rate in the slope, p. 135 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ReportRatio
open Profile Stationary Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R ρ C v c A B d : ℝ}

theorem D_close (hμ : ConditionB μ) (hρ : ρ ∈ Ioo (0:ℝ) (1/4)) (hA : 0 < A)
    (hv : ∀ {v} (r : Realization μ v), |deriv (simplex μ) v| ≤ R →
      ∀ k : ℕ, 1 ≤ k → |horizontalVariance μ r.B k / (k:ℝ) - D μ (deriv (simplex μ) v)| ≤
        A * (k:ℝ)^(-ρ))
    (hf : ∀ d : ℝ, |d| ≤ R → ∃ v : ℝ, ∃ r : Realization μ v,
      r.C = C ∧ r.p = label μ d ∧ deriv (simplex μ) v = d)
    {d' : ℝ} (hd : |d| ≤ R) (hd' : |d'| ≤ R) (he : d'-d ∈ Ioc (0:ℝ) 1) :
    |D μ d-D μ d'| ≤ (2*A+8+(4*C)^4)*(d'-d)^(ρ/2) := by
  obtain ⟨v,r,hr,_,hrd⟩ := hf d hd
  obtain ⟨w,s,hs,_,hsd⟩ := hf d' hd'
  obtain ⟨k,hk,hk₁,hk₂,hk₃⟩ := modulus_distance he hρ
  have h₁ := hv r (hrd.symm ▸ hd) k hk
  have h₂ := hv s (hsd.symm ▸ hd') k hk
  have h₃ := variance_difference hμ r s hr.le hs.le
    (by rw [hrd,hsd]; exact sub_pos.mp he.1) hk
  rw [hrd] at h₁
  rw [hsd] at h₂
  rw [hrd,hsd] at h₃
  have hl := mul_le_mul_of_nonneg_left hk₁ hA.le
  have hu := mul_le_mul_of_nonneg_left hk₃ (by positivity : 0 ≤ (4*C)^4)
  rw [← mul_div_assoc,mul_one] at hu
  obtain ⟨h₄,h₅⟩ := abs_le.mp h₁
  obtain ⟨h₆,h₇⟩ := abs_le.mp h₂
  obtain ⟨h₈,h₉⟩ := abs_le.mp h₃
  exact abs_le.mpr ⟨by linarith only [h₅,h₆,h₈,hk₂,hl,hu],
    by linarith only [h₄,h₇,h₉,hk₂,hl,hu]⟩

theorem D_holder (hμ : ConditionB μ) (hR : 0 ≤ R) (h : LocalComparison μ R) :
    ∃ β K : ℝ, β ∈ Ioo (0:ℝ) 1 ∧ 0 < K ∧
      ∀ d : ℝ, |d| ≤ R → ∀ d' : ℝ, |d'| ≤ R → |D μ d-D μ d'| ≤ K * |d-d'|^β := by
  obtain ⟨ρ,A,hρ,hA,hv⟩ := variance_approx hμ hR h
  obtain ⟨C,hC,hf⟩ := realization_family hμ hR
  obtain ⟨c,B,hc,hB,hb⟩ := D_bounds hμ hR h
  let K := 2*A+8+(4*C)^4
  have hK : 0 < K := by unfold K; positivity
  have hβ : 0 < ρ/2 := half_pos hρ.1
  refine ⟨ρ/2,max K B,⟨hβ,by linarith only [hρ.2]⟩,hK.trans_le (le_max_left _ _),?_⟩
  intro d hd d' hd'
  rcases le_total 1 |d-d'| with he | he
  · have hl := Real.one_le_rpow he hβ.le
    refine le_trans (b := B*1) ?_ (mul_le_mul (le_max_right _ _) hl zero_le_one
      (hK.le.trans (le_max_left _ _)))
    obtain ⟨hl₁,hu₁⟩ := hb d hd
    obtain ⟨hl₂,hu₂⟩ := hb d' hd'
    exact abs_le.mpr ⟨by linarith only [hl₁,hu₂,hc,sq_nonneg d],
      by linarith only [hl₂,hu₁,hc,sq_nonneg d']⟩
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity))
  rcases lt_trichotomy d d' with hlt | rfl | hlt
  · rw [abs_sub_comm,abs_of_pos (sub_pos.mpr hlt)] at he
    rw [abs_sub_comm d,abs_of_pos (sub_pos.mpr hlt)]
    exact D_close hμ hρ hA hv hf hd hd' ⟨sub_pos.mpr hlt,he⟩
  · simp only [sub_self,abs_zero]
    positivity
  rw [abs_of_pos (sub_pos.mpr hlt)] at he
  rw [abs_sub_comm (D μ d), abs_of_pos (sub_pos.mpr hlt)]
  exact D_close hμ hρ hA hv hf hd' hd ⟨sub_pos.mpr hlt,he⟩


end LPP.ReportRatio
