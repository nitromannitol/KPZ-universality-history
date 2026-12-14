module

public import LPP.Slab.MeanWidth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Finitely many interval pairs for the middle block, p. 79

Index the start blocks by their left endpoints and the terminal blocks
by their right endpoints. Keep only pairs containing an admissible pair
of stations.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Shape

private theorem locate_block {N : ℕ} {a i r : ℤ}
    (hi : i ∈ Ico a (a+N*r)) :
    ∃ j ∈ Finset.range N, i ∈ Ico (a+(j:ℤ)*r) (a+j*r+r) := by
  induction N with
  | zero => simp at hi
  | succ N ih =>
    rw [Nat.cast_succ,add_mul,one_mul,← add_assoc] at hi
    by_cases h : i < a+N*r
    · obtain ⟨j,hj,hmem⟩ := ih ⟨hi.1,h⟩
      exact ⟨j,Finset.mem_range.mpr (Nat.lt_succ_of_lt (Finset.mem_range.mp hj)),hmem⟩
    exact ⟨N,Finset.mem_range.mpr (Nat.lt_succ_self N),le_of_not_gt h,hi.2⟩

private theorem block_pairs (P : ℕ → Prop) {W j N : ℕ} {r : ℤ}
    (hW : (W:ℤ) ≤ N*r)
    (hy : ∀ y : ℕ, P y → |(y:ℤ)-j| ≤ N*r) (z : ℤ) :
    ∃ S : Finset (ℤ × ℤ), S.card ≤ N * (3*N) ∧
      (∀ i ∈ Ico z (z+W), ∀ y : ℕ, P y → ∃ w ∈ S,
        i ∈ Ico w.1 (w.1+r) ∧ i+y ∈ Ioc (w.2-r) w.2) ∧
      ∀ w ∈ S, ∃ y : ℕ, P y ∧ |w.2-w.1-y| ≤ 2*r := by
  classical
  let a := z+j-(N:ℤ)*r
  let T := Finset.range N ×ˢ Finset.range (3*N)
  let f (t : ℕ × ℕ) : ℤ × ℤ := (z+t.1*r,a+t.2*r+r-1)
  let Good (w : ℤ × ℤ) := ∃ i ∈ Ico z (z+W), ∃ y : ℕ, P y ∧
    i ∈ Ico w.1 (w.1+r) ∧ i+y ∈ Ioc (w.2-r) w.2
  refine ⟨(T.image f).filter Good,?_,?_,?_⟩
  · refine (Finset.card_filter_le ..).trans (Finset.card_image_le.trans ?_)
    simp [T]
  case refine_3 =>
    intro w hw
    obtain ⟨i,_,y,h,hs,ht⟩ := (Finset.mem_filter.mp hw).2
    rw [mem_Ico] at hs
    rw [mem_Ioc] at ht
    exact ⟨y,h,abs_le.mpr ⟨by omega,by omega⟩⟩
  intro i hi y h
  have hd := abs_le.mp (hy y h)
  obtain ⟨l,hl,hi'⟩ := locate_block (N := N)
    (show i ∈ Ico z (z+N*r) from ⟨hi.1,hi.2.trans_le (by omega)⟩)
  have hiy : i+y ∈ Ico a (a+((3*N:ℕ):ℤ)*r) := by
    rw [Nat.cast_mul,Nat.cast_ofNat,mul_assoc]
    rw [mem_Ico] at hi
    unfold a
    constructor <;> omega
  obtain ⟨k,hk,hy'⟩ := locate_block (N := 3*N) hiy
  let w := f (l,k)
  have hs : i ∈ Ico w.1 (w.1+r) := hi'
  have ht : i+y ∈ Ioc (w.2-r) w.2 := by
    rw [mem_Ico] at hy'
    change i+y ∈ Ioc (a+k*r+r-1-r) (a+k*r+r-1)
    constructor <;> omega
  exact ⟨w,Finset.mem_filter.mpr ⟨Finset.mem_image.mpr
    ⟨(l,k),Finset.mem_product.mpr ⟨hl,hk⟩,rfl⟩,i,hi,y,h,hs,ht⟩,hs,ht⟩

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ D K : ℝ}

/-- Cover all admissible pairs using a uniformly bounded number of
two-block tests. Each surviving test has a displacement witness. -/
theorem pair_cover (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hD : 1 ≤ D) (hK : 1 ≤ K) :
    ∃ M : ℕ, ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      ∀ J : ℕ, (width μ p hH:ℝ) ≤ K*(2:ℝ)^J → ∀ z : ℤ,
      ∃ S : Finset (ℤ × ℤ), S.card ≤ M ∧
        (∀ i ∈ Ico z (z+width μ p hH), ∀ y : ℕ,
          H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH → ∃ w ∈ S,
          i ∈ Ico w.1 (w.1+2^J) ∧ i+y ∈ Ioc (w.2-2^J) w.2) ∧
        ∀ w ∈ S, ∃ y : ℕ, H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH ∧
          |w.2-w.1-y| ≤ 2*(2:ℤ)^J := by
  obtain ⟨C,hC,h⟩ := sublevel_firstMin hμ hp₀ hI hD
  let N := ⌈C*K⌉₊
  refine ⟨N*(3*N),?_⟩
  intro p hp H hH J hW z
  have hN : C*K ≤ N := Nat.le_ceil _
  have hu : C * width μ p hH ≤ (N:ℝ)*(2:ℝ)^J := by
    refine (mul_le_mul_of_nonneg_left hW (zero_le_one.trans hC)).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right hN (by positivity)
  have hw := hW.trans (mul_le_mul_of_nonneg_right
    ((le_mul_of_one_le_left (zero_le_one.trans hK) hC).trans hN) (by positivity))
  refine block_pairs (fun y : ℕ => H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH)
    (j := firstMin μ p hH) (N := N) (r := (2:ℤ)^J) (by exact_mod_cast hw) ?_ z
  intro y hy
  exact_mod_cast (h p hp hH y hy).trans hu

end LPP.Slab
