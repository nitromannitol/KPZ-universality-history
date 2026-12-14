module
public import LPP.Growth.FreeLimitAffine
import Mathlib.Tactic.Ring

/-! The coefficients of the normalized path scores are either zero or the
reciprocal of the normalization. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth.FreeLimit
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {m : ℤ} {p q A : ℝ} {N : ℕ}

private theorem sum_on_subset {S T : Finset Site} (h : T ⊆ S)
    (ω : Site → ℝ) (A : ℝ) :
    (∑ v ∈ S, (if v ∈ T then A⁻¹ else 0) * ω v) = A⁻¹ * ∑ v ∈ T, ω v := by
  rw [Finset.mul_sum, ← Finset.sum_subset h (f := fun v => (if v ∈ T then A⁻¹ else 0) * ω v)
    (fun v _ hv => by simp [hv])]
  exact Finset.sum_congr rfl fun v hv => by simp [hv]

theorem window_affine (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (p q : ℝ) (hm : 0 < m) (N : ℕ) (hA : 0 < A) :
    ∃ (f : WindowPath hm N → Fin (rectangle m N).card → ℝ) (b : WindowPath hm N → ℝ),
      (∀ j i, f j i ∈ Icc (0 : ℝ) A⁻¹) ∧
      (iid μ).map (fun ω => windowValue ω p q hm N / A) =
        (Measure.pi (fun _ : Fin (rectangle m N).card => μ)).map (affineMax f b) := by
  let Y (i : Fin (N+1)) : Site := (i.val, m-1)
  let J := Σ i : Fin (N+1), Path (0,0) (Y i)
  let S := rectangle m N
  let V (j : J) := j.2.extendNorth.departureSites
  let a (j : J) (v : Site) : ℝ := if v ∈ V j then A⁻¹ else 0
  let b (j : J) := (-p * (j.1.val : ℝ) - q * m) / A
  have ha (j : J) (v : Site) : a j v ∈ Icc (0 : ℝ) A⁻¹ := by
    unfold a
    split <;> exact ⟨by first | exact le_rfl | positivity, by first | exact le_rfl | positivity⟩
  have hV (j : J) : V j ⊆ S := by
    intro v hv
    obtain ⟨hl,hu⟩ := j.2.extendNorth.bounds_of_mem_departureSites hv
    have he : north (Y j.1) = ((j.1.val : ℤ),m) := by simp [north,Y]
    rw [he] at hu
    have hj : (j.1.val : ℤ) ≤ N := by exact_mod_cast Nat.le_of_lt_succ j.1.isLt
    exact Finset.mem_product.mpr ⟨Finset.mem_Icc.mpr ⟨hl.1,hu.1.trans hj⟩,
      Finset.mem_Icc.mpr ⟨hl.2,hu.2⟩⟩
  have he (j : J) (ω : Site → ℝ) :
      b j + ∑ v ∈ S, a j v * ω v = j.2.rowScore ω p q / A := by
    unfold a b
    rw [sum_on_subset (hV j), Path.rowScore_eq_centeredDeparture, Path.centeredDeparture,
      j.2.extendNorth.departure_eq_sum_sites]
    simp only [V,Y,north,sub_add_cancel,Int.cast_zero,Int.cast_natCast,sub_zero]
    ring
  have hX (ω : Site → ℝ) (r : ℝ) : windowValue ω p q hm N / A ≤ r ↔
      ∀ j : J, b j + ∑ v ∈ S, a j v * ω v ≤ r := by
    rw [div_le_iff₀ hA, windowValue_le_iff]
    simp_rw [he, div_le_iff₀ hA]
    constructor
    · exact fun h j => (j.2.rowScore_le ω p q).trans (h j.1)
    intro h i
    have hi : ((0,0) : Site) ≤ Y i := ⟨Int.natCast_nonneg _, by dsimp [Y]; omega⟩
    obtain ⟨a',ha'⟩ := exists_optimal_piece ω p q hi
    exact ha'.ge.trans (h ⟨i,a'⟩)
  obtain ⟨f,hf,hf'⟩ := finite_affine (μ := μ) (ι := WindowPath hm N) S a b ha hX
  exact ⟨f,b,hf,hf'⟩

end LPP.Growth.FreeLimit

