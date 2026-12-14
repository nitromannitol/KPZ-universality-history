module

public import LPP.ProfileIdentify.Basic
public import Mathlib.MeasureTheory.Measure.DiracProba
public import Mathlib.MeasureTheory.Measure.FiniteMeasureProd
import Mathlib.Tactic.Linarith

/-! # Bounded profiles tests along moving deterministic stations -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ProfileIdentify

variable {ι : Type} [Fintype ι] [Nonempty ι]
  {P Q : Law} {u : ℝ} {x b : ι → ℝ}

open scoped BoundedContinuousFunction
open TopologicalSpace

/-- Joint continuity and boundedness suffice when both the evaluation
parameters and the profile measures vary. -/
theorem integral_moving {E : Type*} [TopologicalSpace E] [MeasurableSpace E]
    [SecondCountableTopology E] [PseudoMetrizableSpace E] [OpensMeasurableSpace E]
    {e : E} {f : ℕ → E} {L : ℕ → Law}
    (hL : Tendsto L atTop (𝓝 P)) (hf : Tendsto f atTop (𝓝 e))
    (g : E × Curve →ᵇ ℝ) :
    Tendsto (fun n => ∫ M, g (f n,M) ∂(L n : Measure Curve)) atTop
      (𝓝 (∫ M, g (e,M) ∂(P : Measure Curve))) := by
  have ht : Tendsto (fun n => (diracProba (f n)).prod (L n)) atTop
      (𝓝 ((diracProba e).prod P)) :=
    ProbabilityMeasure.continuous_prod.continuousAt.tendsto.comp
      ((continuous_diracProba.continuousAt.tendsto.comp hf).prodMk_nhds hL)
  have he (a : E) (Q : Law) :
      (∫ p, g p ∂((diracProba a).prod Q : Measure (E × Curve))) =
      ∫ M, g (a,M) ∂(Q : Measure Curve) := by
    change (∫ p, g p ∂((Measure.dirac a).prod (Q : Measure Curve))) = _
    rw [Measure.dirac_prod,integral_map measurable_prodMk_left.aemeasurable
      g.continuous.aestronglyMeasurable]
  simpa only [he] using ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp ht g

theorem probe_tendsto {L : ℕ → Law} {y : ℕ → ι → ℝ}
    (hL : Tendsto L atTop (𝓝 P)) (hy : Tendsto y atTop (𝓝 x)) (b : ι → ℝ) (hu : 0 ≤ u) :
    Tendsto (fun n => ∫ M, probe (y n) b u M ∂(L n : Measure Curve)) atTop
      (𝓝 (∫ M, probe x b u M ∂(P : Measure Curve))) := by
  let g : ((ι → ℝ) × Curve) →ᵇ ℝ := BoundedContinuousFunction.mkOfBound
    ⟨fun p => probe p.1 b u p.2,continuous_probe b u⟩ u (by
      intro p q
      rw [Real.dist_eq,abs_le]
      obtain ⟨h₁,h₂⟩ := probe_le p.1 b p.2 hu
      obtain ⟨h₃,h₄⟩ := probe_le q.1 b q.2 hu
      simp only [ContinuousMap.coe_mk]
      constructor <;> linarith)
  exact integral_moving hL hy g

end LPP.ProfileIdentify
