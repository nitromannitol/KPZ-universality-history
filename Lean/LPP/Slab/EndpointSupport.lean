module

public import LPP.Growth.FreeLimitAffine
public import LPP.Growth.FreeLimitSize
public import LPP.Support.Lemma
import Mathlib.Tactic.Ring

/-! # Upper support of limits at a fixed endpoint, p. 78

The dimension can use the same linear cutoff for the terminal column
as in the free case. At a single endpoint the path maximum is finite
without truncating the random variable.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Slab
open LowerTail Shape Growth.FreeLimit

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {m : ℤ} {A : ℝ}

/-- The paths with the prescribed terminal column. -/
def EndpointPath (_hm : 0 < m) (y : ℕ) := Path (0,0) ((y:ℤ),m-1)

instance (hm : 0 < m) (y : ℕ) : Fintype (EndpointPath hm y) :=
  Fintype.ofFinite (Path (0,0) ((y:ℤ),m-1))

instance (hm : 0 < m) (y : ℕ) : Nonempty (EndpointPath hm y) :=
  Path.nonempty_iff.mpr ⟨Int.natCast_nonneg _,by dsimp; omega⟩

/-- Independent coordinates are indexed by a finite rectangle containing
every path. A path has coefficient 1/A on its counted sites and zero elsewhere. -/
theorem endpoint_affine (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (p q : ℝ) (hm : 0 < m) {y N : ℕ} (hy : y ≤ N) (hA : 0 < A) :
    ∃ (f : EndpointPath hm y → Fin (rectangle m N).card → ℝ) (b : EndpointPath hm y → ℝ),
      (∀ j i, f j i ∈ Icc (0:ℝ) A⁻¹) ∧
      (iid μ).map (fun ω => endpointValue ω p q hm (Int.natCast_nonneg y) / A) =
        (Measure.pi (fun _ : Fin (rectangle m N).card => μ)).map (affineMax f b) := by
  let J := Path (0,0) ((y:ℤ),m-1)
  let S := rectangle m N
  let V (j : J) := j.extendNorth.departureSites
  let a (j : J) (v : Site) : ℝ := if v ∈ V j then A⁻¹ else 0
  let b (_ : J) := (-p * y - q * m) / A
  have ha (j : J) (v : Site) : a j v ∈ Icc (0:ℝ) A⁻¹ := by
    unfold a
    split <;> exact ⟨by first | exact le_rfl | positivity, by first | exact le_rfl | positivity⟩
  have hV (j : J) : V j ⊆ S := by
    intro v hv
    obtain ⟨hl,hu⟩ := j.extendNorth.bounds_of_mem_departureSites hv
    rw [show north ((y:ℤ),m-1) = ((y:ℤ),m) by simp [north]] at hu
    exact Finset.mem_product.mpr ⟨Finset.mem_Icc.mpr ⟨hl.1,hu.1.trans (Int.ofNat_le.mpr hy)⟩,
      Finset.mem_Icc.mpr ⟨hl.2,hu.2⟩⟩
  have he (j : J) (ω : Site → ℝ) :
      b j + ∑ v ∈ S, a j v * ω v = j.rowScore ω p q / A := by
    have hs : ∑ v ∈ S, a j v * ω v = A⁻¹ * ∑ v ∈ V j, ω v := by
      rw [Finset.mul_sum, ← Finset.sum_subset (hV j) (f := fun v => a j v * ω v)
        (fun v _ hv => by simp [a,hv])]
      exact Finset.sum_congr rfl fun v hv => by simp [a,hv]
    rw [hs,Path.rowScore_eq_centeredDeparture, Path.centeredDeparture,
      j.extendNorth.departure_eq_sum_sites]
    simp only [V,b,north,sub_add_cancel,Int.cast_zero,Int.cast_natCast,sub_zero]
    ring
  have hX (ω : Site → ℝ) (r : ℝ) :
      endpointValue ω p q hm (Int.natCast_nonneg y) / A ≤ r ↔
        ∀ j : J, b j + ∑ v ∈ S, a j v * ω v ≤ r := by
    simp_rw [he, div_le_iff₀ hA]
    constructor
    · exact fun h j => (j.rowScore_le ω p q).trans h
    intro h
    have hi : ((0,0) : Site) ≤ ((y:ℤ),m-1) := ⟨Int.natCast_nonneg _,by dsimp; omega⟩
    obtain ⟨j,hj⟩ := exists_optimal_piece ω p q hi
    exact hj.ge.trans (h j)
  obtain ⟨f,hf,hf'⟩ := finite_affine (μ := μ) (ι := EndpointPath hm y) S a b ha hX
  exact ⟨f,b,hf,hf'⟩

/-- Every nonconstant weak limit of endpoint scores divided by their
height's cost scale has unbounded upper support. -/
theorem endpoint_support {p₀ p₁ C : ℝ} {p : ℕ → ℝ} {m : ℕ → ℤ} {y : ℕ → ℕ}
    (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hp : ∀ n, p n ∈ Icc p₀ p₁) (hm : ∀ n, 0 < m n)
    (ht : Tendsto m atTop atTop) (hC : 0 < C) (hy : ∀ n, (y n:ℝ) ≤ C * m n)
    {ν : ℕ → ProbabilityMeasure ℝ} {Q : ProbabilityMeasure ℝ}
    (hν : ∀ n, (ν n : Measure ℝ) = (iid μ).map (fun ω =>
      endpointValue ω (p n) (price μ (p n)) (hm n) (Int.natCast_nonneg (y n)) /
        costScale μ (p n) (hm n)))
    (hlim : Tendsto ν atTop (𝓝 Q)) (hQ : ¬ ∃ a : ℝ, ∀ᵐ x ∂(Q : Measure ℝ), x = a) :
    ∀ F : ℝ, 0 < (Q : Measure ℝ).real (Ioi F) := by
  have hA (n) := costScale_pos hμ (hp₀.trans_le (hp n).1) (hm n)
  have hcut (n) : y n ≤ cutoff C (m n) :=
    Nat.cast_le.mp ((hy n).trans (Nat.le_ceil _))
  choose f b hcoef hmap using fun n =>
    endpoint_affine μ (p n) (price μ (p n)) (hm n) (hcut n) (hA n)
  have hd := small_dimension hμ hp₀ hI hp hm ht hC
  exact (Support.lemma_5_1 (ι := fun n => EndpointPath (hm n) (y n))
    hμ (fun n => inv_nonneg.mpr (hA n).le) hd f b hcoef
    (fun n => (hν n).trans (hmap n)) hlim hQ).2

end LPP.Slab
