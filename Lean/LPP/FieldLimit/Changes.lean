module

public import LPP.FieldLimit.Snap
public import LPP.Layer.SpatialTurn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Exact shifts and endpoint errors for reversed grid values -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.FieldLimit
open Landscape

open Layer LimitCut TightGrid
variable {ι : Type*} {μ : Measure ℝ} [IsProbabilityMeasure μ]
  {v α β d b : ℝ} {ν : ProbabilityMeasure Landscape.Field}
  {k : ℕ → ℕ} {a z : ℕ → ι → Site}

open LowerTail

variable {u w : Site} {N : ℕ}

theorem value_impossible (h : ¬u ≤ w) (N : ℕ) (α d b : ℝ) (ω : Site → ℝ) :
    value N α d b ω u w = 0 := by
  unfold value Landscape.grid
  split
  · rename_i he
    exact False.elim (h (by simpa only [site_layer] using
      (site_le_site_iff.mpr (show Communicate (layer u) (layer w) u.1 w.1 from he.2))))
  rfl

theorem value_translate (ht : layer u < layer w) (N : ℕ) (α d b : ℝ)
    (ω : Site → ℝ) (r : Site) :
    value N α d b (translate r ω) u w = value N α d b ω (u+r) (w+r) := by
  by_cases h : u ≤ w
  · have ht' : layer (u+r) < layer (w+r) := by
      unfold layer at *
      simp only [Prod.fst_add,Prod.snd_add]
      omega
    rw [value_eq _ _ _ _ _ ht h,value_eq _ _ _ _ _ ht' (add_le_add h (le_refl r))]
    simp only [K,arrival_eq_passage,passage_translate,translate,layer,Prod.fst_add,Prod.snd_add,
      Int.cast_add]
    ring
  rw [value_impossible h,value_impossible (show ¬u+r ≤ w+r from by simpa using h)]

theorem value_turn (ht : layer u < layer w) (hN : 0 < N) (hα : 0 < α) (d b : ℝ)
    {ω : Site → ℝ} (hw : ∀ x, ω x ∈ Icc (0:ℝ) 1) :
    |value N α d b (halfTurn 0 ω) u w - value N α d b ω (-w) (-u)| ≤ 1/scale N α := by
  have ha := scale_pos hN hα
  by_cases h : u ≤ w
  · have ht' : layer (-w) < layer (-u) := by
      unfold layer at *
      simp only [Prod.fst_neg,Prod.snd_neg]
      omega
    have hh := K_turn ω d b (neg_le_neg h)
    simp only [neg_neg] at hh
    rw [value_eq _ _ _ _ _ ht h,value_eq _ _ _ _ _ ht' (neg_le_neg h),hh,← sub_div,
      abs_div,abs_of_pos ha]
    apply div_le_div_of_nonneg_right _ ha.le
    rw [abs_le]
    constructor <;> linarith only [(hw (-u)).1,(hw (-u)).2,(hw (-w)).1,(hw (-w)).2]
  rw [value_impossible h,value_impossible (show ¬-w ≤ -u from by simpa using h),sub_self,abs_zero]
  positivity

end LPP.FieldLimit
