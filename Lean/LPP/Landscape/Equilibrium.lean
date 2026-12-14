module

public import LPP.Evolution.Transpose
public import LPP.TwoSided.Existence
public import LPP.Drift.Scalar

/-! # Brownian equilibrium, T3 of Theorem 13.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Landscape
open Shape Contact Evolution
open ReportRatio (D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β h : ℝ}
    {k : ℕ → ℕ} {ν : ProbabilityMeasure Field} {W : ProbabilityMeasure Curve}

/-- For each duration and slope the input is independent of the field.
The spatial assertions use a single full-measure event at that duration and slope. -/
structure Equilibrium (ν : ProbabilityMeasure Field) (W : ProbabilityMeasure Curve)
    {h : ℝ} (hh : 0 < h) (m : ℝ) : Prop where
  localized : ∀ᵐ z ∂((W : Measure Curve).prod (ν : Measure Field)),
    Localized hh (input m z.1) z.2
  stationary : ((W : Measure Curve).prod (ν : Measure Field)).map (increments hh m) =
    (W.map (input m) : Measure Curve)
  integrable : Integrable (Drift.atZero hh m) ((W : Measure Curve).prod (ν : Measure Field))
  mean : (∫ z, Drift.atZero hh m z ∂((W : Measure Curve).prod (ν : Measure Field))) = h*m^2/4

structure T3 (ν : ProbabilityMeasure Field) : Prop where
  forward : ∀ {W : ProbabilityMeasure Curve}, TwoSided.IsBrownian W →
    ∀ {h : ℝ} (hh : 0 < h) (m : ℝ), Equilibrium ν W hh m
  reverse : ∀ {W : ProbabilityMeasure Curve}, TwoSided.IsBrownian W →
    ∀ {h : ℝ} (hh : 0 < h),
      (∀ᵐ z ∂((W : Measure Curve).prod (ν : Measure Field)),
        Localized hh (input 0 z.1) (transpose h z.2)) ∧
      ((W : Measure Curve).prod (ν : Measure Field)).map (incrementsRev hh) =
        (W.map (input 0) : Measure Curve)

theorem t3_of_forward (ht : T1 ν)
    (hf : ∀ {W : ProbabilityMeasure Curve}, TwoSided.IsBrownian W →
      ∀ {h : ℝ} (hh : 0 < h) (m : ℝ), Equilibrium ν W hh m) : T3 ν := by
  refine ⟨hf,?_⟩
  intro W hW h hh
  have hp := hf hW hh 0
  exact transpose_preserves ht hW hh hp.localized hp.stationary

/-- These properties use one common law of the field at all durations. -/
structure LimitProperties (ν : ProbabilityMeasure Field) : Prop where
  t1 : T1 ν
  t2 : ParabolicBox.T2 ν
  t3 : T3 ν
  t4 : StripLaw.T4 ν

end LPP.Landscape
