module

public import LPP.Landscape.Equilibrium
public import LPP.OutputMean.Proposition

/-! # Tightness and all four properties of subsequential limits, Theorem 13.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Landscape
open Shape Contact Profile StationaryOutput
open ReportRatio (D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β : ℝ}
  {k : ℕ → ℕ} {ν : ProbabilityMeasure Field}

/-- Brownian equilibrium for the same limiting law as in T1 and T2. -/
theorem limit_t3 (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1)
    (hk : Tendsto k atTop atTop) (hα : 0 < α) (hβ : 0 < β)
    (ha : curvature μ v * β^2 = 2*α)
    (hb : β * D μ (deriv (simplex μ) v) = 2*α^2)
    (hν : Tendsto (fun n => fieldLaw μ v α β (deriv (simplex μ) v)
      (intercept (simplex μ) (deriv (simplex μ) v)) (k n)) atTop (𝓝 ν))
    (ht : T1 ν) (hT : ParabolicBox.T2 ν) :
    T3 ν := by
  refine t3_of_forward ht ?_
  intro W hW h hh m
  let d := deriv (simplex μ) v
  let r (n : ℕ) : Realization μ (velocity μ (tilt (k n) α β d m)) :=
    Classical.choice (realization_exists hμ (NeighborWidth.velocity_range hμ _))
  have hs := Drift.scalar hμ hW hk hv hα hβ hb hh m r hν hT
  have hm := Drift.mean_transfer hh m (OutputMean.mean_of_limit hμ hv hα hβ ha hk hh m r hs)
  exact ⟨Evolution.localized hT hW hh m,
    congrArg ProbabilityMeasure.toMeasure (Drift.equilibrium hμ hW hk hv hα hβ hb hh m r hν hT),
    hm.1,hm.2⟩

theorem theorem13_1 (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) :
    IsTightMeasureSet (range fun n => (actualFieldLaw μ (D μ) v n : Measure Field)) ∧
    ∀ k : ℕ → ℕ, Tendsto k atTop atTop → ∀ ν : ProbabilityMeasure Field,
      Tendsto (fun n => actualFieldLaw μ (D μ) v (k n)) atTop (𝓝 ν) →
      LimitProperties ν := by
  refine ⟨TightWindow.actual_tight hμ hv,?_⟩
  intro k hk ν hν
  obtain ⟨t1,t2,t4⟩ := limit_properties hμ hv hk hν
  obtain ⟨hα,hβ⟩ := scales_pos hμ hv
  have hc := (shape_regular hμ).curvature_pos hv
  have hd := ProfileRate.D_pos hμ (deriv (simplex μ) v)
  exact ⟨t1,t2,limit_t3 hμ hv hk hα hβ (lam_mul_beta_sq hd hc) (beta_mul_D hd hc) hν t1 t2,t4⟩

end LPP.Landscape
