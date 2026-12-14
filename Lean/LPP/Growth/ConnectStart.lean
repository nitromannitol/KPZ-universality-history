module

public import LPP.Growth.ConnectChoice

/-! # Attaching the connection below a maximizing start -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {h l : ℤ} {p q V : ℝ}

def bestStart (p q : ℝ) (hl : 0 < l) (N : ℕ) (ω : Site → ℝ) : ℕ :=
  firstWitness fun i : ℕ => i ≤ N ∧
    freeStartMax p q hl N ω = freeScore p q hl (translate (i,0) ω)

theorem bestStart_spec (p q : ℝ) (hl : 0 < l) (N : ℕ) (ω : Site → ℝ) :
    bestStart p q hl N ω ≤ N ∧
      freeStartMax p q hl N ω = freeScore p q hl (translate (bestStart p q hl N ω,0) ω) :=
  firstWitness_spec (freeStartMax_attained p q hl N ω)

theorem measurable_bestStart (p q : ℝ) (hl : 0 < l) (N : ℕ) :
    Measurable (fun ω => (bestStart p q hl N ω : ℤ)) := by
  refine (measurable_of_countable ((↑) : ℕ → ℤ)).comp
    (show Measurable (bestStart p q hl N) from ?_)
  unfold bestStart
  apply measurable_firstWitness
  intro i
  rw [ofPred_and]
  refine MeasurableSet.inter ?_ (measurableSet_eq_fun (measurable_freeStartMax ..)
    ((measurable_freeScore ..).comp (Measurable.of_eval fun v => measurable_pi_apply (v + ((i : ℤ),0)))))
  by_cases hi : i ≤ N <;> simp [hi]

theorem bestStart_future (p q : ℝ) (hl : 0 < l) (N : ℕ) :
    FutureChoice (fun ω => (bestStart p q hl N ω : ℤ)) ∧
    ∀ Z : ℝ, FutureEvent {ω | Z < freeStartMax p q hl N ω} := by
  have hs (ω η : Site → ℝ) (he : ∀ v : Site, 0 ≤ v.2 → ω v = η v) (i : ℕ) :
      freeScore p q hl (translate (i,0) ω) = freeScore p q hl (translate (i,0) η) :=
    freeScore_congr_rows p q hl fun v hv _ => he (v + ((i : ℤ),0)) (by simpa)
  constructor
  · intro ω η he
    simp only [bestStart,freeStartMax,hs ω η he]
  · intro Z ω η he
    simp only [mem_ofPred_eq,freeStartMax,hs ω η he]

theorem freeScore_connection_le (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hh : 0 < h) (hl : 0 < l) (a : ℤ) :
    ∀ᵐ ω ∂iid μ, ∀ j : ℤ, a ≤ j →
      connection p (price μ p) hh a j ω + freeScore p (price μ p) hl (translate (j,0) ω) ≤
        freeScore p (price μ p) (add_pos hh hl) (translate (a,-h) ω) := by
  filter_upwards [(iid_translate μ (a,-h)).quasiMeasurePreserving.ae
    (freeScore_spec hμ hp (add_pos hh hl)).1,
    ae_all_iff.mpr (fun j : ℤ => (iid_translate μ (j,0)).quasiMeasurePreserving.ae
      (freeScore_attained hμ hp hl))] with ω hf hat j hj
  let ω' := translate (a,-h) ω
  let i := (j-a).toNat
  have ht : translate (i,h) ω' = translate (j,0) ω := by
    funext v
    simp [ω',translate,add_assoc,Prod.mk_add_mk,i,Int.toNat_of_nonneg (sub_nonneg.mpr hj)]
  have hjoin : joinRows h (ω',ω') = ω' := by funext v; simp [joinRows]
  obtain ⟨k,hk⟩ := hat j
  have hc := endpoint_joinRows ω' ω' p (price μ p) hh hl i k
  rw [ht,hjoin,←hk] at hc
  exact hc.trans ((free_le_iff hf _).mp le_rfl (i+k))

end LPP.Growth
