module

public import LPP.ReportLaw.Point

/-! # The original displaced law has the report density in (9.6) -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Classical

namespace LPP.ReportLaw
open Profile Stationary ReportMarks ReportGrid Reports
open SeparationLaw (Source Sample point sourceLaw displaced)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v : ℝ} {t₀ : ℤ} {g : Grid} {c : Cell} {I : Set ℝ} {T : Data → ℝ≥0∞} {o : Source}

theorem displaced_source (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (k : ℕ) (hi : MeasurableSet I) (hc : Inside t₀ g c) (ht : Measurable T)
    (ho : o ∈ sources g c) :
    (∫⁻ σ, (displacedEvent μ k g c I).indicator
        (fun r => T (report t₀ g c r.2)) (o,σ) ∂sourceLaw μ ν k o) =
      ∫⁻ σ, T (report t₀ g c σ) * sourcePayoff μ t₀ k (point o) I (actual t₀ σ)
        ∂(ν : Measure State) := by
  have hm : Measurable ((displacedEvent μ k g c I).indicator
      (fun r => T (report t₀ g c r.2))) :=
    (ht.comp ((measurable_report ..).comp measurable_snd)).indicator
      (measurableSet_displacedEvent μ k g c hi)
  have hm' : Measurable (fun σ => (displacedEvent μ k g c I).indicator
      (fun r => T (report t₀ g c r.2)) (o,σ)) := hm.comp (SeparationLaw.measurable_tag o)
  rw [sourceLaw,lintegral_withDensity_eq_lintegral_mul _ (SeparationLaw.measurable_weight μ hμ o)
    hm',← lintegral_indicator (SeparationLaw.measurableSet_success μ k o)]
  refine lintegral_congr_ae ?_
  filter_upwards [hν.localRule] with σ hs
  have hz : Represents t₀ σ (actual t₀ σ) := represents_actual ..
  rw [hz.sourcePayoff_eq hs μ k (source_layer hc ho)]
  simp only [displacedEvent,indicator_apply,mem_ofPred_eq,(mem_sources hc).mp ho,
    true_and,SeparationLaw.observed]
  by_cases hp : SeparationLaw.success μ k o σ <;>
    by_cases hj : SeparationLaw.output μ o σ 0 - SeparationLaw.output μ o σ k ∈ I <;>
    simp [hp,hj,mul_comm]


theorem displaced_density (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ)
    (hi : MeasurableSet I) (hc : Inside t₀ g c) (ht : Measurable T) :
    (∫⁻ r in displacedEvent μ k g c I, T (report t₀ g c r.2) ∂displaced μ ν k) =
      ∫⁻ y, T y * score μ t₀ k I .displaced g c y ∂reference μ (pinnedLaw ν) t₀ (g.box c) := by
  have hm : Measurable ((displacedEvent μ k g c I).indicator
      (fun r => T (report t₀ g c r.2))) :=
    (ht.comp ((measurable_report ..).comp measurable_snd)).indicator
      (measurableSet_displacedEvent μ k g c hi)
  rw [← actual_density hμ hν hv hlim k hi .displaced hc ht,
    ← lintegral_indicator (measurableSet_displacedEvent μ k g c hi),
    SeparationLaw.displaced_lintegral μ ν k hm,
    tsum_eq_sum (s := sources g c) (fun a ha => ?_)]
  · have he (σ : State) : T (report t₀ g c σ) *
        total μ t₀ k I .displaced g c (actual t₀ σ) =
        ∑ a ∈ sources g c, T (report t₀ g c σ) *
          sourcePayoff μ t₀ k (point a) I (actual t₀ σ) := by
      rw [total,← sum_sources hc,Finset.mul_sum]
      rfl
    simp_rw [he]
    rw [lintegral_finsetSum (sources g c)
      (f := fun a σ => T (report t₀ g c σ) * sourcePayoff μ t₀ k (point a) I (actual t₀ σ))
      (fun a _ => (ht.comp (measurable_report ..)).mul
        ((measurable_sourcePayoff hμ t₀ k (point a) hi).comp (measurable_actual t₀)))]
    exact Finset.sum_congr rfl fun _ ha => displaced_source hμ hν k hi hc ht ha
  · have hx : point a ∉ g.sites c := mt (mem_sources hc).mpr ha
    simp [displacedEvent,indicator,hx]

end LPP.ReportLaw

