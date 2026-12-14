module

public import LPP.Finer.Nested
public import LPP.Finer.Select
public import LPP.ReportMartingale.Input
import Mathlib.Tactic.Linarith

/-! # An exterior test and a fresh-box estimate on the current level -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Finer
open BlockDensity ReportGrid InnerBox Priced LocalKernel Layer
open ReportMarks (Data ordinaryDiff resample meeting)
open ReportLaw (bin measurableSet_bin)
open ReportMartingale (FreshBound)

def start (f : Frame) := f.g.tc f.c+f.g.T

/-- Success of H in the old sample forces E for every permitted refill.
The coefficient K already includes the inverse cost scale. -/
structure Output (μ : Measure ℝ) [IsProbabilityMeasure μ] (t₀ : ℤ) (k : ℕ) (f : Frame)
    (B ε K : ℝ) (H : Set ArrayEnv) (E : Set Data) : Prop where
  layers : OnLayers (start f) (start f+f.g.T/2) H
  failure : (iid μ).real Hᶜ ≤ ε
  measurable : MeasurableSet E
  reads : ∀ z y : Data, ReportMarks.Same t₀ z y → (z ∈ E ↔ y ∈ E)
  transfer : ∀ z y : Data, Source μ z t₀ k f B → z.2 ∈ H → Refill f z y →
    ∀ a : Site, a ∈ f.small → meeting t₀ k a y → y ∈ E
  fresh : ∀ (ℓ : ℝ) (j : ℤ), FreshBound μ t₀ f.g f.c (ENNReal.ofReal K * ENNReal.ofReal ℓ)
    (E ∩ {y | ordinaryDiff t₀ k y ∈ bin ℓ j})

namespace Plan

variable {P : Plan} {f : Frame} {B C d q ε L : ℝ} {I : Set ℝ} {t₀ : ℤ}
    {k : ℕ} {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem measurableSet_occupied (P : Plan) (t₀ : ℤ) (k : ℕ) :
    MeasurableSet {z | P.Occupied t₀ k z} := by
  have he : {z | P.Occupied t₀ k z} =
      ⋃ j : Fin P.m, ⋃ u ∈ (P.G : Set ℝ), ⋃ v ∈ (P.G : Set ℝ),
      {z | 2*P.r < |u-v| ∧ P.Uses j u (chosen t₀ 0 z) ∧ P.Uses j v (chosen t₀ k z)} := by
    ext z
    simp only [Occupied,mem_ofPred_eq,mem_iUnion,Finset.mem_coe,exists_prop]
  rw [he]
  refine MeasurableSet.iUnion fun j => MeasurableSet.biUnion P.G.countable_toSet fun u _ =>
    MeasurableSet.biUnion P.G.countable_toSet fun v _ => ?_
  by_cases hh : 2*P.r < |u-v|
  · simp only [hh,true_and,ofPred_and]
    exact (P.measurableSet_uses t₀ 0 j u).inter (P.measurableSet_uses t₀ k j v)
  simp [hh]

theorem Ready.occupied_iff (h : P.Ready) (hl : t₀ ≤ P.s) (ht : P.s+P.H ≤ 0)
    {z y : Data} (he : ReportMarks.Same t₀ z y) :
    P.Occupied t₀ k z ↔ P.Occupied t₀ k y := by
  have hh (j : Fin P.m) (u : ℝ) (i : ℤ) :
      P.Uses j u (chosen t₀ i z) ↔ P.Uses j u (chosen t₀ i y) := by
    obtain ⟨hs,_,hr⟩ := h.cuts j
    unfold Uses
    refine forall_congr' fun a => forall_congr' fun ha => ?_
    rw [Walk.vertex,Walk.vertex,chosen,chosen,
      he.station ((hl.trans hs).trans ha.1) (ha.2.trans (hr.trans ht))]
  simp only [Occupied,hh]

theorem Fits.output (h : P.Fits f B) (hg : f.Good) (hd : P.Certified μ d q C)
    (hL : (P.m:ℝ)*P.G.card*C ≤ L) (hl : t₀ ≤ f.g.bottom f.c) (ht : f.g.top f.c ≤ 0)
    (hs : P.s = Finer.start f) (hH : P.H = f.g.T/2) (hA : 0 < f.A)
    (hD : radius f B ≤ f.g.D-1) (hε : (iid μ).real {ω | ¬ P.Captured ω} ≤ ε)
    (k : ℕ) :
    Output μ t₀ k f B ε L {ω | P.Captured ω} {z | P.Occupied t₀ k z} := by
  have hl' := hl.trans ((hg.times.1.trans hg.times.2.1).le.trans
    (hg.times.2.2.1.le.trans h.start))
  have ht' := h.stop.trans ht
  refine ⟨by rw [← hs,← hH]; exact P.onLayers_captured,hε,P.measurableSet_occupied t₀ k,
    fun _ _ hx => h.occupied_iff hl' ht' hx,
    fun _ _ h₁ h₂ he _ ha hm => h.occupied hg h₁ he ht ha hm hA hD h₂,?_⟩
  intro ℓ j
  have hm := measurableSet_bin ℓ j
  refine ⟨(P.measurableSet_occupied ..).inter
    (hm.preimage (ReportMarks.measurable_ordinaryDiff t₀ k)),?_,?_⟩
  · intro r ω η he
    have hsame : ReportMarks.Same t₀ (r,ω) (r,η) := ⟨rfl,fun a h _ => he a h⟩
    exact and_congr (h.occupied_iff hl' ht' hsame)
      (by simp only [mem_ofPred_eq,hsame.ordinaryDiff])
  intro z
  have hb := h.list_bound hg hd hl' ht' hm k z
  rw [bin,Real.volume_Ico,add_sub_cancel_left] at hb
  refine (measure_mono ?_).trans (hb.trans
    (mul_le_mul_left (ENNReal.ofReal_le_ofReal hL) _))
  exact fun _ h => ⟨h.2,h.1⟩

end Plan
end LPP.Finer

