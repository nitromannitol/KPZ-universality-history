module

public import LPP.Density.WeightMeshCount
import Mathlib.Tactic.Ring

/-!
# Volume of the exceptional sets for one edge, p. 61

The open thickening uses the extended distance to a set, so a mesh
with no selected intervals contributes the empty set.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Metric

namespace LPP.Density

/-- Parent-child differences on a short edge lie in this union. -/
def edgeWindow (τ h : ℝ) (E : Set ℝ) : Set ℝ :=
  thickening (2*τ) ({0,1} : Set ℝ) ∪ thickening h E

theorem isOpen_edgeWindow (τ h : ℝ) (E : Set ℝ) : IsOpen (edgeWindow τ h E) :=
  isOpen_thickening.union isOpen_thickening

theorem mem_edgeWindow_iff {τ h x : ℝ} {E : Set ℝ} :
    x ∈ edgeWindow τ h E ↔
      infDist x ({0,1} : Set ℝ) < 2*τ ∨ E.Nonempty ∧ infDist x E < h := by
  have hp : ({0,1} : Set ℝ).Nonempty := ⟨0, by simp⟩
  rw [edgeWindow, mem_union, mem_thickening_iff_infDist_lt hp]
  rcases E.eq_empty_or_nonempty with rfl | he
  · simp
  · rw [mem_thickening_iff_infDist_lt he, and_iff_right he]

theorem volume_thickening_badSet_le (μ : Measure ℝ) (τ h ε : ℝ) :
    volume (thickening h (badSet μ τ h ε)) ≤
      ENNReal.ofReal (((selected μ τ h ε).card:ℝ) * (3*h)) := by
  have hsub : thickening h (badSet μ τ h ε) ⊆
      ⋃ j ∈ selected μ τ h ε, meshExpanded h j := by
    intro x hx
    obtain ⟨y, hy, hd⟩ := mem_thickening_iff.mp hx
    obtain ⟨j,hj,hc⟩ := mem_iUnion₂.mp hy
    rw [Real.dist_eq] at hd
    exact mem_iUnion₂.mpr ⟨j,hj,mem_meshExpanded hc hd.le⟩
  refine (measure_mono hsub).trans
    ((measure_biUnion_finset_le _ (meshExpanded h)).trans_eq ?_)
  have hv (j : ℕ) : volume (meshExpanded h j) = ENNReal.ofReal (3*h) := by
    rw [meshExpanded, Real.volume_Icc]
    congr 1
    ring
  simp only [hv, Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (Nat.cast_nonneg _),
    ENNReal.ofReal_natCast]

theorem volume_edgeWindow_le {τ h B : ℝ} {E : Set ℝ} (hτ : 0 ≤ τ) (hB : 0 ≤ B)
    (hE : volume (thickening h E) ≤ ENNReal.ofReal B) :
    volume (edgeWindow τ h E) ≤ ENNReal.ofReal (8*τ + B) := by
  have hp : ({0,1} : Set ℝ) = {0} ∪ {1} := by ext; simp [or_comm]
  have hv : volume (thickening (2*τ) ({0,1} : Set ℝ)) ≤ ENNReal.ofReal (8*τ) := by
    rw [hp, thickening_union, thickening_singleton, thickening_singleton]
    refine (measure_union_le _ _).trans_eq ?_
    rw [Real.volume_ball, Real.volume_ball, ← ENNReal.ofReal_add (by positivity) (by positivity)]
    congr 1
    ring
  rw [edgeWindow, ENNReal.ofReal_add (by positivity) hB]
  exact (measure_union_le _ _).trans (add_le_add hv hE)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] (hμ : ConditionB μ) {τ h ε : ℝ}
include hμ

theorem volume_thickening_badSet (hτ : 0 < τ) (ht : τ ≤ 1) (hh : 0 < h)
    (hhτ : 4*h ≤ τ) (hε : 0 < ε) :
    volume (thickening h (badSet μ τ h ε)) ≤
      ENNReal.ofReal ((meshBound μ τ / ε) * (3*h)) :=
  (volume_thickening_badSet_le μ τ h ε).trans (ENNReal.ofReal_le_ofReal
    (mul_le_mul_of_nonneg_right (selected_card_le hμ hτ ht hh hhτ hε) (by positivity)))

theorem volume_edgeWindow_badSet (hτ : 0 < τ) (ht : τ ≤ 1) (hh : 0 < h)
    (hhτ : 4*h ≤ τ) (hε : 0 < ε) :
    volume (edgeWindow τ h (badSet μ τ h ε)) ≤
      ENNReal.ofReal (8*τ + (meshBound μ τ / ε) * (3*h)) := by
  have hb := meshBound_nonneg hμ hτ ht
  exact volume_edgeWindow_le hτ.le (by positivity)
    (volume_thickening_badSet hμ hτ ht hh hhτ hε)

end LPP.Density
