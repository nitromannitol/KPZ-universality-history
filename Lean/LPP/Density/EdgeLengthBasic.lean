module

public import LPP.Density.WeightMeshVolume
import Mathlib.Tactic.Linarith

/-!
# Scalar edge lengths of the height graph, p. 61

The parent-edge argument is child height minus parent height in either
orientation of the edge. For a horizontal edge either sign can be used.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Metric
open scoped Classical

namespace LPP.Density

/-- The cutoff ramp on the interval from τ to 2τ. -/
def edgeRamp (τ u : ℝ) := min (max (u/τ-1) 0) 1

def horizontalLen (τ v : ℝ) := edgeRamp τ |v|

/-- The distance to the empty exceptional set is interpreted as infinite,
so the second term is omitted in this case. -/
def parentLen (τ h : ℝ) (E : Set ℝ) (v : ℝ) :=
  if E.Nonempty then min (edgeRamp τ (infDist v ({0,1} : Set ℝ))) (infDist v E / h)
  else edgeRamp τ (infDist v ({0,1} : Set ℝ))

@[simp] theorem horizontalLen_neg (τ v : ℝ) :
    horizontalLen τ (-v) = horizontalLen τ v := by simp [horizontalLen]

theorem horizontalLen_sub_comm (τ u v : ℝ) :
    horizontalLen τ (u-v) = horizontalLen τ (v-u) := by
  rw [← neg_sub, horizontalLen_neg]

@[simp] theorem parentLen_empty (τ h v : ℝ) :
    parentLen τ h ∅ v = edgeRamp τ (infDist v ({0,1} : Set ℝ)) := by
  simp [parentLen]

theorem edgeRamp_mem (τ u : ℝ) : edgeRamp τ u ∈ Icc (0:ℝ) 1 :=
  ⟨le_min (le_max_right ..) zero_le_one, min_le_right ..⟩

theorem horizontalLen_mem (τ v : ℝ) : horizontalLen τ v ∈ Icc (0:ℝ) 1 :=
  edgeRamp_mem ..

theorem horizontalLen_nonneg (τ v : ℝ) : 0 ≤ horizontalLen τ v :=
  (horizontalLen_mem τ v).1

theorem parentLen_mem (τ : ℝ) {h : ℝ} (hh : 0 ≤ h) (E : Set ℝ) (v : ℝ) :
    parentLen τ h E v ∈ Icc (0:ℝ) 1 := by
  rw [parentLen]
  split
  · exact ⟨le_min (edgeRamp_mem ..).1 (div_nonneg infDist_nonneg hh),
      (min_le_left ..).trans (edgeRamp_mem ..).2⟩
  · exact edgeRamp_mem ..

theorem parentLen_nonneg (τ : ℝ) {h : ℝ} (hh : 0 ≤ h) (E : Set ℝ) (v : ℝ) :
    0 ≤ parentLen τ h E v := (parentLen_mem τ hh E v).1

variable {τ h u v : ℝ} {E : Set ℝ}

theorem edgeRamp_pos_iff (hτ : 0 < τ) : 0 < edgeRamp τ u ↔ τ < u := by
  simp [edgeRamp, lt_min_iff, lt_max_iff, one_lt_div hτ]

theorem edgeRamp_lt_one_iff (hτ : 0 < τ) : edgeRamp τ u < 1 ↔ u < 2*τ := by
  rw [edgeRamp, min_lt_iff, max_lt_iff, sub_lt_iff_lt_add, div_lt_iff₀ hτ]
  norm_num

theorem horizontalLen_pos_iff (hτ : 0 < τ) : 0 < horizontalLen τ v ↔ τ < |v| :=
  edgeRamp_pos_iff hτ

theorem horizontalLen_lt_one_iff (hτ : 0 < τ) : horizontalLen τ v < 1 ↔ |v| < 2*τ :=
  edgeRamp_lt_one_iff hτ

theorem parentLen_lt_one_iff (hτ : 0 < τ) (hh : 0 < h) :
    parentLen τ h E v < 1 ↔ v ∈ edgeWindow τ h E := by
  rw [mem_edgeWindow_iff, parentLen]
  by_cases he : E.Nonempty
  · rw [ite_eq_left he, min_lt_iff, edgeRamp_lt_one_iff hτ, div_lt_one hh, and_iff_right he]
  · simp [he, edgeRamp_lt_one_iff hτ]

theorem parentLen_pos_iff (hτ : 0 < τ) (hh : 0 < h) :
    0 < parentLen τ h E v ↔
      τ < infDist v ({0,1} : Set ℝ) ∧ (E.Nonempty → 0 < infDist v E) := by
  by_cases he : E.Nonempty
  · simp only [parentLen, he, ite_true, lt_min_iff, edgeRamp_pos_iff hτ,
      lt_div_iff₀ hh, zero_mul, true_implies]
  · simp [parentLen, he, edgeRamp_pos_iff hτ]

theorem parentLen_pos_iff_of_isClosed (hτ : 0 < τ) (hh : 0 < h) (hE : IsClosed E) :
    0 < parentLen τ h E v ↔ τ < infDist v ({0,1} : Set ℝ) ∧ v ∉ E := by
  rw [parentLen_pos_iff hτ hh]
  rcases E.eq_empty_or_nonempty with rfl | he
  · simp
  · simp [he, hE.notMem_iff_infDist_pos he]

end LPP.Density
