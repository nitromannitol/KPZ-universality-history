module

public import LPP.Landscape.Actual
public import LPP.DualRatio.Proposition

/-! # Substituting the actual shape and variance rate into Theorem 1.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Landscape
open Shape
open ReportRatio (D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}

theorem shape_regular (hμ : ConditionB μ) : ShapeRegularity μ := by
  obtain ⟨_,ht,_,hf⟩ := DualRatio.proposition12_1 hμ
  refine ⟨ht,?_⟩
  intro a b ha hab hb
  obtain ⟨c,C,γ,hc,hC,hγ,h,hu⟩ := hf a b ha hab hb
  refine ⟨c,C,γ,hc,hC,hγ.1,fun x hx => (h x hx).1,?_⟩
  intro x hx y hy
  rw [curvature,curvature,neg_sub_neg,abs_sub_comm]
  exact hu x hx y hy

theorem inverse_curvature (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) :
    deriv (deriv (intercept (simplex μ))) (deriv (simplex μ) v) = (curvature μ v)⁻¹ := by
  rw [curvature,(Curvature.simplex_second hμ (DualRatio.local_ratio hμ) hv).deriv,
    neg_neg,inv_inv]

theorem scales_pos (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) :
    let d := deriv (simplex μ) v
    0 < alpha (D μ d) (curvature μ v) ∧ 0 < beta (D μ d) (curvature μ v) := by
  have h := (shape_regular hμ).curvature_pos hv
  exact ⟨alpha_pos (ProfileRate.D_pos hμ _) h,beta_pos (ProfileRate.D_pos hμ _) h⟩

theorem main_of_field_inputs {airy : ProbabilityMeasure Sheet} {GUE : ProbabilityMeasure ℝ}
    (hμ : ConditionB μ) (hDOV : DOVInput airy) (hDV : DVOnePoint hDOV.reference GUE)
    (ht : ∀ v ∈ Ioo (0:ℝ) 1, IsTightMeasureSet
      (range fun n => (actualFieldLaw μ (D μ) v n : Measure Field)))
    (hrep : ∀ v ∈ Ioo (0:ℝ) 1, RepresentedLimits airy (actualFieldLaw μ (D μ) v)) :
    MainConclusion μ hDOV.reference GUE :=
  main_of_tight_represented hμ hDOV hDV (shape_regular hμ) (D μ)
    (fun _ hv => ProfileRate.directional_rate hμ hv) ht hrep

end LPP.Landscape
