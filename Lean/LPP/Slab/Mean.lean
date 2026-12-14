module

public import LPP.Slab.MeanCone
public import LPP.Slab.MeanTilt
public import LPP.Slab.DeficitNeighborhood
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The mean cost on a sublevel, Lemma 6.5, p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {D : ℝ}

/-- Equation (6.11). A large mean cost forces a supporting cone after
a change of label, contradicting the comparison at the smaller height. -/
theorem mean_at_record (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) :
    ∃ (C : ℝ) (H₀ : ℤ), 1 ≤ C ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ y : ℕ, H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH →
        endpointCost μ p hH y ≤ C * costScale μ p hH := by
  obtain ⟨ε,H₁,hε,hH₁,hloc⟩ := deficit_neighborhood hμ hp₀ hI hα hB hD
  obtain ⟨C,hC,hy⟩ := sublevel_firstMin hμ hp₀ hI hD
  obtain ⟨L,H₂,hL,hgap,_,hcone⟩ := no_mean_cone hμ hp₀ hI hα hB D hε
  have hC' := zero_lt_one.trans_le hC
  have hL' := zero_lt_one.trans_le hL
  refine ⟨1+2*C*L,max H₁ H₂,le_add_of_nonneg_right (by positivity),
    hH₁.trans_le (le_max_left ..),?_⟩
  intro p hp H hH hl hr y hd
  have h := hcone p hp hH ((le_max_right ..).trans hl) hr
  have hu := hloc p hp hH ((le_max_left ..).trans hl) hr _ (by positivity) hd
  by_contra! hn
  obtain ⟨b,he,hb⟩ := mean_tilt hμ (hp₀.trans_le hp.1) hH y hε hL hC hgap
    (hy p hp hH y hd) hu (fun b he => (h b he).1) hn
  exact (h b he).2 y hb

/-- Both estimates in Lemma 6.5 with the same constant and height threshold. -/
theorem lemma_6_5 (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) :
    ∃ (C : ℝ) (H₀ : ℤ), 1 ≤ C ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
        (∀ x : ℝ, 0 ≤ x → H * deficit μ p x ≤ D * costScale μ p hH →
          |deriv (crossSection μ) x - p| ≤ C * costScale μ p hH / width μ p hH) ∧
        (∀ y : ℕ, H * deficit μ p ((y:ℝ)/H) ≤ D * costScale μ p hH →
          endpointCost μ p hH y ≤ C * costScale μ p hH) := by
  obtain ⟨C,H₁,_,hH₁,h₁⟩ := deriv_at_record hμ hp₀ hI hα hB hD
  obtain ⟨K,H₂,hK,_,h₂⟩ := mean_at_record hμ hp₀ hI hα hB hD
  refine ⟨max C K,max H₁ H₂,hK.trans (le_max_right ..),hH₁.trans_le (le_max_left ..),?_⟩
  intro p hp H hH hl hr
  have ha := (costScale_pos hμ (hp₀.trans_le hp.1) hH).le
  exact ⟨fun x hx hd => (h₁ p hp hH ((le_max_left ..).trans hl) hr x hx hd).trans
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_left ..) ha)
      (Nat.cast_nonneg _)),
    fun y hd => (h₂ p hp hH ((le_max_right ..).trans hl) hr y hd).trans
      (mul_le_mul_of_nonneg_right (le_max_right ..) ha)⟩

end LPP.Slab
