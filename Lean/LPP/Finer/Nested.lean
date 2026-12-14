module

public import LPP.Finer.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A sufficiently small principal descendant sits inside H⁻ -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer
open ReportGrid InnerBox
open ReportMarks (Data)

variable {f : Frame} {g : Grid} {c : Cell}

theorem descendant (hf : f.Good) (hg : g.Valid) (hv : g.v = f.g.v)
    (hc : g.center c ∈ f.g.cell f.c) (ht : 2*g.T ≤ f.a)
    (hw : g.D*g.W ≤ (f.g.W:ℝ)/2) : g.closedBox c ⊆ f.small := by
  obtain ⟨hl,hx⟩ := hf.grid.cell_bounds hc
  rw [Grid.s,g.center_layer,abs_le] at hl
  have hm : |f.g.X f.c (g.center c)| ≤ (f.g.Λ:ℝ)+1/2 := by
    have hh : (1+|f.g.v-f.g.vn| * f.g.T)/f.g.W ≤ 3/2 :=
      (div_le_iff₀ hf.grid.W_pos).mpr (by linarith only [hf.grid.drift,hf.width])
    linarith only [hh,hx,hf.grid.Λ_two]
  rintro z ⟨ha,hb,hz⟩
  refine ⟨?_,?_⟩
  · rw [mem_Icc,Frame.lo,Frame.hi,Frame.l,Frame.r]
    rw [Grid.bottom] at ha
    rw [Grid.top] at hb
    omega
  have he : f.X z*f.g.W = f.g.X f.c (g.center c)*f.g.W + g.X c z*g.W := by
    simp only [Frame.X,Grid.X,Grid.s,g.center_layer,g.center_fst,div_mul_cancel₀ _ hf.grid.W_pos.ne',
      div_mul_cancel₀ _ hg.W_pos.ne',Int.cast_sub,hv]
    ring
  apply le_of_mul_le_mul_right _ hf.grid.W_pos
  rw [← abs_of_pos hf.grid.W_pos,← abs_mul,he,abs_of_pos hf.grid.W_pos]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul,abs_of_pos hf.grid.W_pos,abs_of_pos hg.W_pos]
  linarith only [mul_le_mul_of_nonneg_right hm hf.grid.W_pos.le,
    mul_le_mul_of_nonneg_right hz hg.W_pos.le,hw]

theorem nested_small (hf : f.Good) (hg : g.Valid) (hn : g.Nested f.g)
    (hc : g.ancestor f.g c = f.c) (ht : 2*g.T ≤ f.a)
    (hw : g.D*g.W ≤ (f.g.W:ℝ)/2) :
    g.box c ⊆ f.small ∧ g.cell c ⊆ f.small := by
  have hm := hn.center_mem hg hf.grid c
  rw [hc] at hm
  have hs := (g.box_closed c).trans (descendant hf hg hn.velocity hm ht hw)
  exact ⟨hs,fun _ hz => hs (hg.cell_box hz)⟩

end LPP.Finer

