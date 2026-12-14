module

public import LPP.DV.Geometry
public import LPP.StripGrid.Pair
public import LPP.TightGrid.CutScore
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The first lattice crossing of a strip boundary -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.DVStrip
open Landscape Layer TightGrid FieldLimit StripLaw StripGrid LimitCut

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h r y x z t : ℝ} {N : ℕ} {a b w i : Site} {ω η : Site → ℝ}

def coord (N : ℕ) (h y : ℝ) (a : Site) := pos N (1/2) 1 a / h^(2/3:ℝ) - y

def mesh (N : ℕ) (h : ℝ) := 1 / radius N 1 h

theorem mesh_pos (hN : 0 < N) (hh : 0 < h) : 0 < mesh N h :=
  one_div_pos.mpr (radius_pos hN zero_lt_one hh)

theorem step_bound (hN : 0 < N) (hh : 0 < h) (e : Step a b) :
    |coord N h y b - coord N h y a| ≤ mesh N h := by
  have hr := radius_pos hN zero_lt_one hh
  rw [coord,coord,sub_sub_sub_cancel_right,pos,pos,Layer.x,Layer.x,
    ← div_mul_eq_div_div,← div_mul_eq_div_div,← radius,← sub_div,abs_div,abs_of_pos hr]
  apply div_le_div_of_nonneg_right _ hr.le
  rw [e.layer_eq]
  rcases e with rfl|rfl <;> simp only [east,north,Int.cast_add,Int.cast_one] <;>
    rw [abs_le] <;> constructor <;> linarith

private theorem crossing_aux (p : Path a w) (q : Path w b) {S : Set Site}
    (ha : a ∈ S) (hw : w ∉ S) :
    ∃ i j, i ∈ S ∧ j ∉ S ∧ Step i j ∧ (p.append q).Visits j := by
  induction p with
  | nil => exact (hw ha).elim
  | @cons a u w e p ih =>
    by_cases hu : u ∈ S
    · obtain ⟨i,j,hi,hj,hij,h⟩ := ih q hu hw
      exact ⟨i,j,hi,hj,hij,h.cons e⟩
    exact ⟨a,u,ha,hu,e,(p.append q).visits_start.cons e⟩

theorem first_exit (hN : 0 < N) (hh : 0 < h) (p : Path a b)
    (ha : a ∈ strip N (1/2) 1 h r y) (hw : w ∉ strip N (1/2) 1 h r y)
    (hp : p.Visits w) :
    ∃ j, p.Visits j ∧ r < |coord N h y j| ∧ |coord N h y j| ≤ r + mesh N h := by
  obtain ⟨l,q,rfl⟩ := hp
  obtain ⟨i,j,hi,hj,e,hj'⟩ := crossing_aux l q ha hw
  refine ⟨j,hj',lt_of_not_ge hj,?_⟩
  change |coord N h y i| ≤ r at hi
  linarith only [hi, (abs_sub_abs_le_abs_sub (coord N h y j) (coord N h y i)).trans
    (step_bound hN hh e)]

theorem split_value (p : Path a b) (hp : p.IsGeodesic ω) (hw : p.Visits w)
    (ha : layer a < layer w) (hb : layer w < layer b) (N : ℕ) :
    value N 2 0 2 ω a b = value N 2 0 2 ω a w + value N 2 0 2 ω w b := by
  obtain ⟨l,q,he⟩ := hw
  rw [value_eq _ _ _ _ _ (ha.trans hb) p.le,value_eq _ _ _ _ _ ha l.le,
    value_eq _ _ _ _ _ hb q.le,← add_div]
  congr 1
  apply le_antisymm _ (K_superadditive ..)
  conv_lhs => rw [K_eq_geodesic_score ω _ _ p.le hp,he,Path.centeredArrival_append]
  exact add_le_add (centeredArrival_le_K ..) (centeredArrival_le_K ..)

end LPP.DVStrip
