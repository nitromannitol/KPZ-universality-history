module

public import LPP.Slab.Parameters
public import LPP.Slab.ClassBound
public import LPP.Slab.Rows
public import LPP.Slab.Large
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # One-sided maximal inequality along a row, p. 73 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open Stationary Directional Shape Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}
  (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) (hC : 0 < C)
include hμ hp₀ hI hC

/-- Uniformly in the specified endpoint, all lengths up to n are controlled
simultaneously. Each jump translates the endpoint by one deterministic site. -/
theorem signed_tail :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → MaxBound μ p ν C →
      ∀ n : ℕ, 0 < n → ∀ σ : ℝ, |σ| = 1 → ∀ x : Site, ∀ u : ℝ, 1 ≤ u →
        (ν:Measure State).real {s | ∃ k : ℕ, k ≤ n ∧ u*Λ μ p n < signedS p σ x k s} ≤
          D * Real.exp (-c * (u^χ)) := by
  obtain ⟨a,ha,ha₀⟩ := exists_between hp₀
  obtain ⟨b,hb⟩ := exists_gt p₁
  obtain ⟨e,B,he,hB,hstep⟩ := rows_step hμ ha (ha₀.le.trans (hI.trans hb.le))
  obtain ⟨c,χ,U,hc,hχ,hU,hparam⟩ := exists_parameters hμ hp₀ hI ha ha₀ hb
    (show 0 < 4 / e by positivity)
  obtain ⟨D,c',χ',hD,hc',hχ',hlarge⟩ := signedS_large hC hc hχ
    (show 0 < 2*B by positivity) hU
  refine ⟨D,c',χ',hD,hc',hχ',?_⟩
  intro p hp ν hν hs hmax n hn σ hσ x
  have hp' := hp₀.trans_le hp.1
  apply hlarge hmax hn (Λ_pos hμ hp' _)
  intro u hu hur
  obtain ⟨d⟩ := hparam p hp n u hn hu hur
  rw [mul_assoc]
  change (ν:Measure State).real (d.alarm σ x 0) ≤ _
  apply iterate_classes (d.bounded_classes hμ hp' hν hmax hC hσ x)
  intro j
  obtain ⟨y,hy⟩ := hstep _ (d.label j σ hσ) (2^j*n) (by positivity) σ hσ
  refine ⟨fun k => d.alarm σ (x+y) (j+1+k),?_,fun k => (d.alarm_shift hν x y _).le⟩
  have h := hy hν hs x (d.z j) (d.t (j+1)) (d.z_pos j).le rfl
  have he := Real.exp_le_exp.mpr (d.transition he rfl hμ ha j hσ)
  refine le_trans (measureReal_mono ?_ (measure_ne_top _ _))
    (h.trans ((mul_le_mul_of_nonneg_left he hB.le).trans (class_exp_le hB.le (u^χ) j)))
  rintro s ⟨hmem,hout⟩
  refine ⟨d.alarm_input hmem,?_⟩
  rintro ⟨l,hl,ht⟩
  exact hout (d.alarm_later hl ht)

end LPP.Slab
