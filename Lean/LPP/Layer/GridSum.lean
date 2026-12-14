module

public import LPP.Frequency.Rounding
import Mathlib.Analysis.PSeries
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Summing over strips and dyadic durations, pp. 88–89 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open LowerTail Slab Growth Frequency Real
open scoped Classical

def stripWeight (l : ℤ) := 1 / (2+|(l:ℝ)|)^2

theorem stripWeight_pos (l : ℤ) : 0 < stripWeight l := by unfold stripWeight; positivity

theorem stripWeight_sum : Summable stripWeight := by
  have h := (summable_one_div_nat_pow (p:=2) |>.mpr (by norm_num)).comp_injective
    (show Function.Injective (fun i : ℕ => 2+i) from fun _ _ h => Nat.add_left_cancel h)
  rw [summable_int_iff_summable_nat_and_neg]
  constructor <;> simpa [stripWeight,Function.comp_def] using h

def stripMass := ∑' l, stripWeight l

theorem stripMass_pos : 0 < stripMass :=
  stripWeight_sum.tsum_pos (fun l => (stripWeight_pos l).le) 0 (stripWeight_pos 0)

variable {Ω : Type*} [MeasurableSpace Ω] (ξ : Measure Ω) [IsProbabilityMeasure ξ]

theorem strip_bound (E : ℤ → Set Ω) {t : ℝ} (ht : 0 ≤ t)
    (he : ∀ l, ξ.real (E l) ≤ t * stripWeight l) :
    ξ.real (⋃ l, E l) ≤ t * stripMass := by
  have h := stripMass_pos
  apply (ENNReal.ofReal_le_ofReal_iff (by positivity : 0 ≤ t * stripMass)).mp
  rw [ofReal_measureReal,stripMass,← tsum_mul_left,
    ENNReal.ofReal_tsum_of_nonneg (fun l => mul_nonneg ht (stripWeight_pos l).le)
      (stripWeight_sum.mul_left t)]
  refine (measure_iUnion_le E).trans (tsum_le_tsum fun l => ?_)
  rw [← ofReal_measureReal (measure_ne_top ξ (E l))]
  exact ENNReal.ofReal_le_ofReal (he l)

theorem duration_sum {T : ℤ} (hT : 0 < T) :
    ∑ i ∈ Finset.range (dyadicIndex T+1), (((2:ℤ)^i:ℤ):ℝ)/(T:ℝ) ≤ 2 := by
  have h (j : ℕ) : (∑ i ∈ Finset.range (j+1), (2:ℝ)^i) ≤ 2 * 2^j := by
    induction j with
    | zero => norm_num
    | succ j ih =>
      rw [Finset.sum_range_succ,pow_succ]
      linarith only [ih]
  have ht := (dyadicIndex_cast hT).1
  rw [← Finset.sum_div,div_le_iff₀ (Int.cast_pos.mpr hT)]
  push_cast at ht ⊢
  linarith only [ht,h (dyadicIndex T)]

theorem grid_sum {T : ℤ} (hT : 0 < T) (E : ℕ → ℤ → Set Ω)
    {t : ℝ} (ht : 0 ≤ t)
    (he : ∀ j : ℕ, (2:ℤ)^j ≤ T → ∀ l : ℤ,
      ξ.real (E j l) ≤ t * ((((2:ℤ)^j:ℤ):ℝ)/T) * stripWeight l) :
    ξ.real (⋃ j ∈ Finset.range (dyadicIndex T+1), ⋃ l, E j l) ≤ 2*t*stripMass := by
  refine (measureReal_biUnion_finset_le _ (fun j => ⋃ l, E j l)).trans ?_
  have hj (j : ℕ) (hj : j ∈ Finset.range (dyadicIndex T+1)) : (2:ℤ)^j ≤ T :=
    (pow_le_pow_right₀ (by norm_num)
      (Nat.le_of_lt_succ (Finset.mem_range.mp hj))).trans (dyadicIndex_bounds hT).1
  refine (Finset.sum_le_sum (s := Finset.range (dyadicIndex T+1)) fun j h =>
    strip_bound ξ (E j) (by positivity) (he j (hj j h))).trans ?_
  rw [← Finset.sum_mul,← Finset.mul_sum,mul_comm 2 t]
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (duration_sum hT) ht)
    stripMass_pos.le

end LPP.Layer
