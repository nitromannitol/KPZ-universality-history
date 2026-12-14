module

public import LPP.SeparationLaw.Basic
public import LPP.Model.Uniform
public import LPP.Profile.RelabelLaw
public import LPP.Profile.RelabelProduct

/-! # The two uniform marks and the remaining update data -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem cdf_preserving (hμ : ConditionB μ) :
    MeasurePreserving (cdf μ) μ unitNoise := by
  have hd : cdf μ ∘ hμ.logQuantile = uniform_conditionB.logQuantile := by
    funext u
    have hx := uniform_conditionB.logQuantile_mem u
    rw [Function.comp_apply,hμ.cdf_logQuantile,← uniform_conditionB.cdf_logQuantile,
      uniform_cdf,min_eq_left hx.2,max_eq_left hx.1]
  have he : unitNoise = uniformWeights :=
    Measure.restrict_congr_set Ioo_ae_eq_Icc
  refine ⟨hμ.continuous_cdf.measurable,?_⟩
  exact (congrArg (Measure.map (cdf μ)) hμ.map_logQuantile.symm).trans
    ((Measure.map_map hμ.continuous_cdf.measurable hμ.measurable_logQuantile).trans
      (by rw [hd,uniform_conditionB.map_logQuantile,he]))

/-- Erase both marked coordinates before retaining the update data.
The other coordinates, the pinned input and every later row are unchanged. -/
def erase (x : ℤ) (z : UpdateData) : UpdateData :=
  (z.1,resamplePair x (z.2,0,0))

@[fun_prop] theorem measurable_erase (x : ℤ) : Measurable (erase x) :=
  measurable_fst.prodMk ((measurable_resamplePair x).comp
    (measurable_snd.prodMk measurable_const))

theorem erase_pair (x : ℤ) (z : UpdateData) (a : ℝ × ℝ) :
    erase x (z.1,resamplePair x (z.2,a)) = erase x z := by
  refine Prod.ext rfl ?_
  funext i
  simp only [erase,resamplePair]
  split_ifs <;> rfl

def pairData (μ : Measure ℝ) (x : ℤ) (z : UpdateData) :
    (ℝ × ℝ) × UpdateData := ((cdf μ (z.2 x),cdf μ (z.2 (x+1))),erase x z)

omit [IsProbabilityMeasure μ] in
@[fun_prop] theorem measurable_pairData (x : ℤ) : Measurable (pairData μ x) := by
  have h (i : ℤ) : Measurable (fun z : UpdateData => cdf μ (z.2 i)) := (monotone_cdf μ).measurable.comp
    ((measurable_pi_apply i).comp measurable_snd)
  exact ((h x).prodMk (h (x+1))).prodMk (measurable_erase x)

variable {ν : ProbabilityMeasure State} {v : ℝ}

abbrev dataLaw (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State) :=
  (backgroundLaw μ ν).prod (rowLaw μ)

theorem pairData_preserving (hμ : ConditionB μ) (ν : ProbabilityMeasure State) (x : ℤ) :
    MeasurePreserving (pairData μ x) (dataLaw μ ν)
      (noiseSquare.prod ((dataLaw μ ν).map (erase x))) := by
  have hp := resamplePair_prod_preserving (backgroundLaw μ ν) μ x
  have he : MeasurePreserving (erase x) (dataLaw μ ν) ((dataLaw μ ν).map (erase x)) :=
    ⟨measurable_erase _,rfl⟩
  have hc := cdf_preserving hμ
  have ht := ((hc.prod hc).prod he).comp Measure.measurePreserving_swap
  refine ⟨measurable_pairData _,?_⟩
  have hh := Measure.map_map (μ := ((backgroundLaw μ ν).prod (rowLaw μ)).prod (μ.prod μ))
    (measurable_pairData (μ := μ) x) hp.measurable
  rw [hp.map_eq] at hh
  refine hh.trans (Eq.trans ?_ ht.map_eq)
  congr 1
  funext z
  simp only [Function.comp_apply,pairData,resamplePair_left,resamplePair_right,erase_pair,
    Prod.map,Prod.swap]

def projected (o : Source) (t : Trial) : (ℝ × ℝ) × UpdateData :=
  (t.1,erase o.2 (updateData o.1 t.2))

theorem measurable_projected (o : Source) : Measurable (projected o) := by
  unfold projected updateData
  fun_prop

theorem projected_trial (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (o : Source) :
    MeasurePreserving (projected o ∘ trial μ o) (ν : Measure State)
      ((trialLaw ν).map (projected o)) := by
  have hu := updateData_preserving hν hv hlim o.1
  have he : MeasurePreserving (erase o.2) (dataLaw μ ν) ((dataLaw μ ν).map (erase o.2)) :=
    ⟨measurable_erase _,rfl⟩
  have hi : MeasurePreserving id noiseSquare noiseSquare := ⟨measurable_id,Measure.map_id⟩
  have hp := hi.prod (he.comp hu)
  change MeasurePreserving (pairData μ o.2 ∘ updateData o.1) _
    ((noiseSquare.prod (ν : Measure State)).map (Prod.map id (erase o.2 ∘ updateData o.1)))
  rw [hp.map_eq]
  exact (pairData_preserving hμ ν o.2).comp hu

end LPP.SeparationLaw
