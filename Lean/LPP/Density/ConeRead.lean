module

public import LPP.Density.ConeBasic

/-! # Reading the finite heights as rows and comparing neighboring sites -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Density.Cone
open Profile

variable (d : Cone) {t q q' : ℤ}

theorem read_of_mem (y : d.Site → ℝ) (ht : d.T < t) (ht' : t ≤ 0)
    (hq : |q| ≤ d.H-t) : d.read y t q = y ⟨(q,t),ht,ht',hq⟩ :=
  dite_eq_left ⟨ht,ht',hq⟩

theorem read_of_notMem (y : d.Site → ℝ) (h : ¬(d.T < t ∧ t ≤ 0 ∧ |q| ≤ d.H-t)) :
    d.read y t q = 0 := dite_eq_right h

@[simp] theorem read_site (y : d.Site → ℝ) (u : d.Site) :
    d.read y u.val.2 u.val.1 = y u :=
  d.read_of_mem y u.property.1 u.property.2.1 u.property.2.2

@[simp] theorem row_T (h : Row) (y : d.Site → ℝ) :
    d.row h y d.T = h := by funext q; simp [row]

theorem row_of_ne (h : Row) (y : d.Site → ℝ) (ht : t ≠ d.T) :
    d.row h y t = d.read y t := by funext q; simp [row,ht]

@[simp] theorem row_site (h : Row) (y : d.Site → ℝ) (u : d.Site) :
    d.row h y u.val.2 u.val.1 = y u := by
  rw [d.row_of_ne h y u.property.1.ne',d.read_site]

@[fun_prop] theorem measurable_read (t q : ℤ) :
    Measurable (fun y => d.read y t q) := by
  by_cases h : d.T < t ∧ t ≤ 0 ∧ |q| ≤ d.H-t
  · simp_rw [d.read_of_mem _ h.1 h.2.1 h.2.2]
    exact measurable_pi_apply _
  · simp_rw [d.read_of_notMem _ h]
    exact measurable_const

@[fun_prop] theorem measurable_read_row (t : ℤ) :
    Measurable (fun y => d.read y t) := Measurable.of_eval (d.measurable_read t)

@[fun_prop] theorem measurable_row (t q : ℤ) :
    Measurable (fun p : Row × (d.Site → ℝ) => d.row p.1 p.2 t q) := by
  by_cases ht : t = d.T
  · subst t
    simp_rw [d.row_T]
    exact (measurable_pi_apply q).comp measurable_fst
  · simp_rw [d.row_of_ne _ _ ht]
    exact (d.measurable_read _ _).comp measurable_snd

@[fun_prop] theorem measurable_base (u : d.Site) :
    Measurable (fun p : Row × (d.Site → ℝ) => d.base p.1 u p.2) :=
  (d.measurable_row _ _).max (d.measurable_row _ _)

theorem measurable_base_apply (h : Row) (u : d.Site) : Measurable (d.base h u) :=
  (d.measurable_base u).comp (measurable_const.prodMk measurable_id)

variable {y y' : d.Site → ℝ}

/-- Same-layer neighboring sites inside the cone inherit the order
relation on the height graph. -/
theorem read_order (ho : d.graph.SameOrder y y') (ht : d.T < t) (ht' : t ≤ 0)
    (hq : |q| ≤ d.H-t) (hq' : |q'| ≤ d.H-t) (he : |q-q'| ≤ 1) :
    d.read y' t q ≤ d.read y' t q' ↔ d.read y t q ≤ d.read y t q' := by
  simp_rw [d.read_of_mem _ ht ht' hq,d.read_of_mem _ ht ht' hq']
  exact ho (d.graph_adj.mpr ⟨he,by simp⟩) rfl

theorem read_strict_order (ho : d.graph.SameOrder y y') (ht : d.T < t) (ht' : t ≤ 0)
    (hq : |q| ≤ d.H-t) (hq' : |q'| ≤ d.H-t) (he : |q-q'| ≤ 1) :
    d.read y' t q < d.read y' t q' ↔ d.read y t q < d.read y t q' := by
  rw [← not_le, ← not_le]
  exact not_congr (d.read_order ho ht ht' hq' hq (by rwa [abs_sub_comm]))

theorem row_order (h : Row) (ho : d.graph.SameOrder y y') (ht : d.T ≤ t) (ht' : t ≤ 0)
    (hq : |q| ≤ d.H-t) (hq' : |q'| ≤ d.H-t) (he : |q-q'| ≤ 1) :
    d.row h y' t q ≤ d.row h y' t q' ↔ d.row h y t q ≤ d.row h y t q' := by
  rcases ht.eq_or_lt with rfl | ht
  · simp
  · rw [d.row_of_ne h y ht.ne',d.row_of_ne h y' ht.ne']
    exact d.read_order ho ht ht' hq hq' he

end LPP.Density.Cone
