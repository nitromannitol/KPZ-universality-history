module

public import LPP.ProfileIdentify.Proposition

/-! # Applying the finite tests to profile laws -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ProfileIdentify

variable {ι : Type} [Fintype ι] [Nonempty ι]
  {P Q : Law} {u : ℝ} {x b : ι → ℝ}

@[fun_prop] theorem continuous_pay (x b : ι → ℝ) (u : ℝ) : Continuous (pay x b u) :=
  continuous_const.max ((continuous_bare b).comp (continuous_const.prodMk continuous_id))

theorem integrable_pay (P : Law) (x b : ι → ℝ) (u : ℝ)
    (hi : ∀ i, Integrable (fun M => M (x i)) (P : Measure Curve)) :
    Integrable (pay x b u) (P : Measure Curve) := by
  have hp : Integrable (bare x b) (P : Measure Curve) :=
    GaussianMax.integrable_peak (fun i => -b i)
      (Measurable.of_eval (f := fun M : Curve => fun i => M (x i)) fun i => ContinuousMap.measurable_eval (x i)) hi
  exact (integrable_const u).sup hp

theorem integral_pay_map {Ω : Type*} [MeasurableSpace Ω] {μ : ProbabilityMeasure Ω}
    {f : Ω → Curve} (hf : Measurable f) (x b : ι → ℝ) (u : ℝ) :
    (∫ M, pay x b u M ∂(μ.map f : Measure Curve)) =
      ∫ w, pay x b u (f w) ∂(μ : Measure Ω) :=
  integral_map hf.aemeasurable (continuous_pay x b u).aestronglyMeasurable

theorem integrable_pay_map {Ω : Type*} [MeasurableSpace Ω] {μ : ProbabilityMeasure Ω}
    {f : Ω → Curve} (hf : Measurable f) (x b : ι → ℝ) (u : ℝ) :
    Integrable (pay x b u) (μ.map f : Measure Curve) ↔
      Integrable (fun w => pay x b u (f w)) (μ : Measure Ω) :=
  integrable_map_measure (continuous_pay x b u).aestronglyMeasurable hf.aemeasurable

theorem Comparison.common {L K : ℕ → Law} (h : Comparison L K)
    (ht : IsTightMeasureSet (range fun n => (L n : Measure Curve)))
    (ht' : IsTightMeasureSet (range fun n => (K n : Measure Curve))) :
    ∃ (P : Law) (k : ℕ → ℕ), StrictMono k ∧
      Tendsto (L ∘ k) atTop (𝓝 P) ∧ Tendsto (K ∘ k) atTop (𝓝 P) := by
  obtain ⟨P,k,hk,hL⟩ := AhlbergHoffman.WeakLimit.exists_subseq_tendsto_of_isTightMeasureSet L ht
  have hs : IsTightMeasureSet (range fun n => (K (k n) : Measure Curve)) := by
    apply ht'.subset
    rintro _ ⟨n,rfl⟩
    exact ⟨k n,rfl⟩
  obtain ⟨Q,j,hj,hK⟩ :=
    AhlbergHoffman.WeakLimit.exists_subseq_tendsto_of_isTightMeasureSet (K ∘ k) hs
  have hl : Tendsto (L ∘ (k ∘ j)) atTop (𝓝 P) := hL.comp hj.tendsto_atTop
  have he : P = Q := h.sublimits (hk.comp hj).tendsto_atTop hl hK
  exact ⟨P,k ∘ j,hk.comp hj,hl,he.symm ▸ hK⟩

end LPP.ProfileIdentify
