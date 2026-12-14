module

public import LPP.StartLaw.Input
public import LPP.TightGrid.Basic
public import LPP.Landscape.Reference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # The slab between zero and the last complete integer layer -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.InputSlab
open Landscape Layer TightGrid Stationary Profile
open StartLaw (array)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {N : ℕ}
  {v α β d b h v' : ℝ} {i j : ℤ} {ω η : Site → ℝ}

/-- Only the spatial coordinates are interpolated at the two integer cuts. -/
def slab (N : ℕ) (v α β d b h : ℝ) (ω : Site → ℝ) : Sheet :=
  if hp : 0 < (⌊(N:ℝ)*h⌋:ℝ)/N then slice hp (interpolant N v α β d b ω)
  else 0

@[fun_prop] theorem continuous_slab (N : ℕ) (v α β d b h : ℝ) :
    Continuous (slab N v α β d b h) := by
  unfold slab
  split
  · exact (continuous_slice _).comp (continuous_interpolant ..)
  · exact continuous_const

@[fun_prop] theorem measurable_slab (N : ℕ) (v α β d b h : ℝ) :
    Measurable (slab N v α β d b h) := (continuous_slab ..).measurable

theorem slab_apply (hN : 0 < N) (ht : 0 < ⌊(N:ℝ)*h⌋)
    (v α β d b : ℝ) (ω : Site → ℝ) (x y : ℝ) :
    slab N v α β d b h ω (x,y) =
      blend (space N β*x) (fun i =>
        blend (v*⌊(N:ℝ)*h⌋+space N β*y) (fun j =>
          Landscape.grid N α d b ω 0 i ⌊(N:ℝ)*h⌋ j)) := by
  have hp : 0 < (⌊(N:ℝ)*h⌋:ℝ)/N := div_pos (Int.cast_pos.mpr ht) (Nat.cast_pos.mpr hN)
  rw [slab,dite_eq_left hp]
  change interpolate N v α β d b ω (atTimes hp (x,y)) = _
  simp only [interpolate,atTimes,mul_zero,zero_add,space,
    mul_div_cancel₀ _ (Nat.cast_pos.mpr hN : (0:ℝ) < N).ne',blend_int]
  rw [← Int.cast_zero (R:=ℝ),blend_int]

theorem slab_grid (hN : 0 < N) (hβ : 0 < β) (ht : 0 < ⌊(N:ℝ)*h⌋)
    (ω : Site → ℝ) (ha : site i 0 ≤ site j ⌊(N:ℝ)*h⌋) :
    slab N v α β d b h ω ((i:ℝ)/space N β, ((j:ℝ)-v*⌊(N:ℝ)*h⌋)/space N β) =
      K ω d b ha / scale N α := by
  rw [slab_apply hN ht,mul_div_cancel₀ _ (space_pos hN hβ).ne',blend_int,
    mul_div_cancel₀ _ (space_pos hN hβ).ne',add_sub_cancel,blend_int,
    Landscape.grid,dite_eq_left ⟨ht,site_le_site_iff.mp ha⟩,← K_site]
  rfl

theorem slab_congr (N : ℕ) (v α β d b h : ℝ) (he : ∀ a, 0 < layer a → ω a = η a) :
    slab N v α β d b h ω = slab N v α β d b h η := by
  by_cases hp : 0 < (⌊(N:ℝ)*h⌋:ℝ)/N
  · have hN : 0 < N := Nat.pos_of_ne_zero (fun he => by simp [he] at hp)
    have ht := Int.cast_pos.mp ((div_pos_iff_of_pos_right (Nat.cast_pos.mpr hN)).mp hp)
    ext ⟨x,y⟩
    rw [slab_apply hN ht,slab_apply hN ht]
    refine congrArg (blend _) (funext fun i => congrArg (blend _) (funext fun j => ?_))
    rw [Landscape.grid,Landscape.grid]
    split
    · rename_i h'
      simp only [kernel,StartLaw.arrival_congr (site_le_site_iff.mpr h'.2) he]
    · rfl
  · simp only [slab,dite_eq_right hp]

end LPP.InputSlab
