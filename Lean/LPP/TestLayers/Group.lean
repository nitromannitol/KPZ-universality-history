module

public import LPP.TestLayers.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Disjoint groups of layers around a fixed report vertex, p. 118 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical

namespace LPP.TestLayers
open BlockDensity RewardTubes RewardTrial Annulus Real Priced

/-- Split at half-open intervals in layer coordinates. The center group also
counts the central strip from u−1 to u+1. -/
def group (u : ℤ) (m : ℕ) : Set Site :=
  layers (u-2^(m+1)) (u-2^m) ∪ layers (u+2^m) (u+2^(m+1)) ∪
    {z | m = 0 ∧ z ∈ layers (u-1) (u+1)}

theorem disjoint_group (u : ℤ) {m j : ℕ} (h : m < j) :
    Disjoint (group u m) (group u j) := by
  have h₁ := pow_le_pow_right₀ (by norm_num : (1:ℤ) ≤ 2) h
  have h₂ := pow_le_pow_right₀ (by norm_num : (1:ℤ) ≤ 2) (Nat.le_succ m)
  have h₃ : (1:ℤ) ≤ 2^m := one_le_pow₀ (by norm_num)
  have h₄ : (1:ℤ) ≤ 2^j := one_le_pow₀ (by norm_num)
  refine disjoint_left.mpr fun z hm hj => ?_
  simp only [group,mem_union,mem_ofPred_eq,layers,mem_Ioc] at hm hj
  omega

/-- The shifted lag is positive on every nonempty piece and is injective in
either index while the other is held fixed. -/
def lag (i m : ℕ) : ℕ := i+5-m

def pieces (i : ℕ) : Finset ℕ := Finset.range (i+5)

theorem mem_pieces {i m : ℕ} : m ∈ pieces i ↔ m ≤ i+4 := by
  rw [pieces,Finset.mem_range]
  omega

theorem lag_pos {i m : ℕ} (hm : m ∈ pieces i) : 0 < lag i m := by
  rw [mem_pieces] at hm
  unfold lag
  omega

theorem lag_sum (i : ℕ) : ∑ m ∈ pieces i, exp (-(lag i m:ℝ)) ≤ 2 := by
  have hi : Set.InjOn (lag i) (pieces i : Set ℕ) := by
    intro a ha b hb he
    have hu := mem_pieces.mp ha
    have hv := mem_pieces.mp hb
    unfold lag at he
    omega
  rw [← Finset.sum_image (f := fun l : ℕ => exp (-(l:ℝ))) hi]
  apply le_trans _ (geometric (i+6))
  refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun _ _ _ => (exp_pos _).le)
  intro l hl
  obtain ⟨m,_,rfl⟩ := Finset.mem_image.mp hl
  rw [Finset.mem_range,lag]
  omega

def share (η : ℝ) (l : ℕ) : ℝ := η/2 * exp (-(l:ℝ))

theorem share_pos {η : ℝ} (h : 0 < η) (l : ℕ) : 0 < share η l :=
  mul_pos (half_pos h) (exp_pos _)

theorem share_sum {η : ℝ} (h : 0 < η) (i : ℕ) :
    ∑ m ∈ pieces i, share η (lag i m) ≤ η := by
  unfold share
  rw [← Finset.mul_sum]
  exact (mul_le_mul_of_nonneg_left (lag_sum i) (half_pos h).le).trans_eq (div_mul_cancel₀ _ two_ne_zero)

theorem fail_subset {μ : Measure ℝ} [IsProbabilityMeasure μ] {U : Set Site} {η : ℝ}
    {i : ℕ} {E : Set ArrayEnv} {P : ℕ → Set ArrayEnv} (hη : 0 < η)
    (h : E ⊆ ⋃ m ∈ pieces i, P m) :
    fail μ U η E ⊆ ⋃ m ∈ pieces i, fail μ U (share η (lag i m)) (P m) := by
  intro ω hω
  by_contra hx
  have hp (m) (hm : m ∈ pieces i) := not_fail.mp
    (show ω ∉ fail μ U (share η (lag i m)) (P m) from
      fun he => hx (mem_iUnion₂.mpr ⟨m,hm,he⟩))
  apply (not_fail.mpr ?_) hω
  constructor
  · intro he
    obtain ⟨m,hm,h'⟩ := mem_iUnion₂.mp (h he)
    exact (hp m hm).1 h'
  have hs : test U ω E ⊆ ⋃ m ∈ pieces i, test U ω (P m) := by
    intro α ha
    obtain ⟨m,hm,h'⟩ := mem_iUnion₂.mp (h ha)
    exact mem_iUnion₂.mpr ⟨m,hm,h'⟩
  exact (measureReal_mono hs (measure_ne_top _ _)).trans
    ((measureReal_biUnion_finset_le _ _).trans
      ((Finset.sum_le_sum fun m hm => (hp m hm).2).trans (share_sum hη i)))

end LPP.TestLayers
