module

public import LPP.Slab.HighConnections
public import LPP.Slab.HighTube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # High scores in a prescribed tube, Lemma 6.6, pp. 78–79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

variable {D F : ℝ}

/-- Lemma 6.6. One constant and one height threshold work in both
assertions. In the second assertion all admissible pairs are connected
in the same environment, using only the weights of the finite tube. -/
theorem lemma_6_6 (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hD : 1 ≤ D) (hF : 1 ≤ F) :
    ∃ (c R : ℝ) (H₀ : ℤ), 0 < c ∧ 0 < R ∧ 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      (∀ {m : ℤ} (hm : 0 < m), H ≤ 2*m → m ≤ H → ∀ {y : ℤ} (hy : 0 ≤ y),
        m * deficit μ p ((y:ℝ)/m) ≤ D * costScale μ p hH →
        c ≤ (iid μ).real {ω | F * costScale μ p hH < endpointValue ω p (price μ p) hm hy}) ∧
      ∀ ρ ∈ contacts μ p, ∀ z : ℤ,
        c ≤ (iid μ).real (highTube μ p hH D F z ρ R) ∧
        IsUpperSet (highTube μ p hH D F z ρ R) ∧
        MeasurableSet[MeasurableSpace.comap (fun (ω : Site → ℝ)
          (v : highRegion H z ρ R (width μ p hH)) => ω v) inferInstance]
          (highTube μ p hH D F z ρ R) := by
  obtain ⟨a,H₁,ha,hH₁,h₁⟩ := high_score hμ hp₀ hI hα hB hD hF
  obtain ⟨b,H₂,hb,_,h₂⟩ := high_connections hμ hp₀ hI hα hB hD hF
  obtain ⟨R,hR,ht⟩ := high_tube hμ hp₀ hI hb
  refine ⟨min a (b/2),R,max H₁ H₂,lt_min ha (half_pos hb),hR,
    hH₁.trans_le (le_max_left ..),?_⟩
  intro p hp H hH hl hr
  constructor
  · intro m hm hh hle y hy hd
    exact (min_le_left ..).trans
      (h₁ p hp hH ((le_max_left ..).trans hl) hr hm hh hle hy hd)
  intro ρ hρ z
  have h := h₂ p hp hH ((le_max_right ..).trans hl) hr z
  exact ⟨(min_le_right ..).trans (ht p hp ρ hρ hH D F (zero_le_one.trans hF) z h),
    isUpperSet_highTube ..,measurableSet_highTube_restrict ..⟩

end LPP.Slab
