module

public import LPP.InnerBox.Optimize
public import LPP.ReportGrid.Cell
import Mathlib.Tactic.Linarith

/-! # Additivity on the inner interval forces a meeting in the cell -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox
open BlockDensity BoundaryData ReportMarks ReportGrid
open Walk (Trace vertex)

variable {X : Site → ℝ} {t₀ : ℤ} {D C δ σ : ℝ} {ξ : ArrayEnv} {π : Trace}
  {z : Data} {w : Cuts} {k : ℕ}

theorem chosen_agree {s t i j : ℤ} (hl : t₀ ≤ s) (hs : s ≤ t) (ht : t ≤ 0)
    (he : chosen t₀ i z t = chosen t₀ j z t) : chosen t₀ i z s = chosen t₀ j z s :=
  le_antisymm (chosen_le (chosen_tight 0 z j hl ht) hl hs ht he.le)
    (chosen_le (chosen_tight 0 z i hl ht) hl hs ht he.ge)

theorem meeting_of_cut {s t : ℤ} (hl : t₀ ≤ s) (ht : s < t) (hu : t ≤ 0)
    (he : chosen t₀ 0 z s = chosen t₀ k z s)
    (hne : chosen t₀ 0 z t ≠ chosen t₀ k z t) :
    ∃ r ∈ Ico s t, meeting t₀ k (vertex (chosen t₀ 0 z) r) z := by
  let F := (Finset.Ico s t).filter fun r => chosen t₀ 0 z r = chosen t₀ k z r
  have hn : F.Nonempty := ⟨s,Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨le_rfl,ht⟩,he⟩⟩
  let r := F.max' hn
  have hm : r ∈ F := F.max'_mem hn
  obtain ⟨hr,he'⟩ := Finset.mem_filter.mp hm
  obtain ⟨ha,hb⟩ := Finset.mem_Ico.mp hr
  refine ⟨r,⟨ha,hb⟩,?_⟩
  rw [meeting,Walk.layer_vertex,Walk.fst_vertex]
  refine ⟨hl.trans ha,hb.le.trans hu,rfl,he'.symm,?_⟩
  intro u h h'
  rcases lt_or_ge u t with h₁|h₁
  · exact h.1.not_ge (F.le_max' u (Finset.mem_filter.mpr
      ⟨Finset.mem_Ico.mpr ⟨ha.trans h.1.le,h₁⟩,h'⟩))
  exact hne (chosen_agree (hl.trans ht.le) h₁ h.2 h')


theorem Auxiliary.tight_bounds {μ : Measure ℝ} (h : Auxiliary X w C δ ξ)
    (he : Agrees X w.l w.r D ξ z.2) (hD : C ≤ D) (hl : t₀ ≤ w.l)
    (hπ : Tight μ none z t₀ w.l w.r π) (hm : Within X w.l w.r D π)
    (hx : |X (vertex π w.l)| ≤ 1)
    (hy : |X (vertex π w.r)| ≤ 1) :
    Within X w.l w.r C π ∧
    |X (vertex π w.u)-X (vertex π w.l)| < δ/4 ∧
    |X (vertex π w.v)-X (vertex π w.r)| < δ/4 := by
  have hs := w.lu.le
  have ht := w.vr.le
  have hu := w.uv.le
  obtain ⟨a,ha,hgeo,_⟩ := h.full.attains he hD hl (hs.trans (hu.trans ht))
    hπ hm hx hy
  have hb := h.full _ _ (Walk.layer_vertex ..) (Walk.layer_vertex ..) hx hy a hgeo
  have hc := h.short _ _ (Walk.layer_vertex ..) (Walk.layer_vertex ..) hx hy a hgeo
  refine ⟨fun _ hu' => hb _ (Walk.visit a ha hu'),?_,?_⟩
  · exact hc _ _ (Walk.visit a ha ⟨hs,hu.trans ht⟩) a.visits_start
      (Or.inl (by simp [hs]))
  · exact hc _ _ (Walk.visit a ha ⟨hs.trans hu,ht⟩) a.visits_end
      (Or.inr (by simp [ht]))

theorem Auxiliary.path_bounds (h : Auxiliary X w C δ ξ)
    (he : Agrees X w.l w.r D ξ z.2) (hD : C ≤ D) (hl : t₀ ≤ w.l) (hr : w.r ≤ 0)
    {i : ℤ} (hm : Within X w.l w.r D (chosen t₀ i z))
    (hx : |X (vertex (chosen t₀ i z) w.l)| ≤ 1)
    (hy : |X (vertex (chosen t₀ i z) w.r)| ≤ 1) :
    Within X w.l w.r C (chosen t₀ i z) ∧
    |X (vertex (chosen t₀ i z) w.u)-X (vertex (chosen t₀ i z) w.l)| < δ/4 ∧
    |X (vertex (chosen t₀ i z) w.v)-X (vertex (chosen t₀ i z) w.r)| < δ/4 := by
  exact h.tight_bounds he hD hl (chosen_tight 0 z i hl hr) hm hx hy

/-- The two endpoint windows required at the beginning and end of I. -/
structure Windows (X : Site → ℝ) (w : Cuts) (δ σ : ℝ) (π τ : Trace) : Prop where
  first : |X (vertex π w.l)| ≤ σ
  second : |X (vertex τ w.l)| ≤ σ
  left : |X (vertex π w.r)+δ| ≤ σ
  right : |X (vertex τ w.r)-δ| ≤ σ


theorem Auxiliary.bounds_two {μ : Measure ℝ} {τ : Trace} (h : Auxiliary X w C δ ξ)
    (he : Agrees X w.l w.r D ξ z.2) (hD : C ≤ D) (hl : t₀ ≤ w.l)
    (hπ : Tight μ none z t₀ w.l w.r π) (hτ : Tight μ none z t₀ w.l w.r τ)
    (hδ : δ ∈ Ioo (0:ℝ) (1/4)) (hσ : σ < δ/8)
    (h₁ : Within X w.l w.r D π) (h₂ : Within X w.l w.r D τ)
    (hw : Windows X w δ σ π τ) :
    Within X w.l w.r C π ∧ |X (vertex π w.u)| ≤ 3*δ ∧ |X (vertex τ w.u)| ≤ 3*δ ∧
    |X (vertex π w.v)| ≤ 3*δ ∧ |X (vertex τ w.v)| ≤ 3*δ ∧ π w.v ≠ τ w.v := by
  have hs : σ ≤ 1 := by linarith only [hσ,hδ.2]
  obtain ⟨ha,hb⟩ := abs_le.mp hw.left
  obtain ⟨hc,hh⟩ := abs_le.mp hw.right
  obtain ⟨hm,h₃,h₄⟩ := h.tight_bounds he hD hl hπ h₁ (hw.first.trans hs)
    (abs_le.mpr (by constructor <;> linarith only [ha,hb,hδ.2,hδ.1,hσ]))
  obtain ⟨_,h₅,h₆⟩ := h.tight_bounds he hD hl hτ h₂ (hw.second.trans hs)
    (abs_le.mpr (by constructor <;> linarith only [hc,hh,hδ.2,hδ.1,hσ]))
  have hu : |X (vertex π w.u)| ≤ 3*δ := by
    obtain ⟨h₇,h₈⟩ := abs_lt.mp h₃
    obtain ⟨hx,hy⟩ := abs_le.mp hw.first
    exact abs_le.mpr (by constructor <;> linarith only [h₇,h₈,hx,hy,hσ,hδ.1])
  have hv : |X (vertex τ w.u)| ≤ 3*δ := by
    obtain ⟨h₇,h₈⟩ := abs_lt.mp h₅
    obtain ⟨hx,hy⟩ := abs_le.mp hw.second
    exact abs_le.mpr (by constructor <;> linarith only [h₇,h₈,hx,hy,hσ,hδ.1])
  obtain ⟨h₇,h₈⟩ := abs_lt.mp h₄
  obtain ⟨h₉,h₁₀⟩ := abs_lt.mp h₆
  have hx : |X (vertex π w.v)| ≤ 3*δ :=
    abs_le.mpr (by constructor <;> linarith only [h₇,h₈,ha,hb,hσ,hδ.1])
  have hy : |X (vertex τ w.v)| ≤ 3*δ :=
    abs_le.mpr (by constructor <;> linarith only [h₉,h₁₀,hc,hh,hσ,hδ.1])

  have hn : π w.v ≠ τ w.v := by
    intro hne
    have heq : vertex π w.v = vertex τ w.v := by
      rw [vertex,vertex,hne]
    rw [heq] at h₈
    linarith only [h₈,h₉,hb,hc,hσ,hδ.1]
  exact ⟨hm,hu,hv,hx,hy,hn⟩

theorem Auxiliary.force (h : Auxiliary X w C δ ξ)
    (he : Agrees X w.l w.r D ξ z.2) (hD : C ≤ D) (hl : t₀ ≤ w.l) (hr : w.r ≤ 0)
    (hδ : δ ∈ Ioo (0:ℝ) (1/4)) (hσ : σ < δ/8)
    (h₁ : Within X w.l w.r D (chosen t₀ 0 z)) (h₂ : Within X w.l w.r D (chosen t₀ k z))
    (hw : Windows X w δ σ (chosen t₀ 0 z) (chosen t₀ k z)) :
    ∃ a : Site, meeting t₀ k a z ∧ layer a ∈ Ico w.u w.v ∧ |X a| ≤ C := by
  have hd : 3*δ ≤ 1 := by linarith only [hδ.2]
  obtain ⟨hm,hu,hv,hx,hy,hn⟩ := h.bounds_two he hD hl (chosen_tight 0 z 0 hl hr)
    (chosen_tight 0 z k hl hr) hδ hσ h₁ h₂ hw
  have he' := he.sub w.lu.le w.vr.le
  have hp := hl.trans w.lu.le
  have hq := w.vr.le.trans hr
  have hm₁ := h₁.sub w.lu.le w.vr.le
  have hm₂ := h₂.sub w.lu.le w.vr.le
  have heq := le_antisymm
    (h.inner.origin_le he' hD hp w.uv.le hq h.add h.reach hd hm₁ hm₂ hu hv hx hy)
    (h.inner.origin_le he' hD hp w.uv.le hq h.add h.reach hd hm₂ hm₁ hv hu hy hx)
  obtain ⟨r,hrt,hmt⟩ := meeting_of_cut hp w.uv hq heq hn
  exact ⟨_,hmt,by rwa [Walk.layer_vertex],
    hm r ⟨w.lu.le.trans hrt.1,hrt.2.le.trans w.vr.le⟩⟩

theorem Auxiliary.force_cell {g : Grid} {c : Cell} (hg : g.Valid)
    (h : Auxiliary (g.X c) w C δ ξ)
    (he : Agrees (g.X c) w.l w.r D ξ z.2) (hD : C ≤ D) (hl : t₀ ≤ w.l) (hr : w.r ≤ 0)
    (hδ : δ ∈ Ioo (0:ℝ) (1/4)) (hσ : σ < δ/8)
    (h₁ : Within (g.X c) w.l w.r D (chosen t₀ 0 z))
    (h₂ : Within (g.X c) w.l w.r D (chosen t₀ k z))
    (hw : Windows (g.X c) w δ σ (chosen t₀ 0 z) (chosen t₀ k z))
    (hu : g.tc c-g.h/2 < w.u) (hv : w.v ≤ g.tc c+g.h/2)
    (hC : C ≤ (g.Λ:ℝ)/4-(2+2*|g.v-g.vn| * g.T)/g.W) :
    ∃ a ∈ g.cell c, meeting t₀ k a z := by
  obtain ⟨a,ha,⟨h₃,h₄⟩,hx⟩ := h.force he hD hl hr hδ hσ h₁ h₂ hw
  exact ⟨a,hg.interior (by rw [Grid.s,abs_lt]; omega) (hx.trans hC),ha⟩

end LPP.InnerBox

