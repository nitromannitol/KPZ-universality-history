module

public import LPP.ReportMarks.Source
public import LPP.ReportGrid.Partition
public import LPP.LowerTail.ScalesWidth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The displaced report density bound (9.7) -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.ReportMarks
open Profile ReportGrid

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {g : Grid} {ℓ p₀ : ℝ}

theorem sum_sourcePayoff_le (hμ : ConditionB μ) (hg : g.Valid) (c : Cell)
    (t₀ : ℤ) (k : ℕ) (x : ℝ) (hℓ : 0 ≤ ℓ) (z : Data) :
    (∑ o ∈ g.sites c, ∫⁻ η, sourcePayoff μ t₀ k o (Ico x (x+ℓ))
        (resample (g.box c) z η) ∂iid μ) ≤
      ENNReal.ofReal ((g.Λ:ℝ)*g.T*g.W/8*ℓ) := by
  refine le_trans (b := ∑ _o ∈ g.sites c, ENNReal.ofReal ℓ) ?_ ?_
  · refine Finset.sum_le_sum fun o ho => ?_
    have h := hg.mem_sites.mp ho
    exact sourcePayoff_le hμ (hg.cell_box h) (hg.cell_next_box h) t₀ k x ℓ z
  rw [Finset.sum_const,nsmul_eq_mul,← ENNReal.ofReal_natCast,
    ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
  exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right (hg.card_le c) hℓ)

theorem cell_bound (hμ : ConditionB μ) (hg : g.Valid) (c : Cell)
    (t₀ : ℤ) (k : ℕ) (x : ℝ) (hℓ : 0 ≤ ℓ) (z : Data) :
    (∫⁻ η, ∑ o ∈ g.sites c, sourcePayoff μ t₀ k o (Ico x (x+ℓ))
        (resample (g.box c) z η) ∂iid μ) ≤
      ENNReal.ofReal ((g.Λ:ℝ)*g.T*g.W/8*ℓ) := by
  rw [lintegral_finsetSum (g.sites c)
    (f := fun o η => sourcePayoff μ t₀ k o (Ico x (x+ℓ)) (resample (g.box c) z η))
    (fun o _ =>
    (measurable_sourcePayoff hμ t₀ k o measurableSet_Ico).comp
      (measurable_resample (g.box c) z))]
  exact sum_sourcePayoff_le hμ hg c t₀ k x hℓ z


/-- Both bounds in (9.7). Only the lower cutoff on the price enters the
constant in the conversion from time times width to time squared. -/
theorem cell_square_bound (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ≥ p₀, ∀ {g : Grid} (hg : g.Valid),
      g.W = LowerTail.width μ p hg.time →
      ∀ (c : Cell) (t₀ : ℤ) (k : ℕ) (x : ℝ) {ℓ : ℝ}, 0 ≤ ℓ → ∀ z : Data,
        (∫⁻ η, ∑ o ∈ g.sites c, sourcePayoff μ t₀ k o (Ico x (x+ℓ))
            (resample (g.box c) z η) ∂iid μ) ≤
          ENNReal.ofReal ((g.Λ:ℝ)*g.T*g.W/8*ℓ) ∧
        ENNReal.ofReal ((g.Λ:ℝ)*g.T*g.W/8*ℓ) ≤
          ENNReal.ofReal (g.Λ*C*(g.T:ℝ)^2*ℓ) := by
  obtain ⟨K,hK,h⟩ := LowerTail.scales_linear hμ hp₀
  refine ⟨K/8,by positivity,?_⟩
  intro p hp g hg hw c t₀ k x ℓ hℓ z
  refine ⟨cell_bound hμ hg c t₀ k x hℓ z,ENNReal.ofReal_le_ofReal ?_⟩
  refine mul_le_mul_of_nonneg_right ?_ hℓ
  have ht : (0:ℝ) < g.T := Int.cast_pos.mpr hg.time
  have hΛ : 0 ≤ (g.Λ:ℝ) := (by norm_num : (0:ℝ) ≤ 2).trans hg.Λ_two
  rw [hw]
  linarith only [mul_le_mul_of_nonneg_left (h p hp hg.time).2 (mul_nonneg hΛ ht.le)]

end LPP.ReportMarks

