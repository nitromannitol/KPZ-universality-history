module

public import LPP.ReportMarks.Proposition
public import LPP.Reports.Payoff

/-! # Observable data on the two original probability spaces -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Classical

namespace LPP.ReportLaw
open Profile Stationary ReportMarks ReportGrid Reports
open SeparationLaw (Source Sample point)
open BlockDensity (ArrayEnv)

def actual (t₀ : ℤ) (σ : State) : Data :=
  (pinned t₀ σ,LowerTail.halfTurn 0 (weights σ))

def report (t₀ : ℤ) (g : Grid) (c : Cell) (σ : State) : Data :=
  expose t₀ (g.box c) (actual t₀ σ)

/-- The ordinary event in (9.5), before resampling. -/
def ordinaryEvent (k : ℕ) (g : Grid) (c : Cell) (I : Set ℝ) : Set State :=
  {σ | (∃ o : Source, point o ∈ g.sites c ∧ SeparationLaw.meeting k o σ) ∧
    H 0 σ 0 - H 0 σ k ∈ I}

/-- The source coordinate is retained under the displaced measure. -/
def displacedEvent (μ : Measure ℝ) (k : ℕ) (g : Grid) (c : Cell) (I : Set ℝ) : Set Sample :=
  {r | point r.1 ∈ g.sites c ∧
    SeparationLaw.observed μ r 0 - SeparationLaw.observed μ r k ∈ I}

@[fun_prop] theorem measurable_actual (t₀ : ℤ) : Measurable (actual t₀) := by
  unfold actual LowerTail.halfTurn weights
  fun_prop

@[fun_prop] theorem measurable_report (t₀ : ℤ) (g : Grid) (c : Cell) :
    Measurable (report t₀ g c) :=
  (measurable_expose t₀ (g.box c)).comp (measurable_actual t₀)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
  {v : ℝ} {t₀ : ℤ} {g : Grid} {c : Cell} {I : Set ℝ} {T : Data → ℝ≥0∞}

theorem measurableSet_ordinaryEvent (k : ℕ) (g : Grid) (c : Cell) (hi : MeasurableSet I) :
    MeasurableSet (ordinaryEvent k g c I) := by
  rw [ordinaryEvent,ofPred_and,ofPred_exists]
  refine (MeasurableSet.iUnion (fun o => ?_)).inter
    (hi.preimage (show Measurable (fun σ => H 0 σ 0-H 0 σ k) by fun_prop))
  by_cases ho : point o ∈ g.sites c
  · simpa only [ho,true_and] using SeparationLaw.measurableSet_meeting k o
  · simp [ho]


theorem measurableSet_displacedEvent (μ : Measure ℝ) (k : ℕ) (g : Grid) (c : Cell)
    (hi : MeasurableSet I) : MeasurableSet (displacedEvent μ k g c I) := by
  have hp : Measurable point := measurable_of_countable point
  have h (i : ℤ) := (measurable_pi_apply i).comp (SeparationLaw.measurable_observed μ)
  exact ((g.sites c).measurableSet.preimage (hp.comp measurable_fst)).inter
    (hi.preimage ((h 0).sub (h k)))

theorem input_same (t₀ : ℤ) (x : State × ArrayEnv) :
    Same t₀ (SeparationLaw.input t₀ x) (actual t₀ x.1) :=
  ⟨rfl,fun a ha _ => SeparationLaw.input_array t₀ x a ha⟩

theorem input_expose (t₀ : ℤ) (g : Grid) (c : Cell) (x : State × ArrayEnv) :
    expose t₀ (g.box c) (SeparationLaw.input t₀ x) = report t₀ g c x.1 := by
  apply Prod.ext
  · rfl
  ext a
  by_cases ha : a ∈ Priced.layers t₀ 0 \ g.box c
  · simp only [expose,report,BlockDensity.splice,ha,↓reduceIte]
    exact (input_same t₀ x).weights a ha.1.1 ha.1.2
  · simp [expose,report,BlockDensity.splice,ha]

/-- Transfer the score identity to the actual stationary field. -/
theorem actual_density (hμ : ConditionB μ) (hν : RecoveringLaw (iidLaw μ) ν)
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (k : ℕ)
    (hi : MeasurableSet I) (x : Experiment) (hc : Inside t₀ g c) (ht : Measurable T) :
    (∫⁻ σ, T (report t₀ g c σ) * total μ t₀ k I x g c (actual t₀ σ) ∂(ν : Measure State)) =
      ∫⁻ y, T y * score μ t₀ k I x g c y ∂reference μ (pinnedLaw ν) t₀ (g.box c) := by
  rw [← score_density hμ (pinnedLaw ν) k hi x hc ht]
  have hp := SeparationLaw.input_preserving hν hv hlim t₀
  have hf : MeasurePreserving Prod.fst ((ν : Measure State).prod (iid μ)) (ν : Measure State) :=
    measurePreserving_fst
  have hm := measurable_total hμ hi t₀ k x g c
  have hl : Measurable (fun σ => T (report t₀ g c σ) * total μ t₀ k I x g c (actual t₀ σ)) :=
    (ht.comp (measurable_report ..)).mul (hm.comp (measurable_actual t₀))
  have hr : Measurable (fun z => T (expose t₀ (g.box c) z) * total μ t₀ k I x g c z) :=
    (ht.comp (measurable_expose ..)).mul hm
  rw [← hf.lintegral_comp hl,← hp.lintegral_comp hr]
  refine lintegral_congr fun a => ?_
  rw [input_expose,hc.total_eq μ k I x _ _ (input_same t₀ a)]

end LPP.ReportLaw

