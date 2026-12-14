module

public import LPP.BarrierTransfer.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Subpolynomial loss and arbitrary powers for the error in (14.6) -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierTransfer

open Evolution TwoSided Landscape ParabolicBox Cylinder HeightChange BrownianTilt

variable {W P Q : ProbabilityMeasure Curve} {ν τ : ProbabilityMeasure Landscape.Field}
    {h t v u x a c d : ℝ} {M : Landscape.Field} {w f g : Curve}
    {Ω : Type*} [MeasurableSpace Ω]

open Real

theorem choose_radius {C e ε : ℝ} (hC : 0 < C) (he : 0 < e) (hε : 0 < ε) (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∃ a : ℝ, 2 ≤ a ∧
      C * exp (-e*a^2) ≤ δ^N ∧ C * exp (5*a) ≤ δ^(-ε) := by
  let k := ε/10
  have hk : 0 < k := by unfold k; positivity
  have hd : 0 < e*k^2 := by positivity
  have ht : Tendsto (fun δ : ℝ => -log δ) (𝓝[>] 0) atTop :=
    tendsto_neg_atTop_iff.mpr tendsto_log_nhdsGT_zero
  filter_upwards [self_mem_nhdsWithin,ht.eventually (eventually_ge_atTop 1),
    ht.eventually (eventually_ge_atTop (2/k)),
    ht.eventually (eventually_ge_atTop (log C/(ε/2))),
    ht.eventually (eventually_ge_atTop ((N+|log C|)/(e*k^2)))] with δ hδ h₁ h₂ h₃ h₄
  change 0 < δ at hδ
  let s := -log δ
  have ha : 2 ≤ k*s := by rw [mul_comm]; exact (div_le_iff₀ hk).mp h₂
  refine ⟨k*s,ha,?_,?_⟩
  · rw [← exp_log hC,← exp_add,Real.rpow_def_of_pos hδ,exp_le_exp]
    have h₅ := mul_le_mul_of_nonneg_right ((div_le_iff₀ hd).mp h₄)
      (show 0 ≤ s from zero_le_one.trans h₁)
    have h₆ := (le_abs_self (log C)).trans (le_mul_of_one_le_right (abs_nonneg _) h₁)
    unfold s at *
    linarith only [h₅,h₆]
  rw [← exp_log hC,← exp_add,Real.rpow_def_of_pos hδ,exp_le_exp]
  unfold k s
  linarith only [(div_le_iff₀ (by positivity : 0 < ε/2)).mp h₃]

theorem equation_14_6 (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (h₁ : T3 ν) (h₂ : T3 τ) (ht : 0 < t)
    {ε : ℝ} (hε : 0 < ε) (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ {u v : ℝ}, u ≤ t → v ≤ t → ∀ x : ℝ,
      ∀ {Ω : Type*} [MeasurableSpace Ω] (H : Measure Ω) [IsProbabilityMeasure H]
      {E : Set ((Curve × Curve) × Ω)}, Local x E →
      (trials P Q ν τ H).real (observe u v ⁻¹' E) ≤
        δ^N + δ^(-ε) * ((reference W H).real E) ^ (5/6:ℝ) := by
  obtain ⟨C,e,hC,he,h⟩ := replacement hW hP hQ hν hτ h₁ h₂ ht
  filter_upwards [choose_radius hC he hε N] with δ hδ
  obtain ⟨a,ha,hb,hc⟩ := hδ
  intro u v hu hv x Ω m H hH E hE
  refine (h hu hv x a ha H hE).trans ?_
  rw [mul_add,← mul_assoc]
  exact add_le_add hb (mul_le_mul_of_nonneg_right hc (by positivity))

end LPP.BarrierTransfer
