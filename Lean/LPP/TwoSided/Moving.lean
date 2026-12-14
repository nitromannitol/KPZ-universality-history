module

public import LPP.TwoSided.Basic
public import Mathlib.MeasureTheory.Measure.DiracProba
public import Mathlib.MeasureTheory.Measure.FiniteMeasureProd
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Continuous tests with a moving real argument -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

section
variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [MeasurableSpace X] [MeasurableSpace Y] [BorelSpace X] [BorelSpace Y]
  {Z : Type*} [TopologicalSpace Z] [MeasurableSpace Z] [BorelSpace Z]
  [SecondCountableTopology Z] [TopologicalSpace.PseudoMetrizableSpace Z]
  [SecondCountableTopology X] [TopologicalSpace.PseudoMetrizableSpace X]

theorem moving_test {P : ℕ → ProbabilityMeasure X} {Q : ProbabilityMeasure X}
    (hP : Tendsto P atTop (𝓝 Q)) {a : ℕ → Z} {b : Z} (ha : Tendsto a atTop (𝓝 b))
    {F : X × Z → Y} (hF : Continuous F) :
    Tendsto (fun k => (P k).map (fun x => F (x,a k))) atTop
      (𝓝 (Q.map (fun x => F (x,b)))) := by
  have hh := (ProbabilityMeasure.continuous_prod.tendsto _).comp
    (hP.prodMk_nhds ((continuous_diracProba.tendsto _).comp ha))
  have hm := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hh hF
  have he (μ : ProbabilityMeasure X) (r : Z) :
      (μ.prod (diracProba r)).map F = μ.map (fun x => F (x,r)) := by
    apply ProbabilityMeasure.toMeasure_injective
    change ((μ : Measure X).prod (Measure.dirac r)).map F =
      (μ : Measure X).map (fun x => F (x,r))
    rw [Measure.prod_dirac,Measure.map_map hF.measurable measurable_prodMk_right]
    rfl
  simp only [Function.comp_def,he] at hm
  exact hm

end
end LPP.TwoSided
