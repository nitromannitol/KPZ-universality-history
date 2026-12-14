module

public import LPP.Curvature.Identification
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Positive Hölder curvature of the dual shape -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Curvature

variable {f : ℝ → ℝ} {x a b d e C R τ h : ℝ}

open Shape Contact Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v w : ℝ}
variable (hμ : ConditionB μ) (hr : LocalRatio (intercept (simplex μ)))
include hμ hr

theorem intercept_regular (hR : 0 ≤ R) :
    ∃ c C γ : ℝ, 0 < c ∧ 0 < C ∧ γ ∈ Ioo (0:ℝ) 1 ∧
      (∀ d, |d| ≤ R → DifferentiableAt ℝ (deriv (intercept (simplex μ))) d ∧
        deriv (deriv (intercept (simplex μ))) d ∈ Icc c C) ∧
      ∀ d, |d| ≤ R → ∀ e, |e| ≤ R →
        |deriv (deriv (intercept (simplex μ))) d - deriv (deriv (intercept (simplex μ))) e| ≤
          C*|d-e|^γ :=
  hr.regular (lipschitzWith_intercept hμ) (fun d => (hasDerivAt_intercept hμ d).differentiableAt)
    (strictMono_deriv_intercept hμ) hR

theorem intercept_second_pos (d : ℝ) : 0 < deriv (deriv (intercept (simplex μ))) d := by
  obtain ⟨_,_,_,hc,_,_,he,_⟩ := intercept_regular hμ hr (abs_nonneg d)
  exact hc.trans_le (he d le_rfl).2.1

theorem velocity_deriv (d : ℝ) :
    HasDerivAt (velocity μ) (-deriv (deriv (intercept (simplex μ))) d) d := by
  obtain ⟨_,_,_,_,_,_,he,_⟩ := intercept_regular hμ hr (abs_nonneg d)
  rw [show velocity μ = -(deriv (intercept (simplex μ))) from
    funext (fun z => (plane_identities hμ z).2.2.2)]
  exact (he d le_rfl).1.hasDerivAt.neg

omit hr in
theorem velocity_deriv_simplex (hv : v ∈ Ioo (0:ℝ) 1) :
    velocity μ (deriv (simplex μ) v) = v := by
  have h := deriv_contact hμ hv ((Directional.simplex_regular hμ).1 v hv)
  rw [simplexContacts_eq hμ] at h
  exact (mem_singleton_iff.mp h).symm

omit hr in
theorem deriv_simplex_velocity (d : ℝ) : deriv (simplex μ) (velocity μ d) = d := by
  have hv : velocity μ d ∈ Ioo (0:ℝ) 1 :=
    Directional.fraction_mem (ρ_pos hμ (mean_lt_label hμ d))
  exact (strictAnti_velocity hμ).injective (velocity_deriv_simplex hμ hv)

omit hr in
theorem continuousAt_deriv_simplex (hv : v ∈ Ioo (0:ℝ) 1) :
    ContinuousAt (deriv (simplex μ)) v := by
  let z := deriv (simplex μ)
  let g := velocity μ
  have hg : StrictAnti g := strictAnti_velocity hμ
  have he : g (z v) = v := velocity_deriv_simplex hμ hv
  rw [ContinuousAt,Metric.tendsto_nhds]
  intro ε hε
  have hm : g (z v+ε) < v := (hg (lt_add_of_pos_right _ hε)).trans_eq he
  have hp : v < g (z v-ε) := he.symm.trans_lt (hg (sub_lt_self _ hε))
  filter_upwards [Ioo_mem_nhds hv.1 hv.2,Ioo_mem_nhds hm hp] with w hw hw'
  rw [Real.dist_eq,abs_lt]
  have hh : g (z w) = w := velocity_deriv_simplex hμ hw
  have h₁ : z w < z v+ε := hg.lt_iff_gt.mp (hw'.1.trans_eq hh.symm)
  have h₂ : z v-ε < z w := hg.lt_iff_gt.mp (hh.trans_lt hw'.2)
  change -ε < z w-z v ∧ z w-z v < ε
  constructor <;> linarith

end LPP.Curvature
