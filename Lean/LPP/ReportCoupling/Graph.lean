module

public import LPP.ReportCoupling.Marginal

/-! # A skipped coarser report can be recovered exactly -/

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

theorem plain (hp : x.Ready p) :
    ∀ᵐ y ∂x.P p, y.1.1 = false →
       Inside x.t₀ p y.1.2.1 ∧ expose x.t₀ (p.box y.1.2.1) y.2 = y.2 ∧
       0 < (x.view y).a μ p := by
  let Q := fun y : Report => y.1.1 = false →
    Inside x.t₀ p y.1.2.1 ∧ expose x.t₀ (p.box y.1.2.1) y.2 = y.2
  have hm : MeasurableSet {y | Q y} := by
    simp only [Q,imp_iff_not_or]
    have hs : Measurable (fun y : Report => expose x.t₀ (p.box y.1.2.1) y.2) :=
      measurable_from_prod_countable_right fun z => measurable_expose x.t₀ (p.box z.2.1)
    have hc : MeasurableSet {c : Cell | Inside x.t₀ p c} := Set.to_countable _ |>.measurableSet
    exact (measurableSet_eq_fun measurable_fst.fst measurable_const).compl.union
      ((hc.preimage measurable_fst.snd.fst).inter (measurableSet_eq_fun hs measurable_snd))
  have hQ : ∀ᵐ y ∂x.P p, Q y := by
    rw [Model.P,ae_map_iff (x.measurable_obs p).aemeasurable hm]
    apply ae_of_all
    intro s
    unfold Q Model.obs
    by_cases hf : s ∈ flag x.root x.n x.k x.K
    · simp [observe_flag hf]
    simp only [flag,mem_ofPred,not_not] at hf
    obtain ⟨o,ho,hk⟩ := hf
    rw [Function.comp_apply,observe_kept ho hk]
    intro _
    exact ⟨retained_inside x.hn x.hK x.hp hp.1 hp.2 x.ht _
      ((kept_iff_descendant hp.2 hp.1 x.hp).mp hk), coarsen (Subset.refl _) ..⟩
  filter_upwards [hQ,x.positive_of_unflagged hp] with y hy hpos hf
  refine ⟨(hy hf).1,(hy hf).2,?_⟩
  simpa [Model.pair,hf,View.pair,View.a,Model.view] using hpos hf

theorem ae_pair (hp : x.Ready p) (hg : g.Valid) (hn : g.Nested p) :
    ∀ᵐ y ∂x.P p, y.1.1 = false →
      (step x p g y).map (x.pair g) = (x.view y).law μ p g := by
  filter_upwards [plain x hp] with y hy hf
  exact step_map_pair x hp.1 hg hn hf (hy hf).1 (hy hf).2.2

theorem step_forget (hp : x.Ready p) (hg : g.Valid) (hn : g.Nested p) :
    ∀ᵐ y ∂x.P p, ∀ᵐ z ∂step x p g y, forget x.t₀ p g z = y := by
  filter_upwards [plain x hp] with y hy
  cases hf : y.1.1
  · obtain ⟨hi,he,ha⟩ := hy hf
    let S : Set Report := {z | ¬forget x.t₀ p g z = y}
    have hs : MeasurableSet S := (measurableSet_eq_fun (measurable_forget ..)
      measurable_const).compl
    rw [ae_iff,step_pos x hp.1 hg hn hf hi ha]
    change (((x.view y).a μ p)⁻¹ • raw x p g y) S = 0
    rw [smul_apply,smul_eq_mul,← lintegral_indicator_one hs,
      raw_test x p g y (measurable_one.indicator hs)]
    suffices (∑ d ∈ g.descendants p y.1.2.1, ∫⁻ η, S.indicator 1 (child x p g y d η) *
        (x.pair g (child x p g y d η)).1 ∂iid μ) = 0 by rw [this,mul_zero]
    refine Finset.sum_eq_zero fun d hd => ?_
    have hout η : child x p g y d η ∉ S := by
      intro h
      apply h
      simp only [child,forget,Bool.false_eq_true,↓reduceIte,
        (hn.toRefines.mem_descendants hg hp.1).mp hd,finer_exposes hn hg hp.1 hd,he]
      rw [← hf]
    simp [hout]
  rw [step_flag x p g hf]
  simp [forget,hf]

end LPP.ReportCoupling
