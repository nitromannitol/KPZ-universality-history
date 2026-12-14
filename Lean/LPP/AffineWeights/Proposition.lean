module

public import LPP.AffineWeights.Shape
public import LPP.AffineWeights.Busemann
public import LPP.AffineWeights.Grid
public import LPP.Landscape.Regularity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Positive affine changes of the original weights, p. 3

All shape and equilibrium hypotheses refer to the original law.  The
transformed shape section is identified by `section_limit`; this remains
valid even for shifts producing negative weights. -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology

namespace LPP.AffineWeights
open Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a c v D lam : ℝ}
    {x y : Site}

def rate (μ : Measure ℝ) [IsProbabilityMeasure μ] (c d : ℝ) :=
  c^2 * ReportRatio.D μ (d/c)

theorem rate_at_slope (μ : Measure ℝ) [IsProbabilityMeasure μ] (a : ℝ)
    (hc : 0 < c) (v : ℝ) :
    rate μ c (deriv (sectionValue μ a c) v) = c^2 * ReportRatio.D μ (deriv (simplex μ) v) := by
  rw [rate,section_deriv,mul_div_cancel_left₀ _ hc.ne']

theorem supported (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c) (hv : v ∈ Ioo (0:ℝ) 1) :
    ∀ u ∈ Icc (0:ℝ) 1, sectionValue μ a c u ≤
      sectionValue μ a c v + deriv (sectionValue μ a c) v * (u-v) := by
  rw [section_deriv]
  apply section_support a hc
  intro u hu
  have h := (deriv_contact hμ hv ((shape_regular hμ).differentiableAt hv)).2
  have hu' : simplex μ u - deriv (simplex μ) v * u ≤
      intercept (simplex μ) (deriv (simplex μ) v) :=
    (intercept_max hμ _).2 ⟨u,hu,rfl⟩
  linarith only [h,hu']

theorem horizontal_rate (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c)
    (hv : v ∈ Ioo (0:ℝ) 1) :
    let d := deriv (sectionValue μ a c) v
    d^2 < rate μ c d ∧
    ∃ B : BusemannField, BusemannLimit μ v B ∧
      BusemannLimit (law μ a c) v (transport a c B) ∧
      (∀ m : ℕ, MemLp (fun ω => transport a c B ω 0 (m,-(m:ℤ))) 2 (iid (law μ a c))) ∧
      Tendsto (fun m => horizontalVariance (law μ a c) (transport a c B) m / m)
        atTop (𝓝 (rate μ c d)) := by
  have hd := ProfileRate.directional_rate hμ hv
  dsimp only
  rw [rate_at_slope μ a hc,section_deriv,mul_pow]
  exact ⟨mul_lt_mul_of_pos_left hd.lower (pow_pos hc 2),variance_rate a hc hv hd⟩

theorem scales (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c) (hv : v ∈ Ioo (0:ℝ) 1) :
    let D := ReportRatio.D μ (deriv (simplex μ) v)
    let D' := rate μ c (deriv (sectionValue μ a c) v)
    let l' := -deriv (deriv (sectionValue μ a c)) v
    alpha D' l' = c * alpha D (curvature μ v) ∧ beta D' l' = beta D (curvature μ v) := by
  have hp := (ProfileRate.directional_rate hμ hv).pos
  have hl := (shape_regular hμ).curvature_pos hv
  dsimp only
  rw [rate_at_slope μ a hc,section_curvature]
  exact ⟨alpha_scale hp hl hc,beta_scale hp hl hc⟩

def normalizedLaw (μ : Measure ℝ) [IsProbabilityMeasure μ] (a c v : ℝ) :
    ℕ → ProbabilityMeasure Field :=
  let f := sectionValue μ a c
  let d := deriv f v
  let V := rate μ c d
  let l := -deriv (deriv f) v
  fieldLaw (law μ a c) v (alpha V l) (beta V l) d (intercept f d)

/-- Equality at every finite scale, including unreachable vertices, so
every weak convergence statement for the original fields transfers. -/
theorem normalizedLaw_eq (hμ : ConditionB μ) (a : ℝ) (hc : 0 < c) (hv : v ∈ Ioo (0:ℝ) 1) :
    normalizedLaw μ a c v = actualFieldLaw μ (ReportRatio.D μ) v := by
  funext N
  obtain ⟨hα,hβ⟩ := scales hμ a hc hv
  unfold normalizedLaw actualFieldLaw
  rw [hα,hβ,section_deriv,section_intercept hμ a hc]
  exact fieldLaw_change μ a hc ..

end LPP.AffineWeights
