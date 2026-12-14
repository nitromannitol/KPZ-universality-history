module

public import LPP.Finer.Basic
import Mathlib.Tactic.Linarith

/-! # Comparing the selected unchanged suffix with a continuation through the center -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer
open BlockDensity BoundaryData ReportGrid InnerBox ReportMarks
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {z y : Data} {f : Frame} {s t t₀ i : ℤ} {π : Trace}
    {B P₀ ZY : ℝ} {k : ℕ} {p : Site}

theorem Source.bridge (hs : Source μ z t₀ k f B) (hg : f.Good) (he : Refill f z y)
    (hp : f.exit p) :
    ∃ q : Site, layer q = f.g.top f.c ∧ Window f.g f.c q ∧
      ∃ π : Trace, Connects none p q π ∧ -f.C₀-2*f.C₁ ≤
        f.score μ none y.2 (layer p) (layer q) π := by
  obtain ⟨a,ha,hx⟩ := hg.near f.r 0
  obtain ⟨q,hq,hy⟩ := hg.near (f.g.top f.c) 0
  rw [sub_zero] at hx hy
  have hl := hg.times.1.trans (hg.times.2.1.trans
    (hg.times.2.2.1.trans hg.times.2.2.2.1))
  have hm : f.m ≤ (layer q:ℝ)-layer a := by
    refine hg.gap.trans ?_
    exact_mod_cast (show f.a ≤ layer q-layer a by
      have := hg.margin
      have := hg.short
      have := hg.grid.T_eq
      rw [hq,ha,Frame.r,Grid.top]
      omega)
  obtain ⟨τ,hτ,_,hτ'⟩ := hs.inner.from_exit hg he.filling hp ha (hx.trans one_le_two)
  obtain ⟨σ,hσ,h₁,h₂,hσ'⟩ := hs.regular.lower a q (hl.le.trans_eq ha.symm)
    hq.le hm (hx.trans one_le_two) (hy.trans one_le_two)
  have hσ₀ : Connects none a q σ :=
    ⟨Int.cast_le.mp (sub_nonneg.mp (hg.time.le.trans hm) : (layer a:ℝ) ≤ layer q),hσ,h₁,h₂⟩
  have hq' : Window f.g f.c q :=
    ⟨(hl.le.trans_eq ha.symm).trans hσ₀.time,hq.le,
      hy.trans (by linarith only [hg.twenty,hg.wide])⟩
  refine ⟨q,hq,hq',_,hτ.splice hσ₀,?_⟩
  have hσ'' : -f.C₁ ≤ f.score μ none y.2 (layer a) (layer q) σ := by
    rw [← he.late hg (hg.times.2.2.2.1.le.trans_eq ha.symm)]
    exact hσ'
  rw [Frame.score,Walk.energy_splice _ _ _ _ _ _ hτ.time hσ₀.time (hτ.last.trans h₁.symm)]
  unfold Frame.score at hτ' hσ''
  linarith only [hτ',hσ'']


theorem Source.lower (hs : Source μ z t₀ k f B) (hg : f.Good) (he : Refill f z y)
    (ht : f.g.top f.c ≤ 0) (hi : i = 0 ∨ i = k)
    (hp : f.exit (vertex π s)) (hq : vertex π t ∈ f.g.closedBox f.c)
    (hts : s ≤ t) (hπ : Tight μ none y t₀ s 0 π) (hstop : π 0 = i)
    (ht₀ : t₀ ≤ s) (hA : 0 < f.A)
    (hu : ∀ j ∈ Ioc s 0, vertex π j ∉ f.small) :
    -f.C₀-2*f.C₁-2*B ≤ f.score μ none z.2 s t π := by
  obtain ⟨P₀,ZY,h⟩ := hs.bounds i hi
  have hb := hq.2.1
  rw [Walk.layer_vertex] at hb
  have ht' := hb.trans ht
  have ht'' := hts.trans ht'
  obtain ⟨q,hq₁,hq₂,τ,hτ,heτ⟩ := hs.bridge hg he hp
  obtain ⟨σ,hσ,heσ⟩ := h.reaches q hq₂
  have h₁ := (hτ.splice hσ).energy_le μ y f.d f.b hA (by simpa only [Walk.layer_vertex] using ht₀)
  have h₂ := hπ.energy_eq ht'' f.d f.b f.A
  have h₃ : Connects none (vertex π t) (site i 0) π :=
    ⟨by simpa using ht',by simpa using hπ.1.sub hts le_rfl,
      by simp,by rw [layer_site]; exact hstop⟩
  have h₄ := h.continuations _ (window_of_closed hq) π h₃
  rw [Walk.energy_splice _ _ _ _ _ _ hτ.time hσ.time (hτ.last.trans hσ.first.symm)] at h₁
  have h₅ := he.late (μ:=μ) (t:=layer (site i 0)) (π:=σ) hg
    (hg.times.2.2.2.1.le.trans (hg.times.2.2.2.2.trans_eq hq₁.symm))
  unfold Frame.score at h₅ heτ ⊢
  rw [← h₅,Walk.layer_vertex,layer_site] at h₁
  unfold R at h₄ heσ
  rw [Walk.layer_vertex,layer_site] at h₄
  rw [Walk.layer_vertex] at heτ
  rw [layer_site] at heσ
  have hw := he.score (μ:=μ) hu
  unfold Frame.score at hw
  rw [← hw,Walk.energy_add _ _ _ _ _ _ π hts ht',show vertex π 0 = site i 0 by rw [vertex,hstop]] at h₂
  linarith only [h₁,h₂,h₄,heτ,heσ]

theorem Source.part (hs : Source μ z t₀ k f B) (hg : f.Good) (he : Refill f z y)
    (ht : f.g.top f.c ≤ 0) (hi : i = 0 ∨ i = k)
    (hp : f.exit (vertex π s)) (hq : vertex π t ∈ f.g.closedBox f.c)
    (hts : s ≤ t) (hπ : Tight μ none y t₀ s 0 π) (hstop : π 0 = i)
    (ht₀ : t₀ ≤ s) (hA : 0 < f.A)
    (hu : ∀ j ∈ Ioc s 0, vertex π j ∉ f.small) :
    Within f.X s t (radius f B) π := by
  have h₁ := hs.lower hg he ht hi hp hq hts hπ hstop ht₀ hA hu
  have h₂ := (hg.exit_mem hp).1
  have h₃ := hq.2.1
  rw [Walk.layer_vertex] at h₂ h₃
  intro j hj
  have he' := hs.regular.upper s t h₂ hts h₃ π (hπ.1.sub le_rfl (h₃.trans ht))
    j hj s (left_mem_Icc.mpr hts)
  have hd := abs_sub_abs_le_abs_sub (f.X (vertex π j)) (f.X (vertex π s))
  unfold Frame.score at h₁
  rw [radius,← sub_le_iff_le_add',le_div_iff₀ hg.rate]
  linarith only [h₁,he',mul_le_mul_of_nonneg_left hd hg.rate.le,
    mul_le_mul_of_nonneg_left hp.2.1 hg.rate.le,mul_le_mul_of_nonneg_left hp.2.1 hg.tilt.1]

/-- Any chosen path passing through the smaller rectangle stays in
the required moving window until it hits the upper face. -/
theorem Source.above (hs : Source μ z t₀ k f B) (hg : f.Good) (he : Refill f z y)
    (ht : f.g.top f.c ≤ 0) (hi : i = 0 ∨ i = k)
    (hp : vertex π s ∈ f.small) (hπ : Tight μ none y t₀ s 0 π) (hstop : π 0 = i)
    (ht₀ : t₀ ≤ s) (hA : 0 < f.A) (hD : radius f B ≤ f.g.D-1) :
    Within f.X f.hi (f.g.top f.c) (radius f B) π := by
  obtain ⟨a,⟨ha,ha'⟩,hex,hh⟩ := last_exit hg hπ.1 ht hp
  obtain ⟨b,hb,hq,hb'⟩ := last_box hg (hπ.1.sub ha le_rfl) ht hex
  have hw := hs.part hg he ht hi hex hq hb.1 (hπ.sub ha le_rfl) hstop (ht₀.trans ha) hA hh
  have h₁ := hex.1.2
  rw [Walk.layer_vertex] at h₁
  exact hw.sub h₁ (le_of_not_gt fun h => (hb' h).not_ge
    ((hw b (right_mem_Icc.mpr hb.1)).trans hD))

end LPP.Finer

