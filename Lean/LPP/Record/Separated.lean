module

public import LPP.Record.ExchangeSign
public import LPP.Record.PairMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Covariance decay by exchanging a single tube, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary Directional Shape Profile LowerTail Slab

open Real

private theorem preimage_bound {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    {P : Measure Ω} {Q : Measure Ω'} [IsProbabilityMeasure Q]
    {f : Ω → Ω'} (hf : MeasurePreserving f P Q) (E : Set Ω') :
    P.real (f ⁻¹' E) ≤ Q.real E := by
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  exact (Measure.le_map_apply hf.measurable.aemeasurable _).trans_eq
    (congrArg (fun m : Measure Ω' => m E) hf.map_eq)

private theorem not_both {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P] {E F : Ω → Prop} :
    P.real {ω | ¬ (E ω ∧ F ω)} ≤ P.real {ω | ¬ E ω} + P.real {ω | ¬ F ω} := by
  refine (measureReal_mono ?_).trans (measureReal_union_le _ _)
  intro ω h
  exact or_iff_not_imp_left.mpr fun he hf => h ⟨not_not.mp he,hf⟩

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p C ρ L B : ℝ}
    {T i j : ℤ}

namespace SampleLaw
variable (r : SampleLaw μ p C)

theorem paired_failure (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hT : 0 < T)
    (hl : (r.ν : Measure State).real {s | ¬ Localized p (price μ p) ρ T (firstMin μ p hT)
      (costScale μ p hT) (width μ p hT) L s} ≤ B) (i : ℤ) :
    ((iid μ).prod (iid μ)).real {z | ¬ r.paired hT ρ L i z} ≤ 2*B := by
  let E := {s | ¬ (RegularSample μ p s ∧ Localized p (price μ p) ρ T (firstMin μ p hT)
    (costScale μ p hT) (width μ p hT) L s)}
  have he : (r.ν : Measure State).real E ≤ B := by
    refine le_trans ?_ hl
    apply ENNReal.toReal_mono (measure_ne_top _ _)
    apply measure_mono_ae
    filter_upwards [regular_sample_ae hμ hp r.law r.directed] with s hs
    exact fun h he => h ⟨hs,he⟩
  have hf : MeasurePreserving Prod.fst ((iid μ).prod (iid μ)) (iid μ) := measurePreserving_fst
  rw [two_mul]
  exact not_both.trans (add_le_add
    ((preimage_bound ((r.sample_preserving i).comp hf) E).trans he)
    ((preimage_bound ((r.sample_preserving i).comp (refresh_preserving μ T)) E).trans he))

theorem separated_bound (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hT : 0 < T)
    (hl : (r.ν : Measure State).real {s | ¬ Localized p (price μ p) ρ T (firstMin μ p hT)
      (costScale μ p hT) (width μ p hT) L s} ≤ B)
    (hsep : 2*L*width μ p hT < |(i:ℝ)-j|)
    {M : ℝ} (hf : ∀ i : ℤ, Integrable (fun ω => (r.score hT i ω)^4) (iid μ) ∧
      (∫ ω, (r.score hT i ω)^4 ∂iid μ) ≤ M) :
    |∫ z, r.difference hT i z * r.difference hT j z ∂(iid μ).prod (iid μ)| ≤
      √(16*M) * √(8*B) := by
  classical
  let S := (highRegion_finite T i ρ L (width μ p hT)).toFinset
  have hS (v) : v ∈ S ↔ v ∈ highRegion T i ρ L (width μ p hT) :=
    Set.Finite.mem_toFinset _
  let P := (iid μ).prod (iid μ)
  let E := fun z => r.paired hT ρ L i z ∧ r.paired hT ρ L j z
  have he : P.real {z | ¬ E z} ≤ 2*B+2*B :=
    not_both.trans (add_le_add (r.paired_failure hμ hp hT hl i) (r.paired_failure hμ hp hT hl j))
  have he' := (preimage_bound (exchange_preserving μ S) _).trans he
  obtain ⟨hi,hh⟩ := pair_moment r hT i j hf
  have hm := (r.measurable_difference hT i).mul (r.measurable_difference hT j)
  refine (exchange_mean_bound hm hi (exchange_preserving μ S)).trans
    (mul_le_mul (Real.sqrt_le_sqrt hh) (Real.sqrt_le_sqrt ?_) (sqrt_nonneg _) (sqrt_nonneg _))
  have hb : P.real {z | ¬ (E z ∧ E (exchange S z))} ≤ 8*B :=
    not_both.trans ((add_le_add he he').trans_eq (by ring))
  refine (measureReal_mono ?_).trans hb
  exact fun z hz h => hz (r.exchange_sign hμ hp hT hsep hS z h.1.1 h.1.2 h.2.1 h.2.2)

end SampleLaw
end LPP.Record
