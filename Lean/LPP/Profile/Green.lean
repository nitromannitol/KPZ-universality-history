module

public import LPP.Profile.GreenBoost
public import LPP.Profile.TranslationIntegrable

/-!
# Positive lift in Proposition 4.2, p. 54

The bound on the difference of expected line integrals includes the
triangle of boosted probabilities in (4.9). It holds at each age and for
all nonnegative lifts. The zero-lift identity for a continuous test is
`Mtilde_zero` in GreenPair.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal

namespace LPP.Profile
open Stationary

theorem lipschitz_Tk_finite (k : ℤ) (d : ℝ) :
    LipschitzWith 2 (fun f : Bool → ℝ => f false - f true + d*k) := by
  simpa [one_add_one_eq_two] using!
    (((LipschitzWith.eval (α := fun _ : Bool => ℝ) false).sub (LipschitzWith.eval true)).add
      (LipschitzWith.const (d * (k:ℝ))))

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {p C : ℝ} {k : ℤ} {a : ℝ}

variable (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)
include hμ hν hmax

theorem integrable_translateIntegral_Tk (j k : ℤ) (s : ℕ) (a d : ℝ) :
    Integrable (translateIntegral j s a (Tk d k)) (ν : Measure State) :=
  integrable_translateIntegral hμ hν hmax j s a (fun b : Bool => if b then k else 0)
    (lipschitz_Tk_finite k d)

theorem integrable_replacedIntegral_Tk (s : ℕ) (hk : 0 ≤ k) (ha : 0 ≤ a) (d : ℝ) :
    Integrable (replacedIntegral k s a (Tk d k)) (ν : Measure State) :=
  integrable_replacedIntegral_of_translateIntegral s hk ha d
    (integrable_translateIntegral_Tk hμ hν hmax k k (s+1) a d)

theorem integrable_replacedSegment_Tk (s : ℕ) (x : ℤ) (hk : 0 ≤ k) (ha : 0 ≤ a) (d : ℝ) :
    Integrable (replacedSegment k s x a (Tk d k)) (ν : Measure State) := by
  have hi := integrable_segmentIntegral hμ hν hmax k (s+1) x a
    (fun b : Bool => if b then k else 0) (lipschitz_Tk_finite k d)
  exact ((integrable_liftError s x k a ν).add hi).congr (ae_of_all _ fun σ =>
    (sub_eq_iff_eq_add.mp (replacedSegment_sub s x hk ha d σ)).symm)

theorem lift_bound (s : ℕ) (hk : 0 ≤ k) (ha : 0 ≤ a) (d : ℝ) :
    Mtilde ν k s a (Tk d k) - M ν k (s+1) a (Tk d k) ≤
      ∑ x ∈ Finset.Icc (-(s:ℤ)) 0, ∫ α in (0:ℝ)..a, ∫ β in (0:ℝ)..α, boostProb ν s x k α β :=
  lift_bound_of_integrable s hk ha d (integrable_translateIntegral_Tk hμ hν hmax k k (s+1) a d)

end LPP.Profile
