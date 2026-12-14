module

public import LPP.ParabolicBox.Links
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Summing the probabilities of failed links, p. 148 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.ParabolicBox
open Landscape

variable {ν : ProbabilityMeasure Landscape.Field} {M : Landscape.Field}
  {h p b x y z s t u a A C c : ℝ}

variable {F : Landscape.Field → Landscape.Field}

theorem PointTail.failure (ht : PointTail ν F C c) (hst : s < t) (x y : ℝ) (ha : 1 ≤ a) :
    (ν : Measure Landscape.Field).real {M | ¬ test (F M) hst x y a} ≤ C*Real.exp (-c*a) := by
  simpa only [test,not_le] using ht hst x y a ha

theorem PointTail.edge (ht : PointTail ν F C c) (s : ℝ) (ha : 1 ≤ a) (hA : 0 ≤ A)
    (j i : ℕ) : (ν : Measure Landscape.Field).real {M | ¬ edges (F M) s a A j i} ≤
      2*(C*Real.exp (-c*(a+A*j))) := by
  have hh := ha.trans (le_add_of_nonneg_right (by positivity : 0 ≤ A*j))
  rw [two_mul]
  refine le_trans ?_ ((measureReal_union_le _ _).trans (add_le_add
    (ht.failure (left_lt s j) (node (j+1) i) (node j (i/8)) hh)
    (ht.failure (right_lt s j) (node j (i/8)) (node (j+1) i) hh)))
  exact measureReal_mono (fun _ h => not_and_or.mp h)

theorem geometric_union {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (E : ℕ → Set Ω) (hC : 0 < C)
    (he : ∀ j : ℕ, P.real (E j) ≤ C*(1/2:ℝ)^j) :
    P.real (⋃ j, E j) ≤ 2*C := by
  have hg : HasSum (fun j : ℕ => C*(1/2:ℝ)^j) (2*C) := by
    convert (hasSum_geometric_of_lt_one (by norm_num : (0:ℝ) ≤ 1/2)
      (by norm_num : (1/2:ℝ)<1)).mul_left C using 1
    ring
  have hu : P (⋃ j, E j) ≤ ENNReal.ofReal (2*C) := by
    rw [← hg.tsum_eq,ENNReal.ofReal_tsum_of_nonneg (fun _ => by positivity) hg.summable]
    refine (measure_iUnion_le E).trans (tsum_le_tsum fun j => ?_)
    exact (ENNReal.ofReal_toReal (measure_ne_top _ _)).symm.le.trans
      (ENNReal.ofReal_le_ofReal (he j))
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top hu).trans_eq
    (ENNReal.toReal_ofReal (by positivity))

def growth (c : ℝ) : ℝ := Real.log 16 / c

theorem growth_pos (hc : 0 < c) : 0 < growth c :=
  div_pos (Real.log_pos (by norm_num)) hc

theorem level_exp (hc : 0 < c) (C a : ℝ) (j : ℕ) :
    (8:ℝ)^(j+1)*(2*(C*Real.exp (-c*(a+growth c*j)))) =
      (16*C*Real.exp (-c*a))*(1/2:ℝ)^j := by
  have he : -c*(a+growth c*j) = -c*a + j*(-Real.log 16) := by
    unfold growth
    field_simp
    ring
  rw [he,Real.exp_add,Real.exp_nat_mul,Real.exp_neg,Real.exp_log (by norm_num),
    pow_succ,show (1/2:ℝ) = 8*(16:ℝ)⁻¹ by norm_num,mul_pow]
  ring

theorem PointTail.fail_checks (ht : PointTail ν F C c) (hC : 0 < C) (hc : 0 < c)
    (s : ℝ) (ha : 1 ≤ a) :
    (ν : Measure Landscape.Field).real {M | ¬ checks (F M) s a (growth c)} ≤
      33*C*Real.exp (-c*a) := by
  let D (j i : ℕ) := {M | ¬ edges (F M) s a (growth c) j i}
  let E (j : ℕ) := ⋃ i ∈ Finset.range (8^(j+1)), D j i
  have he (j : ℕ) : (ν : Measure Landscape.Field).real (E j) ≤
      (16*C*Real.exp (-c*a))*(1/2:ℝ)^j := by
    rw [← level_exp hc]
    refine (measureReal_biUnion_finset_le _ (D j)).trans
      ((Finset.sum_le_sum (fun i _ => ht.edge s ha (growth_pos hc).le j i)).trans_eq ?_)
    rw [Finset.sum_const,nsmul_eq_mul,Finset.card_range]
    push_cast
    rfl
  have hu := geometric_union (ν : Measure Landscape.Field) E (by positivity) he
  refine le_trans ?_ ((measureReal_union_le _ _).trans ((add_le_add
    (ht.failure (middle_lt s 0) 0 0 ha) hu).trans_eq (by ring)))
  refine measureReal_mono ?_ (measure_ne_top _ _)
  intro M hh
  by_contra hb
  obtain ⟨h₁,h₂⟩ := not_or.mp hb
  apply hh
  refine ⟨not_not.mp h₁,?_⟩
  intro j i hi
  by_contra h
  exact h₂ (mem_iUnion.mpr ⟨j,mem_iUnion₂.mpr ⟨i,Finset.mem_range.mpr hi,h⟩⟩)

end LPP.ParabolicBox
