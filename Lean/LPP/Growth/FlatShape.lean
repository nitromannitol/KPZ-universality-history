module

public import LPP.Growth.FlatLimits
import Mathlib.Tactic.Linarith

/-! # The two limits in (5.6) at every fixed offset, p. 68 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology
namespace LPP.Growth
open LowerTail Shape

namespace FlatSeq
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ} (f : FlatSeq μ p₀ p₁)

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
include hμ hp₀

theorem length_zero (i : ℤ) :
    Tendsto (fun n => sublevelLength μ (f.p n) (f.S i n)) atTop (𝓝 0) := by
  have ht := (f.side_limit hμ hp₀ i (by norm_num : |(1:ℝ)| = 1) 1 one_pos).add
    (f.side_limit hμ hp₀ i (by norm_num : |(-1:ℝ)| = 1) 1 one_pos)
  have h := ht.mul (f.small hμ hp₀ i)
  rw [mul_zero] at h
  refine h.congr' (Eventually.of_forall fun n => ?_)
  dsimp
  rw [one_mul,← add_div,sideRatio_add hμ (f.label hp₀ n) (f.hρ n) (f.Spos hμ hp₀ i n).le,
    lengthRatio,← div_mul_eq_div_div]
  exact div_mul_cancel₀ _ (mul_pos (f.Spos hμ hp₀ i n) (f.Lpos hμ hp₀ n)).ne'

theorem shape_limit (i : ℤ) {σ b : ℝ} (hσ : |σ| = 1)
    {t : ℕ → ℝ} (ht : Tendsto t atTop (𝓝 b)) (hb : 0 < b) :
    let g := fun n => deficit μ (f.p n) (f.ρ n + σ * t n * f.S i n * f.L n) / f.S i n
    (0 < f.side σ → Tendsto g atTop (𝓝 (b / f.side σ))) ∧
    (f.side σ = 0 → Tendsto g atTop atTop) := by
  have hx := (side_interior_of_compact hμ hp₀ f.hp f.hρ σ (f.small hμ hp₀ i) ht).mono
    fun _ h => h.le
  exact ⟨side_inverse hμ (f.label hp₀) f.hρ hσ (f.Spos hμ hp₀ i) (f.Lpos hμ hp₀)
    (f.side_limit hμ hp₀ i hσ) ht hb hx,
    side_inverse_atTop hμ (f.label hp₀) f.hρ hσ (f.Spos hμ hp₀ i) (f.Lpos hμ hp₀)
    (f.side_limit hμ hp₀ i hσ) ht hb hx⟩

end FlatSeq
end LPP.Growth
