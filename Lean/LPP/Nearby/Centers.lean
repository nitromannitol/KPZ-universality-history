module

public import LPP.Nearby.Cover
public import LPP.Nearby.Intervals
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # An upper bound at the chosen label on every radius up to γΔ, p. 86 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Nearby
open Contact Real
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p σ γ Δ R θ k C : ℝ}

theorem centers (hμ : ConditionB μ) (hγ : 0 < γ) (hΔ : 0 < Δ) (hR : 0 < R)
    (hk : 0 < k) (hC : 0 < C) (hp : (∫ x, x ∂μ) < p-10*γ*Δ)
    (hu : mass μ p (10*γ*Δ) ≤ C*R) (I : Intervals p σ γ Δ θ k) :
    ∃ b : ℕ → ℝ, (∀ l, b l ∈ Icc (I.left l) (I.right l)) ∧
      ∀ l : ℕ, ∀ u ∈ Ioc (0:ℝ) (γ*Δ),
        mass μ (b l) u ≤ (20*C/k)*(2:ℝ)^(θ*l)*R*u/Δ := by
  have hf : ν μ (Icc (p-10*γ*Δ) (p+10*γ*Δ)) ≠ ∞ := by
    rw [ν_Icc hμ hp (by linarith [mul_pos hγ hΔ])]
    exact ENNReal.ofReal_ne_top
  have h (l : ℕ) : ∃ z ∈ Icc (I.left l) (I.right l),
      ∀ u ∈ Ioc (0:ℝ) (γ*Δ), mass μ z u ≤ (20*C/k)*(2:ℝ)^(θ*l)*R*u/Δ := by
    let K := (20*C/k)*(2:ℝ)^(θ*l)*R/Δ
    have hK : 0 < K := by unfold K; positivity
    have ha := I.length l
    have hab : I.left l ≤ I.right l := sub_nonneg.mp
      (le_trans (by positivity : 0 ≤ k*(2:ℝ)^(-θ*(l:ℝ))*Δ) ha)
    have hm : 10*mass μ p (10*γ*Δ) < K * (I.right l - I.left l) := by
      refine lt_of_lt_of_le ?_ (mul_le_mul_of_nonneg_left ha hK.le)
      have he : K * (k*(2:ℝ)^(-θ*(l:ℝ))*Δ) = 20*C*R := by
        unfold K
        rw [neg_mul,Real.rpow_neg (by norm_num : (0:ℝ) ≤ 2)]
        field_simp
      rw [he]
      linarith only [hu,mul_pos hC hR]
    have hin (x : ℝ) (hx : x ∈ Icc (I.left l) (I.right l)) (r : ℝ)
        (hr : r ∈ Ioc (0:ℝ) (γ*Δ)) :
        Metric.closedBall x r ⊆ Icc (p-10*γ*Δ) (p+10*γ*Δ) := by
      rw [Real.closedBall_eq_Icc]
      obtain ⟨h₁,h₂⟩ := abs_le.mp (I.near l x hx)
      apply Icc_subset_Icc <;> linarith only [h₁,h₂,hr.2,mul_pos hγ hΔ]
    obtain ⟨x,hx,ht⟩ := controlled_center (ν μ) hab hK.le hf hin hm
    refine ⟨x,hx,?_⟩
    intro r hr
    have hv := ht r hr
    rw [Real.closedBall_eq_Icc] at hv
    unfold K at hv
    rw [div_mul_eq_mul_div] at hv
    exact hv
  choose b hb hu' using h
  exact ⟨b,hb,hu'⟩

end LPP.Nearby
