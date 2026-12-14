module

public import LPP.Ancestors.Path
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Centered scores of stationary paths and their suffixes -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail HighPaths

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p A X v c W : ℝ}
  {a b z : Site} {s : State} {r T : ℤ}

theorem arrival_le (hs : ∀ x, Update x s) (π : Path a b) :
    π.arrival (halfTurn 0 (weights s)) ≤ increment s (-b) (-a) :=
  (π.arrival_le _).trans ((arrival_halfTurn _ π.le).trans_le
    (passage_le_increment hs (neg_le_neg π.le)))

theorem suffix_eq (hs : ∀ x, Update x s) {π : Path a b}
    (h : π.arrival (halfTurn 0 (weights s)) = increment s (-b) (-a))
    (l : Path a z) (u : Path z b) (he : π = l.append u) :
    u.arrival (halfTurn 0 (weights s)) = increment s (-b) (-z) := by
  rw [he,Path.arrival_append] at h
  exact le_antisymm (arrival_le hs u)
    (by linarith only [h,arrival_le hs l,increment_add s (-b) (-z) (-a)])

theorem arrival_Z {π : Path a b}
    (h : π.arrival (halfTurn 0 (weights s)) = increment s (-b) (-a)) :
    π.centeredArrival (halfTurn 0 (weights s)) (Shape.slope μ p) (Shape.price μ p)/A =
      Z μ p A b s - Z μ p A a s := by
  rw [Z_sub,Path.centeredArrival,h]
  simp only [Shape.slope,centered,Prod.fst_sub,Prod.snd_sub,Prod.fst_neg,Prod.snd_neg,
    layer,Int.cast_add,Int.cast_sub,Int.cast_neg]
  ring

theorem good_of_stationary (hs : ∀ x, Update x s) (hA : 0 < A)
    {π : Path a b} (h : π.arrival (halfTurn 0 (weights s)) = increment s (-b) (-a))
    (ha : layer a = r) (hb : layer b = r+T)
    (hw : ∀ z, π.Visits z → |x v c W z| ≤ X)
    (hz : ∀ z, π.Visits z → |Z μ p A b s - Z μ p A z s| ≤ X) :
    Good (halfTurn 0 (weights s)) (Shape.slope μ p) (Shape.price μ p) v c W A X r T π := by
  refine ⟨ha,hb,hw,?_,?_⟩
  · rw [← le_div_iff₀ hA,arrival_Z h]
    exact (abs_le.mp (hz _ π.visits_start)).1
  intro z l u he
  rw [← div_le_iff₀ hA,arrival_Z (suffix_eq hs h l u he)]
  exact (abs_le.mp (hz _ ⟨l,u,he⟩)).2

end LPP.Ancestors
