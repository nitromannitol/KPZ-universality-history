module

public import LPP.LocalKernel.Block
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Summing over the first successful block, p. 95 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity Shape LowerTail Directional Contact Slab
open scoped Classical


variable {Ω : Type*} [MeasurableSpace Ω] {ξ : Measure Ω} [IsProbabilityMeasure ξ]
    {J : ℕ} {H : Set Ω} {F : ℕ → Set Ω} {a C L : ℝ} {b : ℕ → ℝ} {B : ℝ≥0∞}

def previous (F : ℕ → Set Ω) (i : ℕ) : Set Ω :=
  if i = 0 then univ else F (i-1)

omit [IsProbabilityMeasure ξ] in
theorem first_success (hJ : 2 ≤ J)
    (hs : ∀ i < J, ξ (previous F i ∩ (H \ F i)) ≤ ENNReal.ofReal (C*b i)*B)
    (hf : ξ (F (J-1) ∩ H) ≤ ENNReal.ofReal (C*a)*B)
    (hC : 0 ≤ C) (ha : 0 ≤ a) (hb : ∀ i < J, 0 ≤ b i)
    (hl : (∑ i ∈ Finset.range J, b i) + a ≤ L) :
    ξ H ≤ ENNReal.ofReal (C*L)*B := by
  let S (i : ℕ) := previous F i ∩ (H \ F i)
  have hsub : H ⊆ (⋃ i ∈ Finset.range J, S i) ∪ (F (J-1) ∩ H) := by
    intro ω hω
    by_cases he : ω ∈ F (J-1)
    · exact Or.inr ⟨he,hω⟩
    have hex : ∃ i, ω ∉ F i := ⟨_,he⟩
    have hi := Nat.find_min' hex he
    refine Or.inl (mem_iUnion₂.mpr ⟨Nat.find hex,Finset.mem_range.mpr (by omega),
      ?_,hω,Nat.find_spec hex⟩)
    unfold previous
    split
    · exact mem_univ ω
    exact not_not.mp (Nat.find_min hex (by omega : Nat.find hex - 1 < Nat.find hex))
  refine (measure_mono hsub).trans ((measure_union_le ..).trans
    ((add_le_add ((measure_biUnion_finset_le _ S).trans
      (Finset.sum_le_sum (fun i hi => hs i (Finset.mem_range.mp hi)))) hf).trans ?_))
  have hpos (i : ℕ) (hi : i ∈ Finset.range J) :=
    mul_nonneg hC (hb i (Finset.mem_range.mp hi))
  rw [← Finset.sum_mul,← ENNReal.ofReal_sum_of_nonneg hpos,← add_mul,
    ← ENNReal.ofReal_add (Finset.sum_nonneg hpos) (mul_nonneg hC ha),← Finset.mul_sum,
    ← mul_add]
  exact mul_le_mul_left (ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left hl hC)) _

/-- Preserve the probability of a previous failure when conditioning on
all the other layers. -/
theorem keep_probability {M m x y : ℝ} {G : Set Ω}
    (h : ξ H ≤ ENNReal.ofReal x * B * ξ G)
    (hg : ξ.real G ≤ m*y) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hle : x*m ≤ M) :
    ξ H ≤ ENNReal.ofReal (M*y) * B := by
  refine h.trans ?_
  rw [mul_right_comm]
  have h' : ξ G ≤ ENNReal.ofReal (m*y) := by
    exact (ofReal_measureReal (measure_ne_top _ _)).symm.le.trans (ENNReal.ofReal_le_ofReal hg)
  refine mul_le_mul_left ((mul_le_mul_right h' _).trans ?_) _
  rw [← ENNReal.ofReal_mul hx,← mul_assoc]
  exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right hle hy)

end LPP.LocalKernel
