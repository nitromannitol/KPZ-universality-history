module

public import LPP.ReportRatio.Super
public import LPP.Overlap.Reports

/-! # The unnormalized sampling measure for a refined report -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Classical ENNReal MeasureTheory ProbabilityTheory

namespace LPP.ReportCoupling
open ReportGrid Reports ReportRatio ReportLaw ReportAges Refinements
open BlockDensity (ArrayEnv)
open ReportMarks (Data)
open Experiment

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (x : Model μ) {p g : Grid}
    {c d : Cell} {y : Report} {T : Report → ℝ≥0∞}

/-- A refinement retains the original bin and exposes precisely the annulus. -/
def child (p g : Grid) (y : Report) (d : Cell) (η : ArrayEnv) : Report :=
  ((false,d,y.1.2.2),finer x.t₀ p g y.1.2.1 d y.2 η)

theorem measurable_child (p g : Grid) (y : Report) (d : Cell) :
    Measurable (child x p g y d) :=
  measurable_const.prodMk (measurable_finer ..)

theorem measurable_child_joint (p g : Grid) (c d : Cell) (j : ℤ) :
    Measurable (fun e : Data × ArrayEnv => child x p g ((false,c,j),e.1) d e.2) :=
  (measurable_const (a := (false,d,j))).prodMk ((measurable_expose x.t₀ (g.box d)).comp
    ((measurable_fill (p.box c \ g.box d)).comp
      (((measurable_expose x.t₀ (p.box c)).comp measurable_fst).prodMk measurable_snd)))

def raw (p g : Grid) (y : Report) : Measure Report :=
  ∑ d ∈ g.descendants p y.1.2.1, ((iid μ).withDensity
    (fun η => (x.pair g (child x p g y d η)).1)).map (child x p g y d)

theorem raw_test (p g : Grid) (y : Report) (ht : Measurable T) :
    ∫⁻ r, T r ∂raw x p g y =
      ∑ d ∈ g.descendants p y.1.2.1, ∫⁻ η, T (child x p g y d η) *
        (x.pair g (child x p g y d η)).1 ∂iid μ := by
  rw [raw,lintegral_finsetSum_measure]
  refine Finset.sum_congr rfl fun d _ => ?_
  have hm := measurable_child x p g y d
  erw [lintegral_map ht hm,lintegral_withDensity_eq_lintegral_mul _
    ((x.measurable_pair g).comp hm).fst (ht.comp hm)]
  exact lintegral_congr fun _ => mul_comm _ _

theorem raw_map (p g : Grid) (y : Report) :
    (raw x p g y).map (x.pair g) = (x.view y).joint μ p g := by
  ext S hs
  rw [← lintegral_indicator_one hs,← lintegral_indicator_one hs]
  erw [lintegral_map (measurable_one.indicator hs)
    (x.measurable_pair g),raw_test x p g y ((measurable_one.indicator hs).comp
      (x.measurable_pair g)),(x.view y).joint_test x.hμ p g (measurable_one.indicator hs)]
  rfl

theorem raw_univ (hp : p.Valid) (hg : g.Valid) (hn : g.Nested p)
    (hy : Inside x.t₀ p y.1.2.1) :
    raw x p g y univ = (x.view y).a μ p := by
  rw [← (x.view y).mass x.hμ hn hg hp hy,← raw_map,
    Measure.map_apply (x.measurable_pair g) MeasurableSet.univ,preimage_univ]

theorem measurable_raw (p g : Grid) : Measurable (raw x p g) := by
  apply measurable_from_prod_countable_right
  rintro ⟨b,c,j⟩
  apply Measure.measurable_of_measurable_coe
  intro S hS
  have hm := measurable_one.indicator hS (f := (1 : Report → ℝ≥0∞))
  simp only [← lintegral_indicator_one hS,raw_test x p g _ hm]
  exact Finset.measurable_fun_sum (g.descendants p c) fun d _ =>
    ((hm.comp (measurable_child_joint x p g c d j)).mul
      ((x.measurable_pair g).comp (measurable_child_joint x p g c d j)).fst).lintegral_prod_right'

end LPP.ReportCoupling
