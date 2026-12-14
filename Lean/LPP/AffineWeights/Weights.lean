module

public import LPP.Landscape.Actual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Affine transformations of passage times, p. 3 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology

namespace LPP.AffineWeights
open Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a c v D lam : ℝ}
    {x y : Site}

def change (a c : ℝ) (ω : Site → ℝ) (x : Site) := a + c*ω x

def undo (a c : ℝ) (ω : Site → ℝ) (x : Site) := (ω x-a)/c

def law (μ : Measure ℝ) (a c : ℝ) : Measure ℝ := μ.map (fun x => a+c*x)

instance (μ : Measure ℝ) [IsProbabilityMeasure μ] (a c : ℝ) :
    IsProbabilityMeasure (law μ a c) :=
  ⟨by rw [law,Measure.map_apply (by fun_prop) MeasurableSet.univ]; simp⟩

@[fun_prop] theorem measurable_change (a c : ℝ) : Measurable (change a c) := by
  unfold change
  fun_prop

@[fun_prop] theorem measurable_undo (a c : ℝ) : Measurable (undo a c) := by
  unfold undo
  fun_prop

theorem undo_change (a : ℝ) (hc : 0 < c) (ω : Site → ℝ) : undo a c (change a c ω) = ω := by
  funext x
  simp [change,undo,hc.ne']

theorem change_undo (a : ℝ) (hc : 0 < c) (ω : Site → ℝ) : change a c (undo a c ω) = ω := by
  funext x
  simp [change,undo,mul_div_cancel₀ _ hc.ne']

theorem change_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ] (a c : ℝ) :
    MeasurePreserving (change a c) (iid μ) (iid (law μ a c)) :=
  ⟨measurable_change ..,Measure.infinitePi_map_pi (fun _ : Site => μ)
    (f := fun _ x => a+c*x) (fun _ => by fun_prop)⟩

theorem undo_preserving (μ : Measure ℝ) [IsProbabilityMeasure μ] (a : ℝ) (hc : 0 < c) :
    MeasurePreserving (undo a c) (iid (law μ a c)) (iid μ) := by
  refine ⟨measurable_undo ..,?_⟩
  rw [← (change_preserving μ a c).map_eq,Measure.map_map (measurable_undo ..) (measurable_change ..),
    show undo a c ∘ change a c = id from funext (undo_change a hc),Measure.map_id]

theorem departure_change (a c : ℝ) (ω : Site → ℝ) (p : Path x y) :
    p.departure (change a c ω) = c * p.departure ω + a * p.length := by
  induction p with
  | nil => simp [Path.length]
  | cons e p ih =>
    rw [Path.departure_cons,Path.departure_cons,ih,Path.length,Nat.cast_add,Nat.cast_one]
    unfold change
    ring

theorem arrival_change (a c : ℝ) (ω : Site → ℝ) (p : Path x y) :
    p.arrival (change a c ω) = c * p.arrival ω + a * p.length := by
  rw [Path.arrival_eq_departure,Path.arrival_eq_departure,departure_change]
  unfold change
  ring

theorem passage_change (a : ℝ) (hc : 0 < c) (ω : Site → ℝ) (h : x ≤ y) :
    passage (change a c ω) h = c * passage ω h + a * ((layer y:ℝ)-layer x) := by
  obtain ⟨p,hp⟩ := exists_geodesic (change a c ω) h
  obtain ⟨q,hq⟩ := exists_geodesic ω h
  have he (s : Path x y) : (s.length:ℝ) = (layer y:ℝ)-layer x := by
    exact_mod_cast s.length_eq
  apply le_antisymm
  · rw [← hp,departure_change,he]
    exact add_le_add (mul_le_mul_of_nonneg_left (p.departure_le ω) hc.le) le_rfl
  rw [← hq,← he q,← departure_change]
  exact q.departure_le _

theorem arrival_max_change (a : ℝ) (hc : 0 < c) (ω : Site → ℝ) (h : x ≤ y) :
    arrival (change a c ω) h = c * arrival ω h + a * ((layer y:ℝ)-layer x) := by
  rw [arrival_eq_passage,arrival_eq_passage,passage_change a hc]
  unfold change
  ring

end LPP.AffineWeights
