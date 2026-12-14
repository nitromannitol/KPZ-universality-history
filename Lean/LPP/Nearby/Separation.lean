module

public import LPP.Nearby.Intervals
public import LPP.Nearby.SeparationBasic
import Mathlib.Tactic.Ring

/-! # Velocity separation for every choice of one label per interval, (6.27) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Nearby
open Directional Shape Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ c C γ θ k P : ℝ}

/-- A common lower constant works both for the distance to p and for
the gap to the next label, independently of the choices within the
intervals. All indices, including zero, are allowed. -/
theorem separation (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hc : 0 < c) (hγ : 0 < γ) (hθ : 0 < θ) (hk : 0 < k) (hkγ : k ≤ γ) :
    ∃ d : ℝ, 0 < d ∧ ∀ {p σ Δ R : ℝ}, |σ| = 1 → 0 < Δ → 0 < R →
      p₀ ≤ p-10*γ*Δ → mass μ p (10*γ*Δ) ≤ C*R →
      (∀ z : ℝ, |z-p| ≤ 4*γ*Δ → ∀ u ∈ Ioc (0:ℝ) γ, c*u^P*R ≤ mass μ z (u*Δ)) →
      ∀ I : Intervals p σ γ Δ θ k, ∀ b : ℕ → ℝ, (∀ l, b l ∈ Icc (I.left l) (I.right l)) →
      ∀ l : ℕ,
        let q := fun i => σ * (fraction (ρ μ (b i)) - fraction (ρ μ p))
        d*R ≤ q l ∧ q l ≤ C*R ∧ d*(2:ℝ)^(-(P*θ)*(l:ℝ))*R ≤ q l-q (l+1) := by
  obtain ⟨B,hB,h⟩ := contacts_bounded hμ hp₀
  have hb (x) (hx : p₀ ≤ x) : ρ μ x ≤ B :=
    (h x hx (ρ_mem hμ (hp₀.trans_le hx))).2
  refine ⟨c*k^P/(B+1)^2,by positivity,?_⟩
  intro p σ Δ R hσ hΔ _ hp hup hlow I b hmem l q
  have hn (i) := I.near i (b i) (hmem i)
  have hp' : |p-p| ≤ 4*γ*Δ := by rw [sub_self,abs_zero]; positivity
  obtain ⟨h₁,h₂⟩ := signed_velocity hμ hp₀ hb hγ hΔ hp hup hlow hσ
    (hn l) hp' (show k ∈ Ioc (0:ℝ) γ from ⟨hk,hkγ⟩) (I.side l _ (hmem l))
  have hv : k*(2:ℝ)^(-θ*(l:ℝ)) ∈ Ioc (0:ℝ) γ :=
    ⟨by positivity,(mul_le_of_le_one_right hk.le
      (rpow_le_one_of_one_le_of_nonpos (by norm_num)
        (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hθ.le) (Nat.cast_nonneg _)))).trans hkγ⟩
  have h₃ := (signed_velocity hμ hp₀ hb hγ hΔ hp hup hlow hσ (hn l) (hn (l+1))
    hv (I.gap l _ (hmem l) _ (hmem (l+1)))).1
  rw [mul_rpow hk.le (by positivity),← rpow_mul (by norm_num : (0:ℝ) ≤ 2),
    show -θ*(l:ℝ)*P = -(P*θ)*(l:ℝ) by ring] at h₃
  refine ⟨(by rw [div_mul_eq_mul_div];exact h₁),h₂,?_⟩
  unfold q
  rw [← mul_sub,sub_sub_sub_cancel_right]
  exact le_trans (le_of_eq (by ring)) h₃

end LPP.Nearby
