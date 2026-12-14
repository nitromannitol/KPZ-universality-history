module

public import LPP.InnerBox.Upper
public import LPP.BoundaryData.MeasurableBounds

/-! # The score correction reads only the weights of the reporting box -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox.Frame
open BlockDensity BoundaryData ReportGrid
open Walk (Trace vertex Valid energy)

variable {f : Frame} {μ : Measure ℝ} {o : Option Site} {ω η : ArrayEnv}
    {π : Trace} {s t : ℤ}

theorem Good.score_eq (hg : f.Good) (he : EqOn ω η (f.g.box f.c))
    (hs : f.l ≤ s) (ht : t ≤ f.r) (hx : Within f.X s t f.g.D π) :
    f.score μ o ω s t π = f.score μ o η s t π := by
  unfold score energy
  congr 3
  apply Finset.sum_congr rfl
  intro i hi
  obtain ⟨h₁,h₂⟩ := Finset.mem_Ioc.mp hi
  have h : ω (vertex π i) = η (vertex π i) := he
    ⟨by rw [Walk.layer_vertex]; exact hg.times.1.trans (hs.trans_lt h₁),
     by rw [Walk.layer_vertex]; exact (h₂.trans ht).trans hg.times.2.2.2.2,
     hx i ⟨h₁.le,h₂⟩⟩
  cases o <;> simp only [Walk.value,h]

theorem Good.beta_eq (hg : f.Good) (he : EqOn ω η (f.g.box f.c)) (μ : Measure ℝ)
    (o : Option Site) : f.beta μ o ω = f.beta μ o η := by
  have h (p q : Site) (hp : f.entry p) (hq : f.exit q)
      (π : Trace) (hx : Within f.X (layer p) (layer q) f.g.D π) :
      f.score μ o ω (layer p) (layer q) π = f.score μ o η (layer p) (layer q) π :=
    hg.score_eq he (hg.times.2.1.le.trans hp.1.1) (hq.1.2.trans hg.times.2.2.2.1.le) hx
  apply congrArg sSup
  ext e
  constructor
  · rintro ⟨p,q,hp,hq,π,hπ,hx,rfl⟩
    exact ⟨p,q,hp,hq,π,hπ,hx,h p q hp hq π hx⟩
  rintro ⟨p,q,hp,hq,π,hπ,hx,rfl⟩
  exact ⟨p,q,hp,hq,π,hπ,hx,(h p q hp hq π hx).symm⟩

theorem Good.beta_le_iff (hg : f.Good) {r : ℝ} :
    f.beta μ o ω ≤ r ↔
      ∀ p q : Site, f.entry p → f.exit q → ∀ a : BoundaryData.Code p q,
      Connects o p q (extend a) → Within f.X (layer p) (layer q) f.g.D (extend a) →
      f.score μ o ω (layer p) (layer q) (extend a) ≤ r := by
  constructor
  · intro h p q hp hq a ha hx
    exact (le_csSup (hg.contributions_finite μ o ω).bddAbove
      ⟨p,q,hp,hq,extend a,ha,hx,rfl⟩).trans h
  intro h
  refine csSup_le ⟨0,hg.zero_mem μ o ω⟩ ?_
  rintro e ⟨p,q,hp,hq,π,hπ,hx,rfl⟩
  obtain ⟨a,ha,he⟩ := hπ.encode
  rw [score,Walk.energy_congr _ _ _ _ _ _ hπ.time he]
  refine h p q hp hq a ha ?_
  intro i hi
  rw [vertex,← he hi]
  exact hx i hi

set_option maxHeartbeats 600000 in
theorem Good.measurable_beta (hg : f.Good) (μ : Measure ℝ) (o : Option Site) :
    Measurable (f.beta μ o) := by
  apply measurable_of_Iic
  intro r
  change MeasurableSet {ω : ArrayEnv | f.beta μ o ω ≤ r}
  simp only [hg.beta_le_iff,ofPred_forall]
  refine MeasurableSet.iInter fun p => MeasurableSet.iInter fun q =>
    MeasurableSet.iInter fun _ => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun a => MeasurableSet.iInter fun _ =>
    MeasurableSet.iInter fun _ => ?_
  have he : Measurable (fun ω : ArrayEnv => ((0 : Profile.Row),ω)) :=
    measurable_const.prodMk measurable_id
  have hm : Measurable (fun ω => f.score μ o ω (layer p) (layer q) (extend a)) :=
    (measurable_energy μ o f.d f.b f.A (layer p) (layer q) (extend a)).comp he
  exact measurableSet_le hm measurable_const

end LPP.InnerBox.Frame

