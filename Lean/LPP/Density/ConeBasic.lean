module

public import LPP.Density.HeightGraph
public import LPP.Profile.Marked
public import Mathlib.Data.Int.Interval

/-!
# The finite space-time cone for the marked update, pp. 60–61

A cone includes both marked sites and the ancestry windows of stations
zero and k. Its bottom row is pinned separately. The extra earlier
layers separate that boundary from the support of the perturbation.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density
open Profile

structure Cone where
  s : ℕ
  x : ℤ
  k : ℤ
  R : ℕ

namespace Cone

variable (d : Cone)

def T : ℤ := -(d.s:ℤ) - 2*d.R - 6

def H : ℤ := |d.x| + |d.k| + 4

abbrev Site := {z : ℤ × ℤ // d.T < z.2 ∧ z.2 ≤ 0 ∧ |z.1| ≤ d.H - z.2}

instance : Fintype d.Site := by
  let E := {z : ℤ × ℤ | d.T < z.2 ∧ z.2 ≤ 0 ∧ |z.1| ≤ d.H - z.2}
  have he : E ⊆ Icc (d.T-d.H) (d.H-d.T) ×ˢ Icc d.T 0 := by
    rintro ⟨q,t⟩ ⟨ht,ht',hq⟩
    change d.T < t at ht
    change t ≤ 0 at ht'
    change |q| ≤ d.H-t at hq
    rw [abs_le] at hq
    exact ⟨⟨by dsimp; omega,by dsimp; omega⟩,ht.le,ht'⟩
  exact (((finite_Icc _ _).prod (finite_Icc _ _)).subset he).fintype

theorem T_lt : d.T < -(d.s:ℤ) - 1 := by unfold T; omega

theorem H_pos : 0 < d.H := by
  unfold H
  have hx := abs_nonneg d.x
  have hk := abs_nonneg d.k
  omega

theorem k_le_H : |d.k| ≤ d.H := by
  unfold H
  have hx := abs_nonneg d.x
  omega

theorem mark_bounds : |d.x| ≤ d.H - -(d.s:ℤ) ∧ |d.x+1| ≤ d.H - -(d.s:ℤ) := by
  have hk := abs_nonneg d.k
  have hx := abs_add_le d.x 1
  rw [abs_one] at hx
  unfold H
  omega

def graph : HeightGraph d.Site where
  pos := Subtype.val
  inj := Subtype.val_injective
  i := ⟨(d.x,-(d.s:ℤ)),by have := d.T_lt; dsimp; omega,by dsimp; omega,d.mark_bounds.1⟩
  j := ⟨(d.x+1,-(d.s:ℤ)),by have := d.T_lt; dsimp; omega,by dsimp; omega,d.mark_bounds.2⟩
  ne := by
    intro e
    have h : d.x = d.x + 1 := congrArg (fun u : d.Site => u.val.1) e
    omega
  next := rfl
  same := rfl
  adj u v := |u.val.1 - v.val.1| ≤ 1 ∧ |u.val.2 - v.val.2| ≤ 1
  symm := by
    intro u v e
    rw [abs_sub_comm v.val.1,abs_sub_comm v.val.2]
    exact e
  step := fun _ _ e => ⟨e.1.trans (by decide),e.2⟩

@[simp] theorem graph_pos (u : d.Site) : d.graph.pos u = u.val := rfl
@[simp] theorem graph_time (u : d.Site) : d.graph.time u = u.val.2 := rfl
@[simp] theorem graph_i : d.graph.i.val = (d.x,-(d.s:ℤ)) := rfl
@[simp] theorem graph_j : d.graph.j.val = (d.x+1,-(d.s:ℤ)) := rfl

theorem graph_adj {u v : d.Site} : d.graph.adj u v ↔
    |u.val.1 - v.val.1| ≤ 1 ∧ |u.val.2 - v.val.2| ≤ 1 := Iff.rfl

/-- Zero extension off the variable sites. -/
def read (y : d.Site → ℝ) (t q : ℤ) : ℝ :=
  if h : d.T < t ∧ t ≤ 0 ∧ |q| ≤ d.H - t then y ⟨(q,t),h⟩ else 0

/-- Include the deterministic boundary row. -/
def row (h : Row) (y : d.Site → ℝ) (t q : ℤ) : ℝ :=
  if t = d.T then h q else d.read y t q

/-- At the marked layer the sites through x use the parent pair of
the station one step to the right. -/
def shift (t q : ℤ) : ℤ :=
  if t = -(d.s:ℤ) ∧ q ≤ d.x then q+1 else q

def base (h : Row) (u : d.Site) (y : d.Site → ℝ) : ℝ :=
  Profile.base (d.row h y (u.val.2-1)) (d.shift u.val.2 u.val.1)

end Cone
end LPP.Density
