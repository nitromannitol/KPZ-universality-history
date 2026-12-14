module

public import LPP.Density.WeightVariation
public import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith

/-!
# Selecting the mesh intervals with large log-density variation, pp. 60–62

A cell intersecting the central interval has a nonnegative index. The
closed cells cover the boundaries as well, so using natural indices up
to the integer part of 1/h misses no eligible cell.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical

namespace LPP.Density

def meshCell (h : ℝ) (j : ℕ) : Set ℝ := Icc (j*h) (j*h+h)

def meshExpanded (h : ℝ) (j : ℕ) : Set ℝ := Icc (j*h-h) (j*h+2*h)

/-- Variation on the concentric interval of three times the cell length. -/
def meshVariation (μ : Measure ℝ) (h : ℝ) (j : ℕ) : ℝ :=
  (eVariationOn (fun x => Real.log (f₀ μ x)) (meshExpanded h j)).toReal

/-- All cells meeting the central window whose enlarged interval has
variation strictly greater than the threshold. -/
def selected (μ : Measure ℝ) (τ h ε : ℝ) : Finset ℕ :=
  (Finset.range (⌊1/h⌋₊ + 1)).filter fun j =>
    (meshCell h j ∩ Icc τ (1-τ)).Nonempty ∧ ε < meshVariation μ h j

def badSet (μ : Measure ℝ) (τ h ε : ℝ) : Set ℝ :=
  ⋃ j ∈ selected μ τ h ε, meshCell h j

theorem isClosed_badSet (μ : Measure ℝ) (τ h ε : ℝ) : IsClosed (badSet μ τ h ε) :=
  (selected μ τ h ε).finite_toSet.isClosed_biUnion fun _ _ => isClosed_Icc

theorem measurableSet_badSet (μ : Measure ℝ) (τ h ε : ℝ) :
    MeasurableSet (badSet μ τ h ε) := (isClosed_badSet ..).measurableSet

variable {μ : Measure ℝ} {τ h ε w w' : ℝ} {j : ℕ}

theorem meshCell_floor (hh : 0 < h) (hw : 0 ≤ w) :
    w ∈ meshCell h ⌊w/h⌋₊ := by
  have hl := (le_div_iff₀ hh).mp (Nat.floor_le (div_nonneg hw hh.le))
  have hu := (div_lt_iff₀ hh).mp (Nat.lt_floor_add_one (w/h))
  exact ⟨hl, by linarith only [hu]⟩

theorem mem_selected_iff (hτ : 0 ≤ τ) (hh : 0 < h) :
    j ∈ selected μ τ h ε ↔
      (meshCell h j ∩ Icc τ (1-τ)).Nonempty ∧ ε < meshVariation μ h j := by
  rw [selected, Finset.mem_filter]
  refine and_iff_right_of_imp fun hmem => ?_
  obtain ⟨x, hx, hx'⟩ := hmem.1
  have h1 : (j:ℝ) ≤ 1 / h := (le_div_iff₀ hh).mpr
    (hx.1.trans (hx'.2.trans (sub_le_self _ hτ)))
  exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_floor h1))

theorem mem_meshExpanded (hw : w ∈ meshCell h j) (hd : |w'-w| ≤ h) :
    w' ∈ meshExpanded h j := by
  rw [meshCell, mem_Icc] at hw
  rw [meshExpanded, mem_Icc]
  constructor <;> linarith only [hw, abs_le.mp hd]

theorem meshExpanded_subset (hhτ : 4*h ≤ τ)
    (hj : (meshCell h j ∩ Icc τ (1-τ)).Nonempty) :
    meshExpanded h j ⊆ Icc (τ/2) (1-τ/2) := by
  obtain ⟨x,hx,hx'⟩ := hj
  intro y hy
  rw [meshCell, mem_Icc] at hx
  rw [meshExpanded, mem_Icc] at hy
  rw [mem_Icc] at hx' ⊢
  constructor <;> linarith only [hx, hx', hy, hhτ]

theorem meshExpanded_endpoints (hh : 0 < h) (hhτ : 4*h ≤ τ)
    (hj : (meshCell h j ∩ Icc τ (1-τ)).Nonempty) :
    (j:ℝ)*h-h ∈ Icc (τ/2) (1-τ/2) ∧ (j:ℝ)*h+2*h ∈ Icc (τ/2) (1-τ/2) := by
  have hle : (j:ℝ)*h-h ≤ (j:ℝ)*h+2*h := by linarith only [hh]
  exact ⟨meshExpanded_subset hhτ hj (left_mem_Icc.mpr hle),
    meshExpanded_subset hhτ hj (right_mem_Icc.mpr hle)⟩

theorem central_mem_open (hτ : 0 < τ) (hw : w ∈ Icc (τ/2) (1-τ/2)) :
    w ∈ Ioo (0:ℝ) 1 := ⟨(half_pos hτ).trans_le hw.1, hw.2.trans_lt
      (sub_lt_self _ (half_pos hτ))⟩

theorem meshVariation_le_of_notMem_badSet (hτ : 0 < τ) (hh : 0 < h)
    (hw : w ∈ Icc τ (1-τ)) (hgood : w ∉ badSet μ τ h ε) :
    meshVariation μ h ⌊w/h⌋₊ ≤ ε := by
  have hj := meshCell_floor hh (hτ.le.trans hw.1)
  apply le_of_not_gt
  intro he
  have hs := (mem_selected_iff hτ.le hh).mpr ⟨⟨w,hj,hw⟩,he⟩
  exact hgood (mem_iUnion₂.mpr ⟨_,hs,hj⟩)

end LPP.Density
