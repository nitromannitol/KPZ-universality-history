module

public import LPP.Profile.EndpointTest

/-! # The two endpoint contributions at one age and station, p. 55 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

def endpointRow (s : ℕ) (x : ℤ) (a : ℝ) (σ : State) (z : ℝ × ℝ) : Row :=
  markedOutput s x a (z.1+a) z.2 σ

def endpointTerm (ν : ProbabilityMeasure State) (μ : Measure ℝ)
    (j : ℤ) (s : ℕ) (x : ℤ) (a : ℝ) (T : Row → ℝ) : ℝ :=
  ∫ σ, ∫ p, endGap (T ∘ endpointRow s x a σ) (fun z => endpointRow s x a σ z j) p
    ∂μ.prod μ ∂(ν : Measure State)

end LPP.Profile
