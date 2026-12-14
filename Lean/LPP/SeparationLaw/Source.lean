module

public import LPP.SeparationLaw.Marks
public import LPP.SeparationLaw.Displaced

/-! # Identification with the experiment in (4.6) at a fixed source -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State} {v : ℝ}

abbrev Input := (ℝ × ℝ) × UpdateData

/-- The update uses the two marks instead of the erased weights. -/
def row (o : Source) (z : Input) : Row :=
  marked z.2.1.1 z.2.2 o.2 0 z.1.1 z.1.2

@[fun_prop] theorem measurable_row (o : Source) : Measurable (row o) := by
  refine Measurable.of_eval fun i => ?_
  simp only [row,marked,base]
  split_ifs <;> fun_prop

theorem row_projected (o : Source) (t : Trial) :
    row o (projected o t) = modified o.1 o.2 0 t.1.1 t.1.2 t.2 := by
  funext i
  simp only [row,projected,erase,updateData,modified,marked,resamplePair]
  split_ifs <;> first | rfl | omega

def paired (k : ℕ) (o : Source) : Set Input :=
  {z | ancestor z.2.1.2 o.1 (row o z) 0 = o.2 ∧ ancestor z.2.1.2 o.1 (row o z) k = o.2+1}

theorem measurableSet_paired (k : ℕ) (o : Source) : MeasurableSet (paired k o) :=
  (measurableSet_eq_fun (measurable_ancestor_comp measurable_snd.fst.snd
    (measurable_row o) o.1 0) measurable_const).inter
  (measurableSet_eq_fun (measurable_ancestor_comp measurable_snd.fst.snd
    (measurable_row o) o.1 k) measurable_const)

theorem paired_projected (k : ℕ) (o : Source) (t : Trial) :
    projected o t ∈ paired k o ↔ t ∈ pairEvent o.1 o.2 0 k := by
  simp only [paired,mem_ofPred,row_projected]
  rfl

def payoff (μ : Measure ℝ) [IsProbabilityMeasure μ] (k : ℕ) (o : Source)
    (T : Row → ℝ≥0∞) : Input → ℝ≥0∞ :=
  (paired k o).indicator fun z =>
    ENNReal.ofReal (KF μ z.1.1 z.1.2) * T (Qs z.2.1.2 o.1 (row o z))

theorem measurable_payoff (hμ : ConditionB μ) (k : ℕ) (o : Source)
    {T : Row → ℝ≥0∞} (hT : Measurable T) : Measurable (payoff μ k o T) :=
  (((KF_continuous hμ).measurable.comp measurable_fst).ennreal_ofReal.mul
    (hT.comp (measurable_Qs_comp measurable_snd.fst.snd (measurable_row o) o.1))).indicator
    (measurableSet_paired k o)

theorem payoff_projected (k : ℕ) (o : Source) (T : Row → ℝ≥0∞) (t : Trial) :
    payoff μ k o T (projected o t) = (pairEvent o.1 o.2 0 k).indicator
      (fun z => ENNReal.ofReal (KF μ z.1.1 z.1.2) * T (result (tag o.1 o.2 z))) t := by
  by_cases h : t ∈ pairEvent o.1 o.2 0 k
  · rw [payoff,indicator_of_mem ((paired_projected ..).mpr h),indicator_of_mem h,row_projected]
    rfl
  rw [payoff,indicator_of_notMem (mt (paired_projected ..).mp h),indicator_of_notMem h]

/-- The output row and success test have exactly the law from the
independently marked trial after weighting by the kernel. -/
theorem sourceLaw_integral (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ) (o : Source)
    {T : Row → ℝ≥0∞} (hT : Measurable T) :
    (∫⁻ σ, T (output μ o σ) ∂sourceLaw μ ν k o) =
      ∫⁻ t, T (result (tag o.1 o.2 t)) ∂piece μ ν 0 k o.1 o.2 := by
  have hp := projected_trial hμ hν hv hlim o
  have hm := measurable_payoff hμ k o hT
  have hx : Measurable (fun t : Trial => ENNReal.ofReal (KF μ t.1.1 t.1.2)) :=
    ((KF_continuous hμ).measurable.comp measurable_fst).ennreal_ofReal
  rw [sourceLaw,lintegral_withDensity_eq_lintegral_mul _ (measurable_weight μ hμ o)
    (show Measurable (fun σ => T (output μ o σ)) from hT.comp (measurable_output μ o)),← lintegral_indicator (measurableSet_success μ k o),
    piece,lintegral_withDensity_eq_lintegral_mul _ hx
    (show Measurable (fun t => T (result (tag o.1 o.2 t))) from
      hT.comp (measurable_result.comp (Profile.measurable_tag o.1 o.2))),
    ← lintegral_indicator (measurableSet_pairEvent o.1 o.2 0 k)]
  calc
    _ = ∫⁻ σ, payoff μ k o T ((projected o ∘ trial μ o) σ) ∂(ν : Measure State) :=
      lintegral_congr fun σ => (payoff_projected k o T (trial μ o σ)).symm
    _ = ∫⁻ t, payoff μ k o T (projected o t) ∂trialLaw ν := by
      rw [← lintegral_map hm hp.measurable,hp.map_eq,lintegral_map hm (measurable_projected o)]
    _ = _ := lintegral_congr fun t => payoff_projected k o T t

end LPP.SeparationLaw
