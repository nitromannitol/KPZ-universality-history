module

public import LPP.PlanChoice.Basic
public import LPP.PrefixTests.Model
public import LPP.TestLayers.Selected
import Mathlib.Tactic.Linarith

/-! # Exterior checks separated from the central interval, p. 129 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.PrefixFrequency
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open RewardTrial PrefixTests TestLayers
open TerminalRoute (top fresh)
open LastRectangle (firstAdd last)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {r : Targets.Frame}
    {ρ m L σ Δ a : ℝ} {U G₀ G₁ G₂ E : Set ArrayEnv}
    {i : ℕ} {s t t₀ : ℤ} {z : Site} {ω : ArrayEnv}

def strips (p : Plan) : Set Site :=
  (layers p.bottom p.f.l ∪ layers p.f.r (top p)) \ box p

def pass (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : Plan)
    (G₀ G₁ G₂ U : Set ArrayEnv) : Set ArrayEnv :=
  G₀ ∩ G₁ ∩ G₂ ∩ tolerable μ (box p) (1/200) (firstAdd p) ∩
    tolerable μ (box p) (1/200) (last μ p) ∩ U

theorem reads_pass (hp : p.Sized) (hr : RewardTests μ p ρ m G₀ G₁ G₂)
    (hu : Reads (layers p.s₁ (top p) \ box p) U) :
    Reads (strips p) (pass μ p G₀ G₁ G₂ U) := by
  obtain ⟨h₁,h₂,h₃,h₄,h₅,h₆,h₇,h₈⟩ := hp.times
  change p.s₁ < top p at h₈
  have hleft {s t : ℤ} (hs : p.bottom ≤ s) (ht : t ≤ p.f.l) :
      layers s t \ box p ⊆ strips p :=
    fun _ hx => ⟨Or.inl ⟨hs.trans_lt hx.1.1,hx.1.2.trans ht⟩,hx.2⟩
  have hright {s t : ℤ} (hs : p.f.r ≤ s) (ht : t ≤ top p) :
      layers s t \ box p ⊆ strips p :=
    fun _ hx => ⟨Or.inr ⟨hs.trans_lt hx.1.1,hx.1.2.trans ht⟩,hx.2⟩
  refine Reads.inter (Reads.inter (Reads.inter (Reads.inter (Reads.inter ?_ ?_) ?_) ?_) ?_) ?_
  · exact hr.first.reads.mono (hleft (by omega) (by omega))
  · exact hr.second.reads.mono (hleft (by omega) le_rfl)
  · exact hr.last.reads.mono (hright le_rfl (by omega))
  · exact (reads_tolerable μ (box p) _ (LastRectangle.reads_firstAdd p)).mono
      (hleft (by omega) (by omega))
  · exact (reads_tolerable μ (box p) _ (LastRectangle.reads_last ..)).mono
      (hright (by omega) (by omega))
  exact hu.mono (hright (by omega) le_rfl)

theorem expose_iff (hp : p.Sized) (he : Reads (strips p) E)
    (hl : t₀ ≤ p.bottom) (hu : top p ≤ 0) (y : ReportMarks.Data) :
    (Reports.expose t₀ (box p) y).2 ∈ E ↔ y.2 ∈ E := by
  refine he.splice_iff ?_ 0 y.2
  intro x hx
  obtain ⟨_,_,_,_,h₁,_,_,_⟩ := hp.times
  have h₂ : p.bottom < p.f.l := by have := hp.times; omega
  have h₃ : p.f.r < top p := by unfold top; have := hp.times; omega
  refine ⟨?_,hx.2⟩
  rcases hx.1 with ⟨ha,hb⟩|⟨ha,hb⟩
  · exact ⟨hl.trans_lt ha,hb.trans (h₁.le.trans (h₃.le.trans hu))⟩
  exact ⟨(hl.trans (h₂.le.trans h₁.le)).trans_lt ha,hb.trans hu⟩

theorem strips_subset (hp : p.Sized) (ht : p.f.g.T = 2^i)
    (hz : z ∈ p.f.g.cell p.f.c) (ha : Δ*p.f.g.T ≤ 2*p.f.a) :
    strips p ⊆ away (layer z) Δ 3 i := by
  intro x hx
  have hs := abs_le.mp (hp.good.grid.s_le hz)
  have hs' := abs_le.mp (hp.good.grid.s_le_T hz)
  unfold Grid.s at hs hs'
  have h₀ := hp.good.margin
  have hh : 2*p.f.a ≤ |layer x-layer z| ∧ |layer x-layer z| ≤ 3*p.f.g.T := by
    rw [le_abs,abs_le]
    rcases hx.1 with ⟨hb,hl⟩|⟨hr,hu⟩
    · unfold Plan.bottom Grid.bottom at hb
      unfold Frame.l at hl
      omega
    unfold Frame.r at hr
    unfold top Grid.top at hu
    omega
  change |(layer x:ℝ)-layer z| ∈ Icc _ _
  rw [← show (p.f.g.T:ℝ) = 2^i by exact_mod_cast ht]
  exact ⟨ha.trans (by exact_mod_cast hh.1),by exact_mod_cast hh.2⟩

end LPP.PrefixFrequency
