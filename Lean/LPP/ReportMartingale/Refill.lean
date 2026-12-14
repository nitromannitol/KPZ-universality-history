module

public import LPP.ReportMartingale.Bin

/-! # What is fixed by equality of the finer reports -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open Reports ReportLaw ReportGrid Profile Stationary ReportMarks ReportAges
open SeparationLaw (Source point)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {K ℓ : ℝ} {p g g' : Grid}
  {n k : ℕ} {σ σ' : State} {b : ℝ≥0∞}

theorem seen_of_meeting (g : Grid) (ℓ : ℝ) {o : Source}
    (hm : SeparationLaw.meeting k o σ) (hk : kept p n K o) :
    seen p g n k K ℓ σ =
      ((false,g.locate (point o),index ℓ (H 0 σ 0 - H 0 σ k)),
        report (-startAge n K) g (g.locate (point o)) σ) :=
  observe_kept hm hk _ _ _

theorem seen_coarse (hg : g.Valid) (hg' : g'.Valid) (hn : g'.Nested g)
    (he : seen p g' n k K ℓ σ' = seen p g' n k K ℓ σ) :
    seen p g n k K ℓ σ' = seen p g n k K ℓ σ := by
  simpa only [seen,Function.comp_apply,forget_observe hn hg' hg] using
    congrArg (forget (-startAge n K) g g') he

theorem seen_expose {o : Source} (hm : SeparationLaw.meeting k o σ) (hk : kept p n K o)
    (he : seen p g' n k K ℓ σ' = seen p g' n k K ℓ σ) :
    report (-startAge n K) g' (g'.locate (point o)) σ' =
      report (-startAge n K) g' (g'.locate (point o)) σ := by
  rw [seen_of_meeting g' ℓ hm hk] at he
  have hf : σ' ∉ flag p n k K := by
    intro hf
    rw [seen,Function.comp_apply,observe_flag hf] at he
    have hb : true = false := congrArg (fun z : Report => z.1.1) he
    contradiction
  simp only [flag,mem_ofPred,not_not] at hf
  obtain ⟨o',hm',hk'⟩ := hf
  rw [seen_of_meeting g' ℓ hm' hk'] at he
  have hx := congrArg (fun z : Report => z.1.2.1) he
  change g'.locate (point o') = g'.locate (point o) at hx
  rw [hx] at he
  have hy := congrArg Prod.snd he
  exact hy

theorem occupied_of_force (hp : p.Valid) (hg : g.Valid) (hg' : g'.Valid)
    (hr : g.Refines p) (hn : g'.Nested g)
    (hn₀ : 2 ≤ n) (hK : 1 ≤ K) (ht : 16*p.T ≤ (n:ℤ)) (hℓ : 0 < ℓ)
    (hs : ∀ x, Update x σ) (ha : σ ∈ adverse μ p g n k K ℓ b)
    (he : seen p g' n k K ℓ σ' = seen p g' n k K ℓ σ)
    {E : Cell → Set Data}
    (hf : ∀ c ∈ g.retainedBelow p (region n K), (seen p g n k K ℓ σ').1.2.1 = c →
      ∀ d, g'.ancestor g d = c →
      ∀ a ∈ g'.cell d, ∀ y : Data,
        Same (-startAge n K) y (actual (-startAge n K) σ) →
        EqOn (actual (-startAge n K) σ').2 y.2 (g'.box d)ᶜ →
        meeting (-startAge n K) k a y → actual (-startAge n K) σ ∈ E c) :
    σ ∈ occupied p g n k K ℓ (fun c => inBin (-startAge n K) k ℓ (E c)) := by
  have hu := seen_unflagged (A := dense μ g n k K ℓ b) (fun _ h => h.1)
    (p := p) (g := g) (n := n) (k := k) (K := K) (ℓ := ℓ) (σ := σ) ha
  simp only [mem_compl_iff,flag,mem_ofPred,not_not] at hu
  obtain ⟨o,hm,hk⟩ := hu
  have hc := (kept_iff_descendant hr hg hp).mp hk
  have hl := (kept_time hn₀ hK hp ht hk).2
  have hz : Represents (-startAge n K) σ (actual (-startAge n K) σ) := represents_actual ..
  have hv := (hz.meeting_iff hs k o (by omega)).mpr hm
  obtain ⟨hd,hy⟩ := refill_of_expose (subset_refl (g'.box (g'.locate (point o))))
    (show expose (-startAge n K) _ (actual (-startAge n K) σ') =
      expose (-startAge n K) _ (actual (-startAge n K) σ) from seen_expose hm hk he)
  simp only [occupied,mem_ofPred,seen_of_meeting g ℓ hm hk,inBin,mem_inter_iff,mem_preimage]
  refine ⟨hf _ hc ?_ _ (hn.toRefines.locate hg' hg _) _ (g'.mem_locate (point o)) _
    hy hd ((hy.meeting _ _).mpr hv),?_⟩
  · rw [seen_coarse hg hg' hn he,seen_of_meeting g ℓ hm hk]
  rw [hz.ordinaryDiff_eq hs (by omega),mem_bin hℓ]

end LPP.ReportMartingale
