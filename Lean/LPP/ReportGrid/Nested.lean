module

public import LPP.ReportGrid.Refine
public import LPP.ReportGrid.Box
public import LPP.Layer.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Descendant boxes, including their bottom face, lie inside the parent -/

@[expose] public section
noncomputable section
open Set

namespace LPP.ReportGrid.Grid

variable {g p q : Grid} {c : Cell} {z : Site}

def intercept (g : Grid) (c : Cell) : ℝ := (g.jc c:ℝ)-g.v*g.tc c

theorem X_eq (g : Grid) (c : Cell) (z : Site) :
    g.X c z = Layer.x g.v (g.intercept c) g.W z := by
  unfold X s Layer.x intercept
  push_cast
  ring

theorem closed_eq (g : Grid) (c : Cell) :
    g.closedBox c = {z | Layer.inWindow g.v (g.intercept c) g.W g.D
      (g.bottom c) (4*g.T) z} := by
  ext z
  rw [← g.top_bottom c]
  simp only [closedBox,Layer.inWindow,mem_ofPred_eq,X_eq,
    show g.bottom c + (g.top c-g.bottom c) = g.top c by ring]

theorem Valid.closed_finite (hg : g.Valid) (c : Cell) : (g.closedBox c).Finite := by
  rw [g.closed_eq]
  refine (Layer.window g.v (g.intercept c) g.W g.D
    (g.bottom c) (4*g.T)).finite_toSet.subset ?_
  exact fun _ hz => (Layer.mem_window hg.W_pos).mpr hz

theorem Valid.box_finite (hg : g.Valid) (c : Cell) : (g.box c).Finite :=
  (hg.closed_finite c).subset (g.box_closed c)

namespace Nested

theorem center_mem (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid) (c : Cell) :
    g.center c ∈ p.cell (g.ancestor p c) :=
  hn.toRefines.cell_subset hg hp _ (hg.center_mem _)

theorem time_inner (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid) (c : Cell) :
    p.bottom (g.ancestor p c) < g.bottom c ∧ g.top c < p.top (g.ancestor p c) := by
  have hl := abs_le.mp (hp.s_le_T (hn.center_mem hg hp c))
  rw [s,g.center_layer] at hl
  have h := hn.short
  have ht := hp.time
  unfold top bottom
  omega

theorem closed_subset (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid) (c : Cell) :
    g.closedBox c ⊆ p.box (g.ancestor p c) := by
  intro z hz
  obtain ⟨ha,hb,hx⟩ := hz
  obtain ⟨hl,hu⟩ := hn.time_inner hg hp c
  refine ⟨hl.trans_le ha,hb.trans hu.le,?_⟩
  let d := g.ancestor p c
  have hmid := hp.half_radius (hn.center_mem hg hp c)
  have he : p.X d z*p.W = p.X d (g.center c)*p.W + g.X c z*g.W := by
    simp only [X,s,g.center_layer,g.center_fst,div_mul_cancel₀ _ hp.W_pos.ne',
      div_mul_cancel₀ _ hg.W_pos.ne',Int.cast_sub,hn.velocity]
    ring
  apply le_of_mul_le_mul_right _ hp.W_pos
  rw [← abs_of_pos hp.W_pos,← abs_mul]
  change |p.X d z*p.W| ≤ _
  rw [he,abs_of_pos hp.W_pos]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul,abs_of_pos hp.W_pos,abs_of_pos hg.W_pos]
  have hb₀ : |p.X d (g.center c)| ≤ p.D/2 := by
    unfold d
    linarith only [hmid]
  linarith only [mul_le_mul_of_nonneg_right hb₀ hp.W_pos.le,
    mul_le_mul_of_nonneg_right hx hg.W_pos.le,hn.small,mul_pos hp.radius_pos hp.W_pos]

theorem box_subset (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid) (c : Cell) :
    g.box c ⊆ p.box (g.ancestor p c) :=
  (g.box_closed c).trans (hn.closed_subset hg hp c)

theorem box_locate (hn : g.Nested p) (hg : g.Valid) (hp : p.Valid) (z : Site) :
    g.box (g.locate z) ⊆ p.box (p.locate z) := by
  rw [← hn.toRefines.locate hg hp z]
  exact hn.box_subset hg hp _

theorem trans (h₁ : g.Nested p) (h₂ : p.Nested q) (hg : g.Valid) : g.Nested q := by
  refine ⟨h₁.toRefines.trans h₂.toRefines,?_,?_⟩
  · linarith only [h₁.short,h₂.short,hg.time]
  · linarith only [h₁.small,h₂.small,mul_pos hg.radius_pos hg.W_pos]

end Nested
end LPP.ReportGrid.Grid
