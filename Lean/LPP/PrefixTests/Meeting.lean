module

public import LPP.PrefixTests.Cuts
public import LPP.InnerBox.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The ordinary reference paths first meet in the parent cell -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PrefixTests
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open scoped Classical

open RewardTrial

open BoundaryData Walk ReportMarks

variable {μ : Measure ℝ} {z : Data} {t₀ : ℤ} {P₀ C D σ δ : ℝ}
    {p : Plan} {π τ : Trace} {η : ArrayEnv} {w : Cuts} {X : Site → ℝ}

theorem endpoints (h : p.Ready μ none z t₀ P₀) (i : Bool) :
    let π := p.paths μ none t₀ z i
    Within p.f.X p.f.l p.f.r p.f.g.D π ∧ p.Window 0 (vertex π p.f.l) ∧
      p.Window (p.side i) (vertex π p.f.r) := by
  intro π
  have hg := h.tested.size
  obtain ⟨_,_,_,h₃,_,h₅,h₆,-⟩ := hg.times
  obtain ⟨hπ,he⟩ := p.paths_spec μ none t₀ z i
  have hw : p.cut p.s₁ (p.side i) (π p.s₁) := by
    unfold π
    rw [he]
    exact hg.ref_mem i
  obtain ⟨-,-,hd⟩ := h.last hπ hw
  obtain ⟨u,-,hs,ht⟩ := h.input.force_side h.tested h.links h.opposite hπ hw
  exact ⟨hd.sub h₃.le (h₅.le.trans h₆.le),
    hg.tube_window (hs.2.2.2 _ ⟨h₃.le,le_rfl⟩),
    hg.tube_window (ht.2.2.2 _ ⟨le_rfl,h₅.le⟩)⟩

theorem ref_windows (hp : p.Sized) (h : p.Ready μ none z t₀ P₀) :
    Windows p.f.X hp.good.cuts p.z₀ (2*p.α)
      (p.paths μ none t₀ z false) (p.paths μ none t₀ z true) := by
  obtain ⟨-,ha,hb⟩ := endpoints h false
  obtain ⟨-,hc,hd⟩ := endpoints h true
  constructor
  · simpa only [Frame.Good.cuts,Plan.Window,sub_zero] using ha
  · simpa only [Frame.Good.cuts,Plan.Window,sub_zero] using hc
  · simpa only [Frame.Good.cuts,Plan.Window,Plan.side,Bool.false_eq_true,↓reduceIte,sub_neg_eq_add] using hb
  exact hd

theorem point_mem (hp : p.Sized) (h : p.Ready μ none z t₀ P₀)
    (hu : Plan.Unique μ none z t₀) (ht : p.s₁ ≤ 0)
    (ha : Auxiliary p.f.X hp.good.cuts C p.z₀ η)
    (he : Agrees p.f.X p.f.l p.f.r p.f.g.D η z.2)
    (hC : 1 ≤ C) (hΛ : 10*(C+1) ≤ (p.f.g.Λ:ℝ))
    (hδ : p.z₀ ∈ Ioo (0:ℝ) (1/4)) (hσ : 2*p.α < p.z₀/8) :
    p.point μ t₀ z ∈ p.f.g.cell p.f.c := by
  have hf := hp.good
  have hr := p.paths_spec μ none t₀ z
  obtain ⟨_,_,_,h₃,h₄,h₅,h₆,-⟩ := hp.times
  have hl := h.input.before.le.trans hf.times.1.le
  have hx := h₅.le.trans h₆.le
  have hD : C ≤ p.f.g.D := by linarith only [hf.grid.radius,hf.grid.Λ_two,hΛ]
  obtain ⟨hw,h₁,h₂⟩ := cuts ha he hD hl (hx.trans ht) ((hr false).1.sub hl hx)
    ((hr true).1.sub hl hx) hu hδ hσ (endpoints h false).1 (endpoints h true).1
    (ref_windows hp h)
  have h₇ : p.f.l < hf.cuts.u := hf.cuts.lu
  have h₈ : hf.cuts.v < p.f.r := hf.cuts.vr
  obtain ⟨t,⟨hlt,hut⟩,hm⟩ := crossing (w:=hf.cuts) hr hu ht (hl.trans h₇.le) h₆.le h₁ h₂
  have hs : t ∈ Icc p.s₀ p.t₃ := ⟨by omega,by omega⟩
  rw [(Plan.point_iff (by rwa [layer_vertex] : layer (vertex (p.paths μ none t₀ z false) t) ∈
    Icc p.s₀ p.t₃)).mpr hm]
  apply hf.grid.interior
  · have := hf.margin
    simp only [Frame.Good.cuts,Frame.l,Frame.r] at hlt hut
    rw [Grid.s,layer_vertex,abs_lt]
    omega
  have ht' : t ∈ Icc p.f.l p.f.r := ⟨by omega,by omega⟩
  have hd : (2+2* |p.f.g.v-p.f.g.vn| * p.f.g.T)/p.f.g.W ≤ 3 :=
    (div_le_iff₀ hf.grid.W_pos).mpr (by linarith only [hf.grid.drift,hf.width])
  exact (hw t ht').trans (by linarith only [hd,hΛ,hC])

end LPP.PrefixTests
