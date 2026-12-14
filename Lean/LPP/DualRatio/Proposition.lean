module

public import LPP.DualRatio.Eventual
public import LPP.Curvature.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Proposition 12.1 without an assumed comparison of second differences -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.DualRatio
open Stationary Profile RecoveryBox GaussianMax BlockMaximum

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {a k : ℕ} {B A d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge)
open Shape (simplex)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v e p r R C n γ K : ℝ}
    {j T : ℤ}

open FixedSlope Truncated GaussianCurvature
open GaussianProjection (s)
open ReportRatio (D)
open Shape (label)
open Landscape (intercept)
variable {ε τ η q c u x y : ℝ}

open Curvature (LocalRatio)

theorem local_ratio (hμ : ConditionB μ) : LocalRatio (intercept (simplex μ)) := by
  intro R hR
  obtain ⟨ε,K,hε,hK,h⟩ := eventual hμ hR
  obtain ⟨r₀,hr₀,h₀⟩ := mem_nhdsGT_iff_exists_Ioc_subset.mp h
  change 0 < r₀ at hr₀
  let b := 1+ε/4
  have hb : 0 < b := by unfold b; positivity
  refine ⟨K,b⁻¹*(ε/16),r₀^b,hK,by positivity,by positivity,?_⟩
  intro d hd x hx
  have hx' : 0 < x := hx.1
  have hr : x^(b⁻¹) ∈ Ioc 0 r₀ :=
    ⟨by positivity,(Real.rpow_le_rpow hx'.le hx.2 (by positivity)).trans_eq
      (Real.rpow_rpow_inv hr₀.le hb.ne')⟩
  have hh := h₀ hr d hd
  dsimp only at hh
  rw [show 1+ε/4 = b from rfl,Real.rpow_inv_rpow hx'.le hb.ne',
    ← Real.rpow_mul hx'.le] at hh
  exact hh

theorem scales (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ d : ℝ, |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T),
      c*(T:ℝ)^(2/3:ℝ) ≤ NeighborWidth.W μ d hT ∧ NeighborWidth.W μ d hT ≤ C*(T:ℝ)^(2/3:ℝ) ∧
      c*(T:ℝ)^(1/3:ℝ) ≤ NeighborWidth.A μ d hT ∧
      NeighborWidth.A μ d hT ≤ C*(T:ℝ)^(1/3:ℝ) :=
  Curvature.scales hμ (local_ratio hμ) hR

/-- Both C² functions and their quantitative local curvature bounds.
The simultaneous power laws for width and cost are recorded in `scales`. -/
theorem proposition12_1 (hμ : ConditionB μ) :
    let b := intercept (simplex μ)
    let f := simplex μ
    ContDiff ℝ 2 b ∧ ContDiffOn ℝ 2 f (Ioo (0:ℝ) 1) ∧
    (∀ R : ℝ, 0 ≤ R → ∃ c C γ : ℝ, 0 < c ∧ 0 < C ∧ γ ∈ Ioo (0:ℝ) 1 ∧
      (∀ d : ℝ, |d| ≤ R → deriv (deriv b) d ∈ Icc c C) ∧
      ∀ d : ℝ, |d| ≤ R → ∀ e : ℝ, |e| ≤ R →
        |deriv (deriv b) d-deriv (deriv b) e| ≤ C*|d-e|^γ) ∧
    (∀ a b : ℝ, 0 < a → a ≤ b → b < 1 →
      ∃ c C γ : ℝ, 0 < c ∧ 0 < C ∧ γ ∈ Ioo (0:ℝ) 1 ∧
      (∀ v ∈ Icc a b, -deriv (deriv f) v ∈ Icc c C) ∧
      ∀ v ∈ Icc a b, ∀ w ∈ Icc a b,
        |deriv (deriv f) v-deriv (deriv f) w| ≤ C*|v-w|^γ) := by
  intro b f
  have h := local_ratio hμ
  refine ⟨Curvature.contDiff_intercept hμ h,Curvature.contDiffOn_simplex hμ h,?_,?_⟩
  · intro R hR
    obtain ⟨c,C,γ,hc,hC,hγ,hd,hh⟩ := Curvature.intercept_regular hμ h hR
    exact ⟨c,C,γ,hc,hC,hγ,fun d hd' => (hd d hd').2,hh⟩
  intro a b' ha hab hb
  obtain ⟨c,C,γ,hc,hC,hγ,hd,hh⟩ := Curvature.simplex_regular hμ h ha hab hb
  exact ⟨c,C,γ,hc,hC,hγ,fun v hv => (hd v hv).2,hh⟩

end LPP.DualRatio
