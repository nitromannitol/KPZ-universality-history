module

public import LPP.SeparationLaw.Source
public import LPP.Profile.LinearLimit

/-! # The displaced measure realizes (4.6), p. 110 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {v : ℝ}

def recorded (r : Profile.Record) : Source := (r.1,r.2.1)

theorem measurable_recorded : Measurable recorded :=
  measurable_fst.prodMk measurable_snd.fst

theorem displaced_test (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ)
    {T : Source × Row → ℝ≥0∞} (hT : Measurable T) :
    (∫⁻ r, T (r.1,observed μ r) ∂displaced μ ν k) =
      ∫⁻ r, T (recorded r,result r) ∂twoSiteLaw μ ν 0 k := by
  have hm : Measurable (fun r : Sample => T (r.1,observed μ r)) :=
    hT.comp (measurable_fst.prodMk (measurable_observed μ))
  rw [displaced_lintegral μ ν k hm,tsum_prod',twoSiteLaw,lintegral_sum_measure]
  refine tsum_congr fun s => ?_
  rw [ageLaw,lintegral_finsetSum_measure]
  rw [tsum_eq_sum (s := Finset.Icc (0-(s:ℤ)) 0) (fun x hx => ?_)]
  · refine Finset.sum_congr rfl fun x _ => ?_
    rw [lintegral_map (show Measurable (fun r => T (recorded r,result r)) from
      hT.comp (measurable_recorded.prodMk measurable_result)) (Profile.measurable_tag s x)]
    exact sourceLaw_integral hμ hν hv hlim k (s,x)
      (T := fun f => T ((s,x),f)) (hT.comp (measurable_const.prodMk measurable_id))
  have hx' : x ∉ Icc (-(s:ℤ)) 0 := by simpa only [Finset.mem_Icc,mem_Icc,zero_sub] using hx
  rw [sourceLaw_zero μ ν k (o := (s,x)) (.inl hx'),lintegral_zero_measure]

theorem displaced_map (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ) :
    (displaced μ ν k).map (fun r => (r.1,observed μ r)) =
      (twoSiteLaw μ ν 0 k).map (fun r => (recorded r,result r)) := by
  ext E hE
  have hf := measurable_fst.prodMk (measurable_observed μ)
  have hg := measurable_recorded.prodMk measurable_result
  have hi : Measurable (E.indicator (1 : Source × Row → ℝ≥0∞)) := measurable_const.indicator hE
  rw [← lintegral_indicator_one hE,← lintegral_indicator_one hE,
    lintegral_map hi hf,lintegral_map hi hg]
  exact displaced_test hμ hν hv hlim k hi

theorem displaced_Dij (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ)
    {T : Row → ℝ≥0∞} (hT : Measurable T) :
    (∫⁻ r, T (observed μ r) ∂displaced μ ν k) = Dij μ ν 0 k T :=
  displaced_test hμ hν hv hlim k (T := T ∘ Prod.snd) (hT.comp measurable_snd)

theorem displaced_univ (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ) :
    displaced μ ν k univ = Dij μ ν 0 k (fun _ => 1) :=
  lintegral_one.symm.trans (displaced_Dij hμ hν hv hlim k measurable_const)

theorem displaced_finite (hμ : ConditionB μ) (r : Realization μ v) (k : ℕ) :
    IsFiniteMeasure (displaced μ r.ν k) := by
  constructor
  rw [displaced_univ hμ r.law r.interior r.limit]
  exact lt_top_iff_ne_top.mpr (r.mass_finite hμ 0 k)

end LPP.SeparationLaw
