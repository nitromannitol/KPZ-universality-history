module

public import LPP.Deviation.Ordinary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Deviations at a meeting or a successful source, Lemma 9.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deviation
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open Frequency Contact SeparationLaw Annulus
open scoped Classical
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α₀ γ ε K D R L : ℝ}


/-- Both estimates hold for every stationary law satisfying the uniform
maximal bound. The exceptional set controls all sources at the allowed
ages simultaneously and the three segments share their discarded indices. -/
theorem lemma_9_1 (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ θ : ℝ, θ ∈ Ioo (0:ℝ) (1/4) ∧
      ∀ {α₀ K γ ε D C : ℝ}, α₀ ∈ Ioo (0:ℝ) 1 → 1 ≤ K → γ ∈ Ioo (0:ℝ) θ →
        0 < ε → 0 < D → 0 < C →
      ∃ R : ℝ, 0 < R ∧ ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
        (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ k : ℕ, n ≤ k →
        let E := {s | ¬ Simultaneous μ p α₀ γ R ε K n k s}
        (ν : Measure State).real E ≤ 503*(n:ℝ)^(-D) ∧
        (displaced μ ν k).real {r | (r.1.1:ℝ) ≤ (n:ℝ)^K ∧ r.2 ∈ E} ≤
          2012*(n:ℝ)^(-D) := by
  obtain ⟨θ,B,hθ,hB,hw⟩ := Contact.sublinear hμ hp₀ hI
  refine ⟨θ,hθ,?_⟩
  intro α₀ K γ ε D C ha₀ hK hγ hε hD hC
  have hk := zero_le_one.trans hK
  have hg : γ ∈ Ioo (0:ℝ) 1 := ⟨hγ.1,by linarith only [hγ.2,hθ.2]⟩
  obtain ⟨R,hR,h⟩ := ordinary hμ hp₀ hI ha₀ hK hg hε (by positivity : 0 < D+2*K)
    hC hθ.1 hB (fun p hp _ hT => (hw p hp hT).1) hγ.2
  refine ⟨R,hR,?_⟩
  filter_upwards [h,eventually_ge_atTop 1] with n hn hn'
  intro p hp ν hν hs hm k hk' E
  have ht := hn p hp hν hs hm k hk'
  have h₁ : 1 ≤ (n:ℝ) := by exact_mod_cast hn'
  refine ⟨ht.trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le h₁ (by linarith)) (by norm_num)),?_⟩
  rw [show (2012:ℝ) = 4*503 by norm_num]
  exact age_pow_bound μ ν k h₁ hk ht

end LPP.Deviation
