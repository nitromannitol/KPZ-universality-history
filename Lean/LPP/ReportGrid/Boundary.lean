module

public import LPP.ReportGrid.Partition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Top, bottom and lateral faces of the closed observation box -/

@[expose] public section
noncomputable section
open Set

namespace LPP.ReportGrid.Grid

variable {g : Grid} {c : Cell} {z z' : Site}

def lowerFace (g : Grid) (c : Cell) : Set Site :=
  {z | layer z = g.bottom c ∧ |g.X c z| ≤ g.D}

def upperFace (g : Grid) (c : Cell) : Set Site :=
  {z | layer z = g.top c ∧ |g.X c z| ≤ g.D}

def lateral (g : Grid) (c : Cell) : Set Site :=
  {z | z ∈ g.closedBox c ∧ g.D-2/g.W < |g.X c z|}

theorem Valid.closed_eq_union (hg : g.Valid) (c : Cell) :
    g.closedBox c = g.lowerFace c ∪ g.box c := by
  have ht : g.bottom c < g.top c := by
    have := hg.time
    unfold bottom top
    omega
  ext z
  constructor
  · rintro ⟨hz,hz',hx⟩
    rcases hz.eq_or_lt with h|h
    · exact Or.inl ⟨h.symm,hx⟩
    · exact Or.inr ⟨h,hz',hx⟩
  · rintro (⟨hz,hx⟩|h)
    · exact ⟨hz.ge,hz.le.trans ht.le,hx⟩
    · exact g.box_closed c h

theorem Valid.upper_subset (hg : g.Valid) (c : Cell) : g.upperFace c ⊆ g.box c := by
  rintro z ⟨ht,hx⟩
  have := hg.time
  refine ⟨?_,ht.le,hx⟩
  rw [ht,top,bottom]
  omega

theorem lower_disjoint (g : Grid) (c : Cell) : Disjoint (g.lowerFace c) (g.box c) := by
  rw [Set.disjoint_left]
  exact fun _ hz hz' => hz'.1.ne hz.1.symm

/-- The step bound includes the option with a modified transition. -/
theorem Valid.X_step (hg : g.Valid) (hv : |g.v| ≤ 1) (c : Cell)
    (ht : layer z' = layer z+1) (hx : |z'.1-z.1| ≤ 1) :
    |g.X c z'-g.X c z| ≤ 2/g.W := by
  have hj : |(z'.1:ℝ)-z.1| ≤ 1 := by exact_mod_cast hx
  have he : g.X c z'-g.X c z = ((z'.1:ℝ)-z.1-g.v)/g.W := by
    rw [X,X,s,s,ht]
    push_cast
    ring
  rw [he,abs_div,abs_of_pos hg.W_pos]
  exact div_le_div_of_nonneg_right
    ((abs_sub ..).trans (by linarith only [hj,hv])) hg.W_pos.le


theorem Valid.first_contact (hg : g.Valid) (hv : |g.v| ≤ 1)
    (ht : layer z' = layer z+1) (hx : |z'.1-z.1| ≤ 1)
    (hz : z ∉ g.closedBox c) (hz' : z' ∈ g.closedBox c) :
    z' ∈ g.lowerFace c ∨ z' ∈ g.lateral c := by
  by_cases he : layer z' = g.bottom c
  · exact Or.inl ⟨he,hz'.2.2⟩
  have h₀ := hz'.1
  have h₁ := hz'.2.1
  have h₂ : g.D < |g.X c z| :=
    lt_of_not_ge (fun h => hz ⟨by omega,by omega,h⟩)
  have h₃ := hg.X_step hv c ht hx
  rw [abs_sub_comm] at h₃
  exact Or.inr ⟨hz',by linarith only [h₂,(abs_sub_abs_le_abs_sub ..).trans h₃]⟩

theorem Valid.last_contact (hg : g.Valid) (hv : |g.v| ≤ 1)
    (ht : layer z' = layer z+1) (hx : |z'.1-z.1| ≤ 1)
    (hz : z ∈ g.closedBox c) (hz' : z' ∉ g.closedBox c) :
    z ∈ g.upperFace c ∨ z ∈ g.lateral c := by
  by_cases he : layer z = g.top c
  · exact Or.inl ⟨he,hz.2.2⟩
  have h₀ := hz.1
  have h₁ := hz.2.1
  have h₂ : g.D < |g.X c z'| :=
    lt_of_not_ge (fun h => hz' ⟨by omega,by omega,h⟩)
  have h₃ := hg.X_step hv c ht hx
  exact Or.inr ⟨hz,by linarith only [h₂,(abs_sub_abs_le_abs_sub ..).trans h₃]⟩

end LPP.ReportGrid.Grid

