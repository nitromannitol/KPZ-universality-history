module

public import LPP.Density.EdgeLengthLipschitz
public import LPP.Density.WeightMesh
import Mathlib.Tactic.Linarith

/-! # Heights along short edges and increments on positive edges, pp. 61–62 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Metric

namespace LPP.Density

variable {μ : Measure ℝ} {τ h ε B v : ℝ} {E : Set ℝ} {R : ℕ}

/-- All selected cells and their thickenings stay within the enlarged
central window. This includes the case of an empty exceptional set. -/
theorem thickening_badSet_subset (hτ : 0 < τ) (hh : 0 < h) (hhτ : 4*h ≤ τ) :
    thickening h (badSet μ τ h ε) ⊆ Icc (τ/2) (1-τ/2) := by
  intro x hx
  obtain ⟨y,hy,hd⟩ := mem_thickening_iff.mp hx
  obtain ⟨j,hj,hc⟩ := mem_iUnion₂.mp hy
  have hmeet := ((mem_selected_iff hτ.le hh).mp hj).1
  rw [Real.dist_eq] at hd
  exact meshExpanded_subset hhτ hmeet (mem_meshExpanded hc hd.le)

theorem badSet_subset (hτ : 0 < τ) (hh : 0 < h) (hhτ : 4*h ≤ τ) :
    badSet μ τ h ε ⊆ Icc (τ/2) (1-τ/2) :=
  fun x hx => thickening_badSet_subset (μ := μ) (ε := ε) hτ hh hhτ
    (mem_thickening_iff.mpr ⟨x,hx, by simpa using hh⟩)

theorem MeshEstimates.badMesh_subset (he : MeshEstimates μ τ R) (hτ : 0 < τ) :
    badMesh μ τ R ⊆ Icc (τ/2) (1-τ/2) := by
  have hR := he.radius_pos
  exact badSet_subset hτ (by positivity) he.spacing

theorem abs_le_of_horizontalLen_lt_one (hτ : 0 < τ) (ht : τ ≤ 1/4)
    (hv : horizontalLen τ v < 1) : |v| ≤ 3/2 := by
  linarith only [(horizontalLen_lt_one_iff hτ).mp hv, ht]

theorem abs_le_of_parentLen_lt_one (hτ : 0 < τ) (ht : τ ≤ 1/4)
    (hh : 0 < h) (hh' : h ≤ 1/2) (hE : E ⊆ Icc (τ/2) (1-τ/2))
    (hv : parentLen τ h E v < 1) : |v| ≤ 3/2 := by
  rcases (parentLen_lt_one_iff hτ hh).mp hv with hc | hc
  · obtain ⟨x,hx,hd⟩ := mem_thickening_iff.mp hc
    rw [Real.dist_eq] at hd
    have hx' : |x| ≤ 1 := by
      simp only [mem_insert_iff, mem_singleton_iff] at hx
      rcases hx with rfl | rfl <;> norm_num
    have hle : |v| ≤ |v-x| + |x| := by simpa using abs_sub_le v x 0
    linarith only [hle, hd, ht, hx']
  · obtain ⟨x,hx,hd⟩ := mem_thickening_iff.mp hc
    rw [Real.dist_eq] at hd
    obtain ⟨hl,hu⟩ := hE hx
    rw [abs_le]
    constructor <;> linarith only [abs_lt.mp hd, hτ, hh', hl, hu]

theorem MeshEstimates.abs_le_of_short (he : MeshEstimates μ τ R)
    (hτ : 0 < τ) (ht : τ ≤ 1/4)
    (hv : parentLen τ ((R:ℝ)^(-5:ℝ)) (badMesh μ τ R) v < 1) : |v| ≤ 3/2 := by
  have hR := he.radius_pos
  exact abs_le_of_parentLen_lt_one hτ ht (by positivity)
    (by linarith only [he.spacing, ht]) (he.badMesh_subset hτ) hv

theorem parentLen_pos_imp_strict (hτ : 0 < τ) (hh : 0 < h) (hB : B < τ)
    (hv : v ∈ Ioo (0:ℝ) (1+B)) (hp : 0 < parentLen τ h E v) :
    v ∈ Ioo τ (1-τ) ∧ v ∉ E := by
  obtain ⟨ht,he⟩ := (parentLen_pos_iff hτ hh).mp hp
  have hd : τ < dist v 0 := ht.trans_le (infDist_le_dist_of_mem (by simp))
  have hd' : τ < dist v 1 := ht.trans_le (infDist_le_dist_of_mem (by simp))
  rw [Real.dist_eq, sub_zero, abs_of_pos hv.1] at hd
  rw [Real.dist_eq] at hd'
  refine ⟨⟨hd,?_⟩,fun h => (he ⟨v,h⟩).ne' (infDist_zero_of_mem h)⟩
  by_contra! hx
  exact hd'.not_ge (abs_le.mpr (by constructor <;> linarith only [hv.2,hB,hx]))

theorem parentLen_pos_imp (hτ : 0 < τ) (hh : 0 < h) (hB : B < τ)
    (hv : v ∈ Ioo (0:ℝ) (1+B)) (hp : 0 < parentLen τ h E v) :
    v ∈ Icc τ (1-τ) ∧ v ∉ E := by
  obtain ⟨hm,hg⟩ := parentLen_pos_imp_strict hτ hh hB hv hp
  exact ⟨Ioo_subset_Icc_self hm,hg⟩

/-- A positive parent edge at an unmarked weight gives directly the
density change bound of p. 62. -/
theorem f₀_of_parentLen_pos [IsProbabilityMeasure μ] (hμ : ConditionB μ) {v' : ℝ}
    (hτ : 0 < τ) (hh : 0 < h) (hhτ : 4*h ≤ τ) (hv : v ∈ Ioo (0:ℝ) 1)
    (hp : 0 < parentLen τ h (badSet μ τ h ε) v) (hd : |v'-v| ≤ h) :
    Real.exp (-ε) * f₀ μ v ≤ f₀ μ v' := by
  obtain ⟨hw,hg⟩ := parentLen_pos_imp hτ hh hτ (by simpa using hv) hp
  exact f₀_of_notMem_badSet hμ hτ hh hhτ hw hg hd

end LPP.Density
