module

public import LPP.Record.Cancellation
public import LPP.Record.Fourth
public import LPP.Record.Sample
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Moment bounds for the product of two differences, p. 80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary Directional Shape Profile LowerTail Slab

open Real

private theorem pair_sq_le (x y u v : ℝ) :
    ((x-y)*(u-v))^2 ≤ 4*(x^4+y^4+u^4+v^4) := by
  have h (a b : ℝ) : (a-b)^2 ≤ 2*(a^2+b^2) := by nlinarith [sq_nonneg (a+b)]
  rw [mul_pow]
  refine (mul_le_mul (h x y) (h u v) (sq_nonneg _) (by positivity)).trans ?_
  nlinarith only [sq_nonneg (x^2-u^2),sq_nonneg (x^2-v^2),
    sq_nonneg (y^2-u^2),sq_nonneg (y^2-v^2)]

/-- A uniform fourth moment bound for each normalized increment. -/
theorem score_fourth {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}
    (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀) (hI : p₀ ≤ p₁) (hC : 0 < C) :
    ∃ M : ℝ, 0 < M ∧ ∀ p ∈ Icc p₀ p₁, ∀ r : SampleLaw μ p C,
      ∀ {T : ℤ} (hT : 0 < T), ∀ i : ℤ,
        Integrable (fun ω => (r.score hT i ω)^4) (iid μ) ∧
        (∫ ω, (r.score hT i ω)^4 ∂iid μ) ≤ M := by
  obtain ⟨D,c,χ,_,hc,hχ,hl⟩ := localization_firstMin hμ hp₀ hI hC
  obtain ⟨M,hM,hm⟩ := fourth_of_stretched hc D hχ
  refine ⟨M,hM,?_⟩
  intro p hp r T hT i
  have hp' := hp₀.trans_le hp.1
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp'
  apply hm _ _ (r.measurable_score hT i)
  intro z hz
  have h := hl p hp r.law r.directed r.bound hT ρ hρ z hz
  refine le_trans ?_ h
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  refine (measure_mono (t := r.sample i ⁻¹' {s | ¬ Localized p (price μ p) ρ T
    (firstMin μ p hT) (costScale μ p hT) (width μ p hT) z s}) ?_).trans ?_
  · intro ω hω he
    apply (not_lt_of_ge he.1)
    simpa only [mem_ofPred_eq,SampleLaw.score,abs_div,abs_of_pos (costScale_pos hμ hp' hT)] using hω
  · exact (Measure.le_map_apply (r.sample_preserving i).measurable.aemeasurable _).trans_eq
      (congrArg (fun m : Measure State => m _) (r.sample_preserving i).map_eq)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p C M : ℝ} {T : ℤ}

/-- The same bound works at any pair of columns, including the diagonal. -/
theorem pair_moment (r : SampleLaw μ p C) (hT : 0 < T) (i j : ℤ)
    (hf : ∀ i : ℤ, Integrable (fun ω => (r.score hT i ω)^4) (iid μ) ∧
      (∫ ω, (r.score hT i ω)^4 ∂iid μ) ≤ M) :
    let f := fun z => r.difference hT i z * r.difference hT j z
    let P := (iid μ).prod (iid μ)
    Integrable (fun z => (f z)^2) P ∧ (∫ z, (f z)^2 ∂P) ≤ 16*M := by
  intro f P
  let g (k : ℤ) := fun ω => (r.score hT k ω)^4
  let b (k : ℤ) := fun z : Twin => g k z.1 + g k (refresh T z)
  have hb (k : ℤ) : Integrable (b k) P ∧ (∫ z, b k z ∂P) ≤ 2*M := by
    have h₁ : MeasurePreserving Prod.fst P (iid μ) := measurePreserving_fst
    have h₂ : MeasurePreserving (refresh T) P (iid μ) := refresh_preserving μ T
    have hu : Integrable (fun z : Twin => g k z.1) P := h₁.integrable_comp_of_integrable (hf k).1
    have hv : Integrable (fun z : Twin => g k (refresh T z)) P := h₂.integrable_comp_of_integrable (hf k).1
    have hm : Measurable (g k) := (r.measurable_score hT k).pow_const 4
    refine ⟨hu.add hv,?_⟩
    unfold b
    rw [integral_add hu hv, integral_preserved h₁ hm, integral_preserved h₂ hm,two_mul]
    exact add_le_add (hf k).2 (hf k).2
  have hm : Measurable f := (r.measurable_difference hT i).mul (r.measurable_difference hT j)
  have hd (z : Twin) : (f z)^2 ≤ 4*(b i z + b j z) := by
    unfold b g f SampleLaw.difference
    rw [← add_assoc]
    exact pair_sq_le ..
  have hi := ((hb i).1.add (hb j).1).const_mul (4:ℝ)
  have hh : Integrable (fun z => (f z)^2) P := hi.mono' (hm.pow_const 2).aestronglyMeasurable
    (ae_of_all P fun z => by
      rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
      exact hd z)
  refine ⟨hh,(integral_mono hh hi hd).trans ?_⟩
  rw [integral_const_mul,Pi.add_def,integral_add (hb i).1 (hb j).1]
  linarith only [(hb i).2,(hb j).2]

end LPP.Record
