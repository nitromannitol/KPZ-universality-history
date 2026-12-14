module

public import LPP.ReportGrid.Nested
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Exact translations from a principal grid to its descendants -/

@[expose] public section
noncomputable section
open Set

namespace LPP.ReportGrid.Grid

variable {g p : Grid} {w : Site}

theorem Valid.tc_odd (hg : g.Valid) (c : Cell) :
    g.tc c = (2*c.1+1)*(g.h/2) := by
  unfold tc
  conv_lhs => lhs; rhs; rw [hg.h_even]
  ring

/-- The station displacement on a principal cell's center layer is integral. -/
theorem Principal.integral (h : g.Principal) (hg : g.Valid) (c : Cell) :
    ∃ k : ℤ, g.vn*(g.tc c:ℝ) = k := by
  obtain ⟨k,hk⟩ := h
  refine ⟨(2*c.1+1)*k,?_⟩
  rw [hg.tc_odd]
  push_cast
  rw [← hk]
  ring

theorem Principal.exact (h : g.Principal) (hg : g.Valid) (c : Cell) :
    (g.jc c:ℝ) = g.vn*g.tc c+((c.2:ℝ)+1/2)*g.span := by
  obtain ⟨k,hk⟩ := h.integral hg c
  obtain ⟨i,hi⟩ := hg.span_even
  let j := k + (2*c.2+1)*i
  have he : g.vn*(g.tc c:ℝ)+((c.2:ℝ)+1/2)*g.span = (j:ℝ) := by
    unfold j
    rw [hk,hi]
    push_cast
    ring
  have ha := g.error c
  rw [he] at ha ⊢
  have hl : -1 < (g.jc c:ℝ)-j := by linarith only [(abs_le.mp ha).1]
  have hu : (g.jc c:ℝ)-j < 1 := by linarith only [(abs_le.mp ha).2]
  have hl' : -1 < g.jc c-j := by exact_mod_cast hl
  have hu' : g.jc c-j < 1 := by exact_mod_cast hu
  exact_mod_cast (show g.jc c = j by omega)

/-- A lattice shift preserving the unrounded partition lines. -/
def Period (g : Grid) (w : Site) : Prop :=
  ∃ i j : ℤ, layer w = i*g.h ∧ g.transverse w = (j:ℝ)*g.span

theorem layer_shift (z w : Site) : layer (z+w) = layer z + layer w := by
  simp only [layer,Prod.fst_add,Prod.snd_add]
  ring

theorem transverse_shift (g : Grid) (z w : Site) :
    g.transverse (z+w) = g.transverse z + g.transverse w := by
  rw [transverse,transverse,transverse,layer_shift,Prod.fst_add]
  push_cast
  ring

