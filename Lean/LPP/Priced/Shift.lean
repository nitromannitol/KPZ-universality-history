module

public import LPP.Priced.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Price translations and optimizing paths -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer

private theorem best_add {ι : Type*} {S : Finset ι} (h : S.Nonempty)
    (f : ι → ℝ) (a : ℝ) :
    best S (fun i => f i + a) = best S f + a := by
  rw [best_eq h,best_eq h]
  obtain ⟨i,hi,he⟩ := Finset.exists_mem_eq_sup' h f
  apply le_antisymm
  · exact Finset.sup'_le h _ fun j hj => add_le_add (Finset.le_sup' _ hj) le_rfl
  · rw [he]
    exact Finset.le_sup' (fun i => f i + a) hi

namespace Prices

variable (D : Prices) (s t : ℤ) (d q A : ℝ) (ω : Site → ℝ) (a b : ℝ)

def shift : Prices :=
  { D with P := fun i => D.P i + a, Q := fun j => D.Q j + b }

@[simp] theorem shift_input : (D.shift a b).input = D.input := rfl
@[simp] theorem shift_output : (D.shift a b).output = D.output := rfl
@[simp] theorem shift_pairs : (D.shift a b).pairs s t = D.pairs s t := rfl
@[simp] theorem shift_feasible : (D.shift a b).Feasible s t ↔ D.Feasible s t := Iff.rfl
@[simp] theorem shift_all : (D.shift a b).All s t ↔ D.All s t := Iff.rfl

@[simp] theorem shift_m : (D.shift a b).m = D.m + a + b := by
  simp only [m,shift,best_add D.input_ne,best_add D.output_ne]
  ring

theorem shift_Vreal (h : D.Feasible s t) :
    (D.shift a b).Vreal s t d q ω = D.Vreal s t d q ω + a + b := by
  apply le_antisymm
  · apply Vreal_le d q ω ((D.shift_feasible s t a b).mpr h)
    intro i hi j hj hij
    change D.P i + a + _ + (D.Q j + b) ≤ _
    linarith only [entry_le_Vreal d q ω (D := D) hi hj hij]
  · obtain ⟨i,hi,j,hj,hij,he⟩ := Vreal_attained d q ω h
    have hl := entry_le_Vreal d q ω (D := D.shift a b) hi hj hij
    change D.P i + a + _ + (D.Q j + b) ≤ _ at hl
    linarith only [hl,he]

theorem shift_Yreal (h : D.Feasible s t) :
    (D.shift a b).Yreal s t d q A ω = D.Yreal s t d q A ω := by
  rw [Yreal,Yreal,shift_m,shift_Vreal _ _ _ _ _ _ _ _ h]
  ring

@[simp] theorem shift_Y :
    (D.shift a b).Y s t d q A ω = D.Y s t d q A ω := by
  by_cases h : D.Feasible s t
  · rw [Y_eq d q A ω ((D.shift_feasible s t a b).mpr h),Y_eq d q A ω h,
      shift_Yreal _ _ _ _ _ _ _ _ _ h]
  · simp [Y,h]

@[simp] theorem shift_hit (E : Set ℝ) :
    (D.shift a b).hit s t d q A E = D.hit s t d q A E := by
  ext η
  rw [mem_hit_iff,mem_hit_iff,shift_Y]

variable {D s t} {i j : ℤ}

theorem path_le_Vreal (hi : i ∈ D.input) (hj : j ∈ D.output)
    (π : Path (site i s) (site j t)) :
    D.P i + π.centeredArrival ω d q + D.Q j ≤ D.Vreal s t d q ω :=
  (add_le_add (add_le_add le_rfl (centeredArrival_le_K ω d q π)) le_rfl).trans
    (entry_le_Vreal d q ω hi hj π.le)

/-- Each finite maximum has a communicating pair and an actual geodesic
between its two stations, even if other pairs are infeasible. -/
theorem path_attained (h : D.Feasible s t) :
    ∃ i ∈ D.input, ∃ j ∈ D.output, ∃ π : Path (site i s) (site j t),
      π.IsGeodesic ω ∧ D.Vreal s t d q ω = D.P i + π.centeredArrival ω d q + D.Q j := by
  obtain ⟨i,hi,j,hj,hij,he⟩ := Vreal_attained d q ω h
  obtain ⟨π,hπ⟩ := exists_geodesic ω hij
  exact ⟨i,hi,j,hj,π,hπ,by rw [he,K_eq_geodesic_score ω d q hij hπ]⟩

end Prices
end LPP.Priced
