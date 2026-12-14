module

public import LPP.Growth.FreeLimitSize
public import LPP.LowerTail.ScaleBounds
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Linarith

/-! # Uniform divergence of the cost and width, p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
include hμ hp₀ hI

/-- The lower bound obtained from (4.1) and (5.2) diverges uniformly,
even when the height is not a record. -/
theorem costScale_large (T : ℝ) :
    ∃ H₀ : ℤ, 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      H₀ ≤ H → T < costScale μ p hH := by
  obtain ⟨c,hc,h⟩ := Growth.FreeLimit.quarter_power hμ hp₀ hI
  have ht := (isLittleO_log_rpow_rpow_atTop ((27 : ℕ) : ℝ)
    (by norm_num : (0:ℝ) < 1/4)).tendsto_div_nhds_zero
  have hl := (ht.comp (tendsto_atTop_add_const_left _ 2
    (tendsto_intCast_atTop_atTop (R := ℝ)))).const_mul T
  simp only [Real.rpow_natCast,Function.comp_def,mul_zero] at hl
  obtain ⟨H₀,h₀⟩ := eventually_atTop.mp (hl.eventually (gt_mem_nhds hc))
  refine ⟨max H₀ 1,lt_of_lt_of_le zero_lt_one (le_max_right ..),?_⟩
  intro p hp H hH hu
  have hh : 0 < (H:ℝ) := Int.cast_pos.mpr hH
  have hlog : 0 < Real.log (2+(H:ℝ)) := Real.log_pos (by linarith)
  have ht' := h₀ H ((le_max_left ..).trans hu)
  rw [← mul_div_assoc,div_lt_iff₀ (by positivity)] at ht'
  exact lt_of_mul_lt_mul_right (ht'.trans_le (h p hp hH)) (pow_pos hlog 27).le

/-- In particular, any fixed width threshold holds uniformly for all
sufficiently large heights. -/
theorem width_large (T : ℝ) :
    ∃ H₀ : ℤ, 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      H₀ ≤ H → T < (width μ p hH:ℝ) := by
  obtain ⟨c,_,hc,_,h⟩ := scale_bounds hμ hp₀ hI
  obtain ⟨H₀,hH₀,h₀⟩ := costScale_large hμ hp₀ hI (T/c)
  exact ⟨H₀,hH₀,fun p hp _ hH hu => ((div_lt_iff₀' hc).mp (h₀ p hp hH hu)).trans_le
    (h p hp hH hH le_rfl).2.2.1⟩

/-- The first dyadic height is below any fixed positive fraction of
the reference cost once the reference height is sufficiently large. -/
theorem first_cost_small {δ : ℝ} (hδ : 0 < δ) :
    ∃ H₀ : ℤ, 0 < H₀ ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      H₀ ≤ H → costScale μ p (show (0:ℤ) < 1 by decide) < δ * costScale μ p hH := by
  obtain ⟨c,C,hc,_,h⟩ := scale_bounds hμ hp₀ hI
  obtain ⟨H₀,hH₀,h₀⟩ := costScale_large hμ hp₀ hI (C/c/δ)
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH hu
  obtain ⟨hl,hh,_⟩ := (h p hp (show (0:ℤ) < 1 by decide) (by decide : (0:ℤ) < 1) le_rfl).2.2
  have he := hl.trans hh
  rw [Int.cast_one,mul_one] at he
  exact ((le_div_iff₀' hc).mpr he).trans_lt ((div_lt_iff₀' hδ).mp (h₀ p hp hH hu))

end LPP.Slab
