module

public import LPP.Annulus.Tilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A tail bound for the total cost of disjoint annuli, p. 112 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Real

/-- Cost k has a geometric envelope, uniformly over the annuli.
The uniform envelope avoids a separate moment limit at the truncation. -/
structure Cost (μ : Measure ℝ) [IsProbabilityMeasure μ] (D : Set Site) (A : ℝ)
    (f : ArrayEnv → ℕ) : Prop where
  bound : ∃ K : ℕ, ∀ ω, f ω < K
  measurable : Measurable f
  local_eq : ∀ ω η, (∀ z ∈ D, ω z = η z) → f ω = f η
  tail : ∀ k : ℕ, (iid μ).real {ω | f ω = k} ≤ 2*exp (-(A+1)*k)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {S : Finset ℕ} {D : ℕ → Set Site}
    {f : ℕ → ArrayEnv → ℕ} {A : ℝ}

theorem reads_sum (h : ∀ i ∈ S, Cost μ (D i) A (f i)) (t : ℝ) :
    Reads (⋃ i ∈ S, D i) {ω | t ≤ ∑ i ∈ S, (f i ω:ℝ)} := by
  constructor
  · exact measurableSet_le measurable_const (Finset.measurable_fun_sum _ fun i hi =>
      (measurable_of_countable (f:=fun k : ℕ => (k:ℝ))).comp (h i hi).measurable)
  intro ω η he
  have hm : (∑ i ∈ S, (f i ω:ℝ)) = ∑ i ∈ S, (f i η:ℝ) :=
    Finset.sum_congr rfl fun i hi => congrArg Nat.cast
      ((h i hi).local_eq _ _ fun z hz => he z (mem_iUnion₂.mpr ⟨i,hi,hz⟩))
  simp only [mem_ofPred,hm]

theorem geometric (n : ℕ) :
    ∑ i ∈ Finset.range n, exp (-(i:ℝ)) ≤ 2 := by
  have hh : exp (-1) ≤ 1/2 := by
    rw [exp_neg,← one_div]
    exact one_div_le_one_div_of_le (by norm_num) (by linarith only [Real.add_one_le_exp 1])
  have h (k : ℕ) : (∑ i ∈ Finset.range k, exp (-(i:ℝ))) + 2*exp (-(k:ℝ)) ≤ 2 := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Finset.sum_range_succ,Nat.cast_succ,neg_add,exp_add]
      linarith only [ih,mul_le_mul_of_nonneg_left hh (exp_pos (-(k:ℝ))).le]
  linarith only [h n,exp_pos (-(n:ℝ))]

/-- Peel off one annulus at a time. The remaining sum reads disjoint sites,
so its tail probability multiplies the probability of the peeled cost. -/
theorem sum_tail (hA : 0 < A) (h : ∀ i ∈ S, Cost μ (D i) A (f i))
    (hd : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → Disjoint (D i) (D j)) (t : ℝ) :
    (iid μ).real {ω | t ≤ ∑ i ∈ S, (f i ω:ℝ)} ≤ 4^S.card * exp (-A*t) := by
  induction S using Finset.induction_on generalizing t with
  | empty =>
    by_cases ht : t ≤ 0
    · rw [Finset.card_empty,pow_zero,one_mul]
      exact measureReal_le_one.trans (one_le_exp_iff.mpr (mul_nonneg_of_nonpos_of_nonpos (neg_nonpos.mpr hA.le) ht))
    simp [ht,(exp_pos _).le]
  | @insert i S hi ih =>
    have hh := h i (Finset.mem_insert_self ..)
    have hr : ∀ j ∈ S, Cost μ (D j) A (f j) := fun j hj => h j (Finset.mem_insert_of_mem hj)
    have ht := ih hr (fun j hj k hk => hd j (Finset.mem_insert_of_mem hj) k
      (Finset.mem_insert_of_mem hk))
    have hdis : Disjoint (D i) (⋃ j ∈ S, D j) := by
      refine disjoint_iUnion_right.mpr fun j => disjoint_iUnion_right.mpr fun hj => ?_
      exact hd i (Finset.mem_insert_self ..) j (Finset.mem_insert_of_mem hj)
        (fun he => hi (he ▸ hj))
    let E (k : ℕ) := {ω | f i ω = k} ∩ {ω | t-k ≤ ∑ j ∈ S, (f j ω:ℝ)}
    obtain ⟨K,hK⟩ := hh.bound
    have hs : {ω | t ≤ ∑ j ∈ insert i S, (f j ω:ℝ)} ⊆ ⋃ k ∈ Finset.range K, E k := by
      intro ω hω
      rw [mem_ofPred,Finset.sum_insert hi] at hω
      exact mem_iUnion₂.mpr ⟨_,Finset.mem_range.mpr (hK ω),rfl,sub_le_iff_le_add'.mpr hω⟩
    have hb (k : ℕ) : (iid μ).real (E k) ≤ 2*4^S.card * exp (-A*t) * exp (-(k:ℝ)) := by
      have he : Reads (D i) {ω | f i ω = k} :=
        ⟨measurableSet_eq_fun hh.measurable measurable_const,fun ω η he => by
          simp only [mem_ofPred,hh.local_eq ω η he]⟩
      unfold E
      rw [he.inter_real μ (reads_sum hr _) hdis]
      refine (mul_le_mul (hh.tail k) (ht (t-k)) measureReal_nonneg (by positivity)).trans_eq ?_
      rw [mul_mul_mul_comm,← exp_add,mul_assoc (2*4^S.card),← exp_add]
      congr 2
      ring
    refine (measureReal_mono hs (measure_ne_top _ _)).trans ((measureReal_biUnion_finset_le _ _).trans
      ((Finset.sum_le_sum (fun k _ => hb k)).trans ?_))
    rw [← Finset.mul_sum,Finset.card_insert_of_notMem hi,pow_succ]
    refine (mul_le_mul_of_nonneg_left (geometric K) (by positivity)).trans_eq ?_
    ring

end LPP.Annulus