theorem Principal.period (h : g.Principal) (hg : g.Valid) (c c' : Cell) :
    g.Period (g.center c'-g.center c) := by
  have ht : layer (g.center c'-g.center c) = g.tc c'-g.tc c := by
    simp [layer,center,site]
    ring
  refine ⟨c'.1-c.1,c'.2-c.2,?_,?_⟩
  · rw [ht,tc,tc]
    ring
  · rw [transverse,ht,Prod.fst_sub,center_fst,center_fst]
    push_cast
    rw [h.exact hg c',h.exact hg c]
    ring

theorem Refines.period (hr : g.Refines p) (hw : p.Period w) : g.Period w := by
  obtain ⟨i,j,hi,hj⟩ := hw
  obtain ⟨a,ha⟩ := hr.time
  obtain ⟨b,hb⟩ := hr.space
  have he : g.transverse w = p.transverse w := by rw [transverse,hr.rounded]; rfl
  refine ⟨i*a,j*b,?_,?_⟩
  · rw [hi,ha]
    ring
  · rw [he,hj,hb]
    push_cast
    ring

theorem Period.coordinates (hw : g.Period w) (hg : g.Valid) :
    layer w = (g.locate w).1*g.h ∧
    g.transverse w = ((g.locate w).2:ℝ)*g.span := by
  obtain ⟨i,j,hi,hj⟩ := hw
  have he : g.locate w = (i,j) := by
    change (⌊(layer w:ℝ)/g.h⌋,⌊g.transverse w/g.span⌋) = (i,j)
    rw [hi,hj,Int.cast_mul,mul_div_cancel_right₀ _ (Int.cast_pos.mpr hg.h_pos : (0:ℝ)<g.h).ne',
      mul_div_cancel_right₀ _ (Int.cast_pos.mpr hg.span_pos : (0:ℝ)<g.span).ne',
      Int.floor_intCast,Int.floor_intCast]
  rw [he]
  exact ⟨hi,hj⟩

theorem Period.locate (hw : g.Period w) (hg : g.Valid) (z : Site) :
    g.locate (z+w) = g.locate z + g.locate w := by
  obtain ⟨hi,hj⟩ := hw.coordinates hg
  change (⌊(layer (z+w):ℝ)/g.h⌋,⌊g.transverse (z+w)/g.span⌋) =
    (⌊(layer z:ℝ)/g.h⌋+(g.locate w).1,⌊g.transverse z/g.span⌋+(g.locate w).2)
  rw [layer_shift,transverse_shift,hi,hj,Int.cast_add,Int.cast_mul,add_div,add_div,
    mul_div_cancel_right₀ _ (Int.cast_pos.mpr hg.h_pos : (0:ℝ)<g.h).ne',
    mul_div_cancel_right₀ _ (Int.cast_pos.mpr hg.span_pos : (0:ℝ)<g.span).ne',
    Int.floor_add_intCast,Int.floor_add_intCast]

theorem Period.tc (hw : g.Period w) (hg : g.Valid) (c : Cell) :
    g.tc (c+g.locate w) = g.tc c+layer w := by
  rw [Grid.tc,Grid.tc,Prod.fst_add,(hw.coordinates hg).1]
  ring

theorem Period.jc (hw : g.Period w) (hg : g.Valid) (c : Cell) :
    g.jc (c+g.locate w) = g.jc c+w.1 := by
  have he := (hw.coordinates hg).2
  unfold transverse at he
  rw [Grid.jc,Grid.jc,hw.tc hg,Prod.snd_add,Int.cast_add,Int.cast_add,
    ← RewardTubes.nearest_add_int]
  congr 1
  linarith only [he]

theorem Period.s (hw : g.Period w) (hg : g.Valid) (c : Cell) (z : Site) :
    g.s (c+g.locate w) (z+w) = g.s c z := by
  rw [Grid.s,Grid.s,layer_shift,hw.tc hg]
  ring

theorem Period.X (hw : g.Period w) (hg : g.Valid) (c : Cell) (z : Site) :
    g.X (c+g.locate w) (z+w) = g.X c z := by
  rw [Grid.X,Grid.X,hw.s hg,hw.jc hg,Prod.fst_add,Int.cast_add,Int.cast_add]
  ring

theorem Period.cell (hw : g.Period w) (hg : g.Valid) (c : Cell) (z : Site) :
    z+w ∈ g.cell (c+g.locate w) ↔ z ∈ g.cell c := by
  rw [mem_cell,mem_cell,hw.locate hg,add_left_inj]

theorem Period.box (hw : g.Period w) (hg : g.Valid) (c : Cell) (z : Site) :
    z+w ∈ g.box (c+g.locate w) ↔ z ∈ g.box c := by
  rw [mem_box,mem_box,hw.s hg,hw.X hg]

theorem Period.closedBox (hw : g.Period w) (hg : g.Valid) (c : Cell) (z : Site) :
    z+w ∈ g.closedBox (c+g.locate w) ↔ z ∈ g.closedBox c := by
  rw [mem_closedBox,mem_closedBox,hw.s hg,hw.X hg]

end LPP.ReportGrid.Grid

