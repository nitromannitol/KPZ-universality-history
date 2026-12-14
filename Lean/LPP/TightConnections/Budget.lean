module

public import LPP.TightConnections.Scales
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.PSeries
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A summable budget for the inverse duration bins, p. 145 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.TightGrid

open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b v R Y : ℝ}
  {ω : Site → ℝ} {s t : ℤ} {N : ℕ} {a z : Site}

namespace Connection

variable {D c χ ε Z : ℝ}

private theorem inverse_power (hZ : 1 ≤ Z) (hχ : 0 < χ) (k : ℕ) :
    ((k:ℝ)+1)^4 ≤ ((level Z k)^χ)^(48/χ) := by
  have h := zero_le_one.trans (level_one hZ k)
  have h₁ : ((k:ℝ)+1)^(1/12:ℝ) ≤ level Z k :=
    le_mul_of_one_le_left (by positivity) hZ
  rw [← Real.rpow_mul h,show χ*(48/χ) = 48 by field_simp]
  refine le_trans ?_ (Real.rpow_le_rpow (by positivity) h₁ (by norm_num))
  rw [← Real.rpow_mul (by positivity),show (1/12:ℝ)*48 = (4:ℕ) by norm_num,Real.rpow_natCast]

def weight (k : ℕ) := 1 / ((k:ℝ)+1)^2

theorem weight_sum : Summable weight := by
  have h := (Real.summable_one_div_nat_pow (p:=2) |>.mpr (by norm_num)).comp_injective
    (show Function.Injective (fun n : ℕ => n+1) from fun _ _ h => Nat.add_right_cancel h)
  unfold weight
  simpa only [Function.comp_def,Nat.cast_add,Nat.cast_one] using! h

theorem weight_pos (k : ℕ) : 0 < weight k := by unfold weight; positivity

theorem budget (hD : 0 < D) (hc : 0 < c) (hχ : 0 < χ) (hε : 0 < ε) :
    ∃ Z : ℝ, 1 ≤ Z ∧ ∀ k : ℕ,
      ((indices k).card:ℝ)^2 * (D * Real.exp (-c*(level Z k)^χ)) ≤ ε * weight k := by
  have ht := tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (48/χ) c hc
  obtain ⟨y,hy⟩ := eventually_atTop.mp
    (ht.eventually_lt_const (by positivity : 0 < ε/(25*D)))
  obtain ⟨Z,hZ,hZ'⟩ := ((eventually_ge_atTop (1:ℝ)).and
    ((tendsto_rpow_atTop hχ).eventually (eventually_ge_atTop y))).exists
  refine ⟨Z,hZ,?_⟩
  intro k
  have hZ₀ := zero_lt_one.trans_le hZ
  have h : Z ≤ level Z k := le_mul_of_one_le_right hZ₀.le
    (Real.one_le_rpow (by simp) (by norm_num))
  have h₁ := hy _ (hZ'.trans (Real.rpow_le_rpow hZ₀.le h hχ.le))
  have h₂ := (mul_le_mul_of_nonneg_right (inverse_power hZ hχ k)
    (Real.exp_pos _).le).trans h₁.le
  have hs : ((indices k).card:ℝ)^2 ≤ (5*((k:ℝ)+1))^2 := by
    rw [card_indices]
    push_cast
    exact pow_le_pow_left₀ (by positivity) (by linarith only [Nat.cast_nonneg (α:=ℝ) k]) _
  refine (mul_le_mul_of_nonneg_right hs (by positivity)).trans ?_
  rw [weight,← mul_div_assoc,mul_one,le_div_iff₀ (by positivity)]
  linarith only [(le_div_iff₀ (by positivity)).mp h₂]

theorem union (hD : 0 < D) (hc : 0 < c) (hχ : 0 < χ) (hε : 0 < ε) :
    ∃ Z : ℝ, 1 ≤ Z ∧ ∀ {Ω : Type} [MeasurableSpace Ω]
      (ξ : Measure Ω) [IsProbabilityMeasure ξ] (E : ℕ → ℤ → ℤ → Set Ω),
      (∀ k i j, ξ.real (E k i j) ≤ D*Real.exp (-c*(level Z k)^χ)) →
      ξ.real (⋃ k, ⋃ i ∈ indices k, ⋃ j ∈ indices k, E k i j) ≤ ε := by
  have hp := weight_sum.tsum_pos (fun k => (weight_pos k).le) 0 (weight_pos 0)
  let t := ε / ∑' k, weight k
  have ht : 0 < t := div_pos hε hp
  obtain ⟨Z,hZ,hb⟩ := budget hD hc hχ ht
  refine ⟨Z,hZ,?_⟩
  intro Ω _ ξ _ E he
  have h (k : ℕ) : ξ.real (⋃ i ∈ indices k, ⋃ j ∈ indices k, E k i j) ≤ t * weight k := by
    refine (measureReal_biUnion_finset_le _ _).trans (le_trans ?_ (hb k))
    refine le_trans (Finset.sum_le_sum (s:=indices k) (fun i _ =>
      (measureReal_biUnion_finset_le _ _).trans
        (Finset.sum_le_sum (s:=indices k) (fun j _ => he k i j)))) ?_
    simp only [Finset.sum_const,nsmul_eq_mul,sq,mul_assoc,le_refl]
  have heq : ε = ∑' k, t*weight k := by
    rw [tsum_mul_left,div_mul_cancel₀ _ hp.ne']
  apply (ENNReal.ofReal_le_ofReal_iff hε.le).mp
  rw [ofReal_measureReal,heq,ENNReal.ofReal_tsum_of_nonneg
    (fun k => mul_nonneg ht.le (weight_pos k).le) (weight_sum.mul_left t)]
  refine (measure_iUnion_le _).trans (tsum_le_tsum fun k => ?_)
  rw [← ofReal_measureReal (measure_ne_top ξ _)]
  exact ENNReal.ofReal_le_ofReal (h k)

end Connection

end LPP.TightGrid
