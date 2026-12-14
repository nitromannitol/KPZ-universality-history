module

public import LPP.ReportGrid.Cell
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Ancestor labels for the half-open partitions -/

@[expose] public section
noncomputable section
open Set

namespace LPP.ReportGrid.Grid

variable {g p q : Grid} {z : Site} {c : Cell}

theorem Valid.center_mem (hg : g.Valid) (c : Cell) : g.center c ∈ g.cell c := by
  have ht : 0 < g.h/2 := by have h := hg.h_even; have hp := hg.h_pos; omega
  have hb : (2:ℝ) ≤ g.span := by
    exact_mod_cast ((show (2:ℤ) ≤ g.Λ from hg.mesh).trans
      (le_mul_of_one_le_right ((by decide : (0:ℤ) ≤ 2).trans hg.mesh)
        (show 1 ≤ g.a from g.a_pos)))
  have hx : |g.transverse (g.center c)-g.axis c| ≤ 1/2 := by
    rw [transverse,center_layer,center_fst,sub_sub,axis]
    exact g.error c
  rw [hg.cell_centered,s,center_layer,sub_self]
  obtain ⟨hl,hu⟩ := abs_le.mp hx
  exact ⟨⟨by omega,ht⟩,by linarith only [hb,hl],by linarith only [hb,hu]⟩

private theorem upper {d D : ℤ} (hd : 0 < d) (hD : 0 < D) (h : d ∣ D) (i : ℤ) :
    (i+1)*d ≤ (i*d/D+1)*D := by
  obtain ⟨k,hk⟩ := h
  have he : (i*d/D+1)*D = ((i*d/D+1)*k)*d := by
    conv_lhs => rhs; rw [hk]
    ring
  have hl := Int.lt_ediv_add_one_mul_self (i*d) hD
  rw [he] at hl ⊢
  exact mul_le_mul_of_nonneg_right (Int.add_one_le_of_lt (lt_of_mul_lt_mul_right hl hd.le)) hd.le

namespace Refines

theorem refl (g : Grid) : g.Refines g := ⟨rfl,rfl,dvd_refl _,dvd_refl _⟩

theorem trans (h₁ : g.Refines p) (h₂ : p.Refines q) : g.Refines q :=
  ⟨h₁.velocity.trans h₂.velocity,h₁.rounded.trans h₂.rounded,
    dvd_trans h₁.time h₂.time,dvd_trans h₁.space h₂.space⟩

theorem cell_subset (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid) (c : Cell) :
    g.cell c ⊆ p.cell (g.ancestor p c) := by
  intro z hz
  obtain ⟨⟨hl,hu⟩,h₁,h₂⟩ := hg.cell_iff.mp hz
  rw [hp.cell_iff]
  simp only [ancestor,transverse,← hr.rounded]
  refine ⟨⟨(Int.ediv_mul_le _ hp.h_pos.ne').trans hl,
    hu.trans_le (upper hg.h_pos hp.h_pos hr.time _)⟩,le_trans ?_ h₁,h₂.trans_le ?_⟩
  · exact_mod_cast Int.ediv_mul_le (c.2*g.span) hp.span_pos.ne'
  · exact_mod_cast upper hg.span_pos hp.span_pos hr.space c.2

theorem locate (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid) (z : Site) :
    g.ancestor p (g.locate z) = p.locate z :=
  (p.mem_cell.mp (hr.cell_subset hg hp _ (g.mem_locate z))).symm

theorem ancestor_eq (hr : g.Refines p) (hg : g.Valid) (hp : p.Valid) (c : Cell) :
    g.ancestor p c = p.locate (g.center c) :=
  (p.mem_cell.mp (hr.cell_subset hg hp _ (hg.center_mem c))).symm

theorem ancestor_trans (h₁ : g.Refines p) (h₂ : p.Refines q)
    (hg : g.Valid) (hp : p.Valid) (hq : q.Valid) (c : Cell) :
    p.ancestor q (g.ancestor p c) = g.ancestor q c := by
  rw [h₁.ancestor_eq hg hp,h₂.locate hp hq,(h₁.trans h₂).ancestor_eq hg hq]

end Refines
end LPP.ReportGrid.Grid
