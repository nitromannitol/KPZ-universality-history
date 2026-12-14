module

public import LPP.Slab.TreeScaleCost
public import LPP.Slab.TreeScaleStage
public import LPP.Slab.RecordLarge
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Choice of the block size and total tree parameters, pp. 78–79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Shape LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B t : ℝ} {H : ℤ}

private theorem tree_sum_bound {f : ℕ → ℝ} {C : ℝ} {J : ℕ} (hC : 0 ≤ C)
    (hf : ∀ j < J, f j ≤ C * 2^(j+1)) :
    ∑ j ∈ Finset.range J, f j ≤ 2*C * 2^J := by
  have he (k : ℕ) : (∑ j ∈ Finset.range k, C * 2^(j+1)) = 2*C * (2^k-1) := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Finset.sum_range_succ,ih,pow_succ]
      ring
  refine (Finset.sum_le_sum (fun j hj => hf j (Finset.mem_range.mp hj))).trans ?_
  rw [he]
  linarith only [hC]

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
include hμ hp₀ hI

/-- Summing the stage heights. The constants are chosen before t. -/
theorem tree_rows_bound :
    ∃ c C : ℝ, 0 < c ∧ c ≤ 1 ∧ 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      ∀ J : ℕ, (2:ℝ)^J ≤ c * width μ p hH →
        (treeRows μ p J:ℝ) ≤ C * ((2:ℝ)^J / width μ p hH) * H := by
  obtain ⟨c,C,hc,hu,hC,h⟩ := stage_height hμ hp₀ hI
  refine ⟨c,2*C,hc,hu,by positivity,?_⟩
  intro p hp H hH J hw
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  rw [treeRows,Int.cast_sum]
  refine (tree_sum_bound (C := C / width μ p hH * H) (by positivity) ?_).trans_eq (by ring)
  intro j hj
  have hn : (2:ℝ)^(j+1) ≤ c * width μ p hH :=
    (pow_le_pow_right₀ (by norm_num) hj).trans hw
  exact (h p hp hH _ (one_le_pow₀ (by norm_num)) hn).2.trans_eq (by ring)

/-- Displacement from the leftmost start, relative to the contact line. -/
theorem tree_target_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p, ∀ J : ℕ,
      |(treeTarget μ p J:ℝ) - ρ * treeRows μ p J| ≤ C * 2^J := by
  obtain ⟨C,hC,h⟩ := stage_displacement hμ hp₀ hI
  refine ⟨2*C,by positivity,?_⟩
  intro p hp ρ hρ J
  rw [treeTarget,treeRows,Int.cast_sum,Int.cast_sum,Finset.mul_sum,← Finset.sum_sub_distrib]
  refine (Finset.abs_sum_le_sum_abs ..).trans (tree_sum_bound hC.le ?_)
  intro j _
  simpa only [Int.cast_add,Int.cast_natCast,Int.cast_pow,Int.cast_ofNat] using
    (h p hp ρ hρ j).2

/-- Largest dyadic size at most tW. For each fixed positive fraction,
all sufficiently large heights admit at least one stage. -/
theorem tree_size (ht : 0 < t) :
    ∃ H₀ : ℤ, 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      H₀ ≤ H → ∃ J : ℕ, 0 < J ∧ t * width μ p hH / 2 < (2:ℝ)^J ∧
        (2:ℝ)^J ≤ t * width μ p hH := by
  obtain ⟨H₀,hH₀,h⟩ := width_large hμ hp₀ hI (2/t)
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH hlo
  have h₂ := (div_lt_iff₀' ht).mp (h p hp hH hlo)
  obtain ⟨J,hJ,hJ'⟩ := exists_nat_pow_near (le_trans (by norm_num : (1:ℝ) ≤ 2) h₂.le)
    (by norm_num : (1:ℝ) < 2)
  rw [pow_succ] at hJ'
  refine ⟨J,?_,(div_lt_iff₀ (by norm_num : (0:ℝ) < 2)).mpr hJ',hJ⟩
  by_contra! hz
  rw [Nat.eq_zero_of_le_zero hz,pow_zero] at hJ'
  linarith only [h₂,hJ']

/-- All deterministic bounds for joining a dyadic interval of starts.
The constants c and C work simultaneously for every smaller fraction t. -/
theorem tree_parameters (hα : 0 < α) (hB : 1 ≤ B) :
    ∃ c C : ℝ, 0 < c ∧ 1 ≤ C ∧ ∀ t : ℝ, 0 < t → t ≤ c →
      ∃ H₀ : ℤ, 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
        H₀ ≤ H → IsRecord μ p hH α B →
        ∃ J : ℕ, 0 < J ∧ t * width μ p hH / 2 < (2:ℝ)^J ∧
          (2:ℝ)^J ≤ t * width μ p hH ∧ (treeRows μ p J:ℝ) ≤ C * t * H ∧
          treeBudget μ p J ≤ C * costScale μ p hH ∧
          ∀ ρ ∈ contacts μ p, |(treeTarget μ p J:ℝ) - ρ * treeRows μ p J| ≤
            C * t * width μ p hH := by
  obtain ⟨c,K,hc,hc',hK,hk⟩ := tree_rows_bound hμ hp₀ hI
  obtain ⟨D,hD,hd⟩ := tree_target_bound hμ hp₀ hI
  obtain ⟨F,_,hf⟩ := tree_cost_sum hμ hα hB
  let C := max (max 1 K) (max F D)
  have hKC : K ≤ C := (le_max_right ..).trans (le_max_left ..)
  have hFC : F ≤ C := (le_max_left ..).trans (le_max_right ..)
  have hDC : D ≤ C := (le_max_right ..).trans (le_max_right ..)
  refine ⟨c,C,hc,(le_max_left ..).trans (le_max_left ..),?_⟩
  intro t ht htc
  obtain ⟨H₀,hH₀,hs⟩ := tree_size hμ hp₀ hI ht
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH hlo hr
  obtain ⟨J,hJ,hl,hu⟩ := hs p hp hH hlo
  have hp' := hp₀.trans_le hp.1
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hH' : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hu' := hu.trans (mul_le_mul_of_nonneg_right htc hW.le)
  refine ⟨J,hJ,hl,hu,(hk p hp hH J hu').trans ?_,?_,?_⟩
  · have hdiv := (div_le_iff₀ hW).mpr hu
    exact mul_le_mul_of_nonneg_right ((mul_le_mul_of_nonneg_left hdiv hK.le).trans
      (mul_le_mul_of_nonneg_right hKC ht.le)) hH'.le
  · have hw := hu'.trans (mul_le_of_le_one_left hW.le hc')
    exact (hf p hp' hH hr J hw).trans
      (mul_le_mul_of_nonneg_right hFC (costScale_pos hμ hp' hH).le)
  · intro ρ hρ
    rw [mul_assoc]
    exact (hd p hp ρ hρ J).trans ((mul_le_mul_of_nonneg_left hu hD.le).trans
      (mul_le_mul_of_nonneg_right hDC (by positivity)))

end LPP.Slab

