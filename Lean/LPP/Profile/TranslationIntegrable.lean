module

public import LPP.Profile.TranslationBound
public import LPP.Profile.TranslationMeasurable

/-!
# Integrability at each fixed age, p. 53

One factor bounds the size of the test and one bounds the distance
travelled by the moving coordinate. Both belong to `L²` and each uses
only a fixed finite cone. Invariance under common shifts is needed only
when removing the pin.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal

namespace LPP.Profile
open Stationary

theorem segment_lineIntegrable (w : ℕ → Row) (h : Row) (j : ℤ) (s : ℕ) (x : ℤ) (a b c : ℝ)
    {T : Row → ℝ} (ht : Continuous T) :
    IntervalIntegrable (fun z => T (Qs w s (segment h x a z)) *
      deriv (fun y => Qs w s (segment h x a y) j) z) volume b c := by
  exact lineIntegrable (ht.comp (continuous_Qs_comp continuous_const
    (continuous_segment x continuous_const continuous_const continuous_id) s))
    (segment_Qs_lipschitz w h s x j a) _ _

variable {ι : Type*} [Fintype ι] {T : (ι → ℝ) → ℝ} {L : ℝ≥0}

theorem integrable_segmentIntegral_of_memLp {Ω : Type*} [TopologicalSpace Ω]
    [MeasurableSpace Ω] [OpensMeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {w : Ω → ℕ → Row} {h : Ω → Row} (hw : Continuous w) (hh : Continuous h)
    (j : ℤ) (s : ℕ) (x : ℤ) (a : ℝ) (i : ι → ℤ) (ht : LipschitzWith L T)
    (hb : ∀ᵐ ω ∂P, ∀ n < s, ∀ l, |w ω n l| ≤ 1)
    (hm : MemLp (rowMax (segmentCone s x i) ∘ h) 2 P) :
    Integrable (fun ω => segmentIntegral (w ω) (h ω) j s x a (fun f => T (fun k => f (i k)))) P := by
  have h₁ := (memLp_const |T 0|).add (((hm.add (memLp_const |a|)).add
    (memLp_const (s : ℝ))).const_mul (L : ℝ))
  have h₂ := (hm.const_mul 2).add (memLp_const |a|)
  have ht' : Measurable (fun f : Row => T (fun k => f (i k))) :=
    ht.continuous.measurable.comp (Measurable.of_eval fun _ => measurable_pi_apply _)
  refine (h₁.integrable_mul h₂).mono'
    (measurable_segmentIntegral hw hh j s x a ht').aestronglyMeasurable ?_
  filter_upwards [hb] with ω hω
  rw [Real.norm_eq_abs]
  exact abs_segmentIntegral_le (w ω) (h ω) j s x a hω i ht

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {p C : ℝ}
variable (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν) (hmax : MaxBound μ p ν C)
include hμ hν hmax

theorem integrable_segmentIntegral (j : ℤ) (s : ℕ) (x : ℤ) (a : ℝ)
    (i : ι → ℤ) (ht : LipschitzWith L T) :
    Integrable (fun σ => segmentIntegral (later s σ) (pinned (-(s : ℤ)) σ) j s x a
      (fun f => T (fun k => f (i k)))) (ν : Measure State) := by
  refine integrable_segmentIntegral_of_memLp (continuous_later _) (continuous_pinned _)
    j s x a i ht ?_ ?_
  · have hw : MeasurePreserving weights (ν : Measure State) (iid μ) := hν.weights_preserving rfl
    filter_upwards [hw.quasiMeasurePreserving.ae hμ.ae_weights] with σ hσ n _ l
    have hmem : later s σ n l ∈ Icc (0 : ℝ) 1 := hσ _
    exact (abs_of_nonneg hmem.1).trans_le hmem.2
  · simpa only [ENNReal.ofReal_ofNat] using
      memLp_rowMax hmax (-(s : ℤ)) (segmentCone s x i) (show (1 : ℝ) ≤ 2 by norm_num)

theorem integrable_translateIntegral (j : ℤ) (s : ℕ) (a : ℝ)
    (i : ι → ℤ) (ht : LipschitzWith L T) :
    Integrable (translateIntegral j s a (fun f => T (fun k => f (i k)))) (ν : Measure State) :=
  integrable_finsetSum (Finset.Icc (j - s) j) fun x _ =>
    integrable_segmentIntegral hμ hν hmax j s x a i ht

theorem M_eq_sum (j : ℤ) (s : ℕ) (a : ℝ) (i : ι → ℤ) (ht : LipschitzWith L T) :
    M ν j s a (fun f => T (fun k => f (i k))) =
      ∑ x ∈ Finset.Icc (j - s) j, ∫ σ, segmentIntegral (later s σ)
        (pinned (-(s : ℤ)) σ) j s x a (fun f => T (fun k => f (i k))) ∂(ν : Measure State) :=
  integral_finsetSum _ fun x _ => integrable_segmentIntegral hμ hν hmax j s x a i ht

end LPP.Profile
