module

public import LPP.Density.ConeRead

/-!
# Parent pairs and the lower boundary of the finite cone

On the marked layer the two marks use the same pair of parents.
Away from the boundary all parent pairs are variable sites in the
cone, including at either edge of each layer. Only the bottom layer
takes its base from the deterministic boundary.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density.Cone
open Profile

variable (d : Cone)

@[simp] theorem shift_left :
    d.shift (-(d.s:ℤ)) d.x = d.x + 1 := by simp [shift]

@[simp] theorem shift_right :
    d.shift (-(d.s:ℤ)) (d.x + 1) = d.x + 1 := by simp [shift]

theorem shift_of_ne {t : ℤ} (ht : t ≠ -(d.s:ℤ)) (q : ℤ) :
    d.shift t q = q := by simp [shift,ht]

theorem shift_bounds (t q : ℤ) : q ≤ d.shift t q ∧ d.shift t q ≤ q+1 := by
  unfold shift
  split <;> omega

theorem parent_bounds {t q : ℤ} (hq : |q| ≤ d.H-t) :
    |d.shift t q - 1| ≤ d.H-(t-1) ∧ |d.shift t q| ≤ d.H-(t-1) := by
  have hs := d.shift_bounds t q
  simp only [abs_le] at hq ⊢
  omega

theorem base_i (h : Row) (y : d.Site → ℝ) :
    d.base h d.graph.i y =
      Profile.base (d.read y (-(d.s:ℤ)-1)) (d.x+1) := by
  simp only [base,graph_i,shift_left,d.row_of_ne h y d.T_lt.ne']

theorem base_j (h : Row) (y : d.Site → ℝ) :
    d.base h d.graph.j y =
      Profile.base (d.read y (-(d.s:ℤ)-1)) (d.x+1) := by
  simp only [base,graph_j,shift_right,d.row_of_ne h y d.T_lt.ne']

theorem base_equal (h : Row) (y : d.Site → ℝ) :
    d.base h d.graph.i y = d.base h d.graph.j y := by
  rw [d.base_i,d.base_j]

theorem base_of_bottom (h : Row) (u : d.Site) (ht : u.val.2-1 = d.T) (y : d.Site → ℝ) :
    d.base h u y = Profile.base h u.val.1 := by
  have hu : u.val.2 ≠ -(d.s:ℤ) := by have := d.T_lt; omega
  rw [base,ht,d.row_T,d.shift_of_ne hu]

/-- Both parent coordinates lie in the wider preceding layer. -/
theorem parents (h : Row) (u : d.Site) (ht : d.T < u.val.2-1) :
    d.graph.Parents (d.base h) u := by
  let q := d.shift u.val.2 u.val.1
  have hs : u.val.1 ≤ q ∧ q ≤ u.val.1+1 := d.shift_bounds _ _
  have hu : u.val.2-1 ≤ 0 := by have := u.property.2.1; omega
  have hp := d.parent_bounds u.property.2.2
  let v : d.Site := ⟨(q-1,u.val.2-1),ht,hu,hp.1⟩
  let w : d.Site := ⟨(q,u.val.2-1),ht,hu,hp.2⟩
  refine ⟨v,w,?_,?_,?_,?_,?_,?_⟩
  · simp only [graph_adj,v,abs_le]
    omega
  · simp only [graph_adj,w,abs_le]
    omega
  · simp only [graph_adj,v,w,abs_le]
    omega
  · simp [v]
  · simp [w]
  · intro y
    rw [base,Profile.base,d.row_of_ne h y ht.ne',d.read_of_mem y ht hu hp.1,
      d.read_of_mem y ht hu hp.2]

/-- The support ball of radius R+1 misses all vertices with a fixed
lower boundary as their base, even using the bound two per step. -/
theorem bottom_far (u : d.Site) (ht : u.val.2-1 = d.T) :
    ¬ InCutoffBall d.graph.adj d.graph.marks (d.R+1) u := by
  intro h
  have hb := h.coordinate_bound d.graph.time (d.graph.time d.graph.i)
    (fun v hv => (d.graph.marked v hv).2) (fun _ _ e => (d.graph.adj_dist e).2)
  simp only [graph_time,graph_i,abs_le] at hb
  unfold T at ht
  omega

theorem valid (h : Row) : d.graph.Valid d.R (d.base h) := by
  refine ⟨d.base_equal h,?_⟩
  intro u
  have hu : d.T ≤ u.val.2-1 := by have := u.property.1; omega
  rcases hu.eq_or_lt with ht | ht
  · exact Or.inr ⟨d.bottom_far u ht.symm, fun y y' =>
      (d.base_of_bottom h u ht.symm y).trans (d.base_of_bottom h u ht.symm y').symm⟩
  · exact Or.inl (d.parents h u ht)

end LPP.Density.Cone
