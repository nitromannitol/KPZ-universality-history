module

public import LPP.Landscape.ActualBusemann
public import LPP.Landscape.ActualDiagonal
public import Mathlib.Analysis.Calculus.ContDiff.Deriv

/-!
# Conditional statement of Theorem 1.1 for the actual shape

The shape section, directional passage limits, variance, scales and
interpolated laws are those of the given weight measure. The reference
and one-point laws use the page 2–3 normalizations in `Reference`.

The reduction still requires shape regularity, the directional limits
and variance estimates, tightness, and representation of all subsequential
limits. These are hypotheses of the theorem below. No existence claim
for those hypotheses is made here.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Landscape
open Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}

def curvature (μ : Measure ℝ) [IsProbabilityMeasure μ] (v : ℝ) : ℝ :=
  -deriv (deriv (simplex μ)) v

/-- The local Hölder exponent and all bounds may depend on the interval. -/
structure ShapeRegularity (μ : Measure ℝ) [IsProbabilityMeasure μ] : Prop where
  twice : ContDiffOn ℝ 2 (simplex μ) (Ioo 0 1)
  local_bounds : ∀ a b : ℝ, 0 < a → a ≤ b → b < 1 →
    ∃ c K γ : ℝ, 0 < c ∧ 0 < K ∧ 0 < γ ∧
      (∀ x ∈ Icc a b, c ≤ curvature μ x) ∧
      (∀ x ∈ Icc a b, ∀ y ∈ Icc a b, |curvature μ x - curvature μ y| ≤ K * |x-y| ^ γ)

theorem ShapeRegularity.differentiableAt (h : ShapeRegularity μ) (hv : v ∈ Ioo (0:ℝ) 1) :
    DifferentiableAt ℝ (simplex μ) v :=
  (h.twice.differentiableOn (by norm_num)).differentiableAt (isOpen_Ioo.mem_nhds hv)

theorem ShapeRegularity.curvature_pos (h : ShapeRegularity μ) (hv : v ∈ Ioo (0:ℝ) 1) :
    0 < curvature μ v := by
  obtain ⟨_, _, _, hc, -, -, hlow, -⟩ := h.local_bounds v v hv.1 le_rfl hv.2
  exact hc.trans_le (hlow v ⟨le_rfl, le_rfl⟩)

/-- The interpolated law of (1.2). The function `D` takes a slope as input. -/
def actualFieldLaw (μ : Measure ℝ) [IsProbabilityMeasure μ] (D : ℝ → ℝ) (v : ℝ) :
    ℕ → ProbabilityMeasure Field :=
  let d := deriv (simplex μ) v
  fieldLaw μ v (alpha (D d) (curvature μ v)) (beta (D d) (curvature μ v))
    d (intercept (simplex μ) d)

/-- Joint conclusion in one direction. The event defining the passage
limits in `rate` is allowed to depend on `v`. -/
structure DirectionalConclusion (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (D : ℝ → ℝ) (v : ℝ) (reference : ProbabilityMeasure Field) : Prop where
  rate : DirectionalRate μ v (D (deriv (simplex μ) v))
  curvature_pos : 0 < curvature μ v
  height_pos : 0 < alpha (D (deriv (simplex μ) v)) (curvature μ v)
  space_pos : 0 < beta (D (deriv (simplex μ) v)) (curvature μ v)
  field : Tendsto (actualFieldLaw μ D v) atTop (𝓝 reference)

/-- Theorem 1.1, p. 3, as a target proposition. -/
structure MainConclusion (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (reference : ProbabilityMeasure Field) (GUE : ProbabilityMeasure ℝ) : Prop where
  regular : ShapeRegularity μ
  limits : ∃ D : ℝ → ℝ, (∀ v ∈ Ioo (0:ℝ) 1, DirectionalConclusion μ D v reference) ∧
    DiagonalLimit μ (D 0) (curvature μ (1/2)) GUE

variable {airy : ProbabilityMeasure Sheet} {GUE : ProbabilityMeasure ℝ}

/-- Conditional assembly of Theorem 1.1. The diagonal statement is derived
from field convergence, with the same variance function and curvature. -/
theorem main_of_tight_represented (hμ : ConditionB μ) (hDOV : DOVInput airy)
    (hDV : DVOnePoint hDOV.reference GUE) (hr : ShapeRegularity μ) (D : ℝ → ℝ)
    (hD : ∀ v ∈ Ioo (0:ℝ) 1, DirectionalRate μ v (D (deriv (simplex μ) v)))
    (ht : ∀ v ∈ Ioo (0:ℝ) 1, IsTightMeasureSet
      (range fun n ↦ (actualFieldLaw μ D v n : Measure Field)))
    (hrep : ∀ v ∈ Ioo (0:ℝ) 1, RepresentedLimits airy (actualFieldLaw μ D v)) :
    MainConclusion μ hDOV.reference GUE := by
  have hdir (v : ℝ) (hv : v ∈ Ioo (0:ℝ) 1) : DirectionalConclusion μ D v hDOV.reference := by
    have h₁ := (hD v hv).pos
    have h₂ := hr.curvature_pos hv
    exact ⟨hD v hv, h₂, alpha_pos h₁ h₂, beta_pos h₁ h₂,
      hDOV.convergence (ht v hv) (hrep v hv)⟩
  refine ⟨hr, D, hdir, ?_⟩
  have hv : (1:ℝ) / 2 ∈ Ioo (0:ℝ) 1 := by constructor <;> norm_num
  have hd := hr.differentiableAt hv
  have h := hdir _ hv
  have he := diagonalLimit_of_convergence hμ hd h.rate.pos h.curvature_pos hDV h.field
  simpa only [diagonal_deriv hμ hd] using he

end LPP.Landscape
