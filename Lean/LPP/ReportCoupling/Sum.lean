module

public import LPP.ReportCoupling.Bin

/-! # Reassembling the counted law over all bins -/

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

private theorem sum_tsum (D : Finset Cell) (f : Cell → ℤ → ℝ≥0∞) :
    ∑' j, ∑ d ∈ D, f d j = ∑ d ∈ D, ∑' j, f d j := by
  induction D using Finset.induction_on with
  | empty => simp
  | @insert d D hd ih =>
      simp only [Finset.sum_insert hd,tsum_add,ih]

private theorem retained_partition (hp : x.Ready p) (hg : g.Valid) (hn : g.Nested p)
    (F : Cell → ℝ≥0∞) :
    ∑ c ∈ p.retainedBelow x.root (region x.n x.K), ∑ d ∈ g.descendants p c, F d =
      ∑ d ∈ g.retainedBelow x.root (region x.n x.K), F d := by
  let S := p.retainedBelow x.root (region x.n x.K)
  have he : g.retainedBelow x.root (region x.n x.K) = S.biUnion (g.descendants p) := by
    ext d
    simp only [S,(hn.toRefines.trans hp.2).mem_retainedBelow hg x.hp,Finset.mem_biUnion,
      hn.toRefines.mem_descendants hg hp.1,hp.2.mem_retainedBelow hp.1 x.hp,exists_eq_right',
      hn.toRefines.ancestor_trans hp.2 hg hp.1 x.hp]
  have hd : Set.PairwiseDisjoint (↑S : Set Cell) (g.descendants p) := by
    intro c _ d _ hcd
    exact Finset.disjoint_left.mpr fun y hy hy' => hcd
      (((hn.toRefines.mem_descendants hg hp.1).mp hy).symm.trans
        ((hn.toRefines.mem_descendants hg hp.1).mp hy'))
  rw [he,Finset.sum_biUnion hd]

theorem ordinary_step (hp : x.Ready p) (hg : g.Valid) (hn : g.Nested p)
    (ht : Measurable T) (hf : ∀ y : Report, y.1.1 = true → T y = 0) :
    (∫⁻ y, ∫⁻ z, T z ∂step x p g y ∂x.P p) = ∫⁻ z, T z ∂x.P g := by
  have hm := ht.lintegral_kernel (κ:=step x p g)
  have hz (y : Report) (hy : y.1.1 = true) : ∫⁻ z, T z ∂step x p g y = 0 := by
    rw [step_flag x p g hy,lintegral_dirac' _ ht,hf y hy]
  rw [x.lintegral_P hp hm hz,x.lintegral_P ⟨hg,hn.toRefines.trans hp.2⟩ ht hf]
  unfold counted
  rw [← retained_partition x hp hg hn]
  refine Finset.sum_congr rfl fun c hc => ?_
  rw [← sum_tsum]
  exact tsum_congr fun j => integrate_children x hp.1 hg hn
    (retained_inside x.hn x.hK x.hp hp.1 hp.2 x.ht c hc) ht j

end LPP.ReportCoupling
