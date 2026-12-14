module

public import LPP.Record.TestExchange

/-! # Conditioning on all weights outside a deterministic region -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal Classical

namespace LPP.BlockDensity

abbrev ArrayEnv := Site → ℝ

/-- The part of the array indexed by S is the independent sample
in the second component. -/
def splice (S : Set Site) (z : ArrayEnv × ArrayEnv) (v : Site) : ℝ :=
  if v ∈ S then z.2 v else z.1 v

theorem splice_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ] (S : Set Site) :
    MeasurePreserving (splice S) ((iid μ).prod (iid μ)) (iid μ) :=
  measurePreserving_fst.comp (Record.exchangeOn_preserving μ S)

/-- All information in G is exposed before drawing the weights in S. -/
def Outside (S : Set Site) (G : Set ArrayEnv) : Prop :=
  MeasurableSet G ∧ ∀ ω η : ArrayEnv, (∀ v, v ∉ S → ω v = η v) → (ω ∈ G ↔ η ∈ G)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {S : Set Site} {G H : Set ArrayEnv}

theorem splice_le {B : ℝ≥0∞} (hG : Outside S G) (hH : MeasurableSet H)
    (hb : ∀ ω ∈ G, iid μ {η | splice S (ω,η) ∈ H} ≤ B) :
    iid μ (G ∩ H) ≤ B * iid μ G := by
  have hm := splice_preserving μ S
  rw [← hm.measure_preimage (hG.1.inter hH).nullMeasurableSet,Measure.prod_apply
    ((hG.1.inter hH).preimage hm.measurable)]
  refine le_trans (b := ∫⁻ ω, G.indicator (fun _ => B) ω ∂iid μ) ?_ ?_
  · apply lintegral_mono
    intro ω
    by_cases h : ω ∈ G
    · rw [indicator_of_mem h]
      refine le_trans (measure_mono ?_) (hb ω h)
      exact fun _ hω => hω.2
    rw [indicator_of_notMem h]
    refine le_trans (measure_mono (t := (∅ : Set ArrayEnv)) ?_) (measure_empty).le
    intro η hη
    have he : ∀ v, v ∉ S → splice S (ω,η) v = ω v :=
      fun _ hv => ite_eq_right hv
    exact (h ((hG.2 _ _ he).mp hη.1)).elim
  rw [lintegral_indicator hG.1,setLIntegral_const]

end LPP.BlockDensity
