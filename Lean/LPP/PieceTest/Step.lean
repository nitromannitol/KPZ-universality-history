module

public import LPP.PieceTest.Good
public import LPP.Frequency.Index
public import LPP.Frequency.Power
public import LPP.Slab.RecordCompare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Comparison with the scale at height one for a dyadic record -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α : ℝ}

private theorem arithmetic {a w A W c N D x y : ℝ} (ha : 0 < A) (hw : 0 < W)
    (hc : 0 < c) (hn : 0 ≤ N) (h : 1+|x|+|y| ≤ N)
    (h₁ : c ≤ a) (h₂ : 1 ≤ w) (he : max (w/W) (a/A) ≤ D) :
    stepCost x y A W ≤ (N/c + 2)*D := by
  obtain ⟨hw',ha'⟩ := max_le_iff.mp he
  rw [stepCost,add_mul]
  refine add_le_add ?_ ?_
  · calc
      _ ≤ N/A := div_le_div_of_nonneg_right h ha.le
      _ = N/c * (c/A) := by field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left
        ((div_le_div_of_nonneg_right h₁ ha.le).trans ha') (by positivity)
  rw [show 2/W = 2*(1/W) by ring]
  exact mul_le_mul_of_nonneg_left ((div_le_div_of_nonneg_right h₂ hw.le).trans hw') (by norm_num)

theorem step_decay (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) :
    ∃ κ H : ℝ, 0 < κ ∧ 0 < H ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ i ∈ records μ p α,
        stepCost (Shape.slope μ p) (price μ p) (F μ p i) (W μ p i) ≤ H*decay κ i := by
  obtain ⟨B,hB,hr⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨κ,_,C,hκ,_,hC,hh⟩ := record_height_power hμ hp₀ hI hα hB
  obtain ⟨c,_,hc,_,hb⟩ := LowerTail.scale_bounds hμ hp₀ hI
  let N := 1+p₁+2*price μ p₀
  have hn : 0 < N := by
    unfold N
    linarith only [label_pos hμ (hp₀.trans_le hI),label_pos hμ (mean_lt_price hμ hp₀)]
  refine ⟨κ,(N/c+2)*C,hκ.1,by positivity,?_⟩
  intro p hp i hi
  have hp' := hp₀.trans_le hp.1
  have hrec := hr p hp ⟨hα.1.le,hα.2.le⟩ hi
  have hd : (1:ℤ) ≤ 2^i := dyadic_pos i
  have h₀ : 0 < (1:ℤ) := by norm_num
  have hu := (hh p hp h₀ (dyadic_pos i) hd hrec).2
  have he : ((↑(1:ℤ):ℝ)/↑((2:ℤ)^i))^κ = decay κ i := by
    rw [decay,neg_mul,Real.rpow_neg (by norm_num),mul_comm κ,Real.rpow_mul (by norm_num),
      Real.rpow_natCast,Int.cast_one,Int.cast_pow,Int.cast_ofNat,one_div,Real.inv_rpow (by positivity)]
  rw [he] at hu
  have hw : 1 ≤ (width μ p h₀:ℝ) := by
    exact_mod_cast (show 1 ≤ width μ p h₀ from widthAt_pos hμ hp' le_rfl)
  have hn' : 1+|Shape.slope μ p|+|price μ p| ≤ N := by
    have hq := label_pos hμ (mean_lt_price hμ hp')
    have hs := abs_sub p (price μ p)
    rw [abs_of_pos (label_pos hμ hp'),abs_of_pos hq] at hs
    rw [abs_of_pos hq,Shape.slope]
    unfold N
    linarith only [hs,hp.2,price_antitone hμ hp₀ hp' hp.1]
  rw [mul_assoc]
  exact arithmetic (F_pos hμ hp' i) (W_pos hμ hp' i) hc hn.le hn'
    (hb p hp (dyadic_pos i) h₀ hd).1 hw hu

end LPP.PieceTest
