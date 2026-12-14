module

public import LPP.Slab.HighRecord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # An upper tail throughout the upper half of a record, p. 78 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {D F : ℝ}

/-- Equation (6.14), with the deficit and the score measured at the
scale of the original record. The displacement is an integer, so the
result applies directly to translated middle blocks. -/
theorem high_score (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) (hF : 1 ≤ F) :
    ∃ (c : ℝ) (H₀ : ℤ), 0 < c ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ {m : ℤ} (hm : 0 < m), H ≤ 2*m → m ≤ H → ∀ {y : ℤ} (hy : 0 ≤ y),
        m * deficit μ p ((y:ℝ)/m) ≤ D * costScale μ p hH →
        c ≤ (iid μ).real {ω | F * costScale μ p hH < endpointValue ω p (price μ p) hm hy} := by
  obtain ⟨K,hK,h⟩ := scales_of_height_le hμ hp₀ hI 2
  obtain ⟨B',hB',hr⟩ := record_comparable hμ hp₀ hI hα.1.le hB 2
  obtain ⟨c,H₀,hc,hH₀,hh⟩ := high_at_record hμ hp₀ hI hα hB'
    (one_le_mul_of_one_le_of_one_le hD hK) (F*K)
  refine ⟨c,2*H₀,hc,by omega,?_⟩
  intro p hp H hH hl hrec m hm hhalf hmH y hy hd
  lift y to ℕ using hy
  rw [Int.cast_natCast] at hd
  have hhalf' : (H:ℝ) ≤ 2*m := by exact_mod_cast hhalf
  have hmH' : (m:ℝ) ≤ 2*H := by exact_mod_cast (show m ≤ 2*H by omega)
  have hrec' := hr p hp hH hm hrec hmH' hhalf'
  have ha := (h p hp hm hH hhalf').2
  have hd' := hd.trans (mul_le_mul_of_nonneg_left ha (zero_le_one.trans hD))
  rw [← mul_assoc] at hd'
  refine (hh p hp hm (by omega) hrec' y hd').trans (measureReal_mono ?_)
  have hf := mul_le_mul_of_nonneg_left ha (zero_le_one.trans hF)
  rw [← mul_assoc] at hf
  exact fun _ hω => hf.trans_lt hω

end LPP.Slab
