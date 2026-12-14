module

public import LPP.BarrierTail.Global
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Agreement on the logarithmic window and truncation after a shift -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

open Real

theorem negligible_radius {C c : ℝ} (hC : 0 < C) (hc : 0 < c) (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, C * exp (-c * r0 δ) ≤ δ ^ N := by
  have ht : Tendsto (fun δ : ℝ => -log δ) (𝓝[>] 0) atTop :=
    tendsto_neg_atTop_iff.mpr tendsto_log_nhdsGT_zero
  filter_upwards [self_mem_nhdsWithin, ht.eventually (eventually_ge_atTop 1),
    ht.eventually (eventually_ge_atTop ((N+|log C|)/c))] with δ hδ h₁ h₂
  change 0 < δ at hδ
  rw [← exp_log hC, ← exp_add, rpow_def_of_pos hδ, exp_le_exp, r0]
  have h₃ := mul_le_mul_of_nonneg_right ((div_le_iff₀ hc).mp h₂)
    (show 0 ≤ -log δ from zero_le_one.trans h₁)
  have h₄ := (le_abs_self (log C)).trans (le_mul_of_one_le_right (abs_nonneg _) h₁)
  linarith only [h₃,h₄]

theorem linear_negligible (hW : IsBrownian W) (hν : T2 ν) (hτ : T2 τ) (hA : T2 A)
    (hP : Admissible W P) (hQ : Admissible W Q) (ht : 0 < t) (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ {u v : ℝ}, u ≤ t → v ≤ t →
      (law W P Q ν τ A).real {z | ¬LinearControl u v δ (r0 δ/16) z} ≤ δ^N := by
  obtain ⟨C,c,R,hC,hc,_,h⟩ := linear_tail hW hν hτ hA hP hQ ht
  filter_upwards [radius_eventually, radius_top.eventually (eventually_ge_atTop (16*R)),
    negligible_radius hC (show 0 < c/16 by positivity) N] with δ hd hr hu
  intro u v ha hb
  refine (h ha hb hd.2.1 (r0 δ/16) (by linarith)).trans ?_
  rw [show -c * (r0 δ/16) = -(c/16) * r0 δ by ring]
  exact hu

theorem agree (hW : IsBrownian W) (hν : T2 ν) (hτ : T2 τ) (hA : T2 A)
    (hP : Admissible W P) (hQ : Admissible W Q) (ht : 0 < t) (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ u ∈ Icc 0 t, ∀ v ∈ Icc 0 t,
      (law W P Q ν τ A).real {z | ¬Agrees u v δ z} ≤ δ^N := by
  filter_upwards [linear_negligible hW hν hτ hA hP hQ ht N,
    radius_top.eventually (eventually_ge_atTop 6)] with δ hv hr
  intro u hu v hw
  refine (measureReal_mono ?_).trans (hv hu.2 hw.2)
  exact fun z hz h => hz (h.agree (by linarith))

theorem agree_value (hW : IsBrownian W) (hν : T2 ν) (hτ : T2 τ) (hA : T2 A)
    (hP : Admissible W P) (hQ : Admissible W Q) (ht : 0 < t) (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ u ∈ Icc 0 t, ∀ v ∈ Icc 0 t,
      (law W P Q ν τ A).real {z | value univ u v δ z ≠ value (J δ) u v δ z} ≤ δ^N := by
  filter_upwards [agree hW hν hτ hA hP hQ ht N] with δ hv
  intro u hu v hw
  refine (measureReal_mono ?_).trans (hv u hu v hw)
  intro z hz h
  unfold Agrees at h
  exact hz (congrArg (fun E : Set ℝ => volume E) h.symm)

theorem cut (hW : IsBrownian W) (hν : T2 ν) (hτ : T2 τ) (hA : T2 A)
    (hP : Admissible W P) (hQ : Admissible W Q) (ht : 0 < t) (N : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ u ∈ Icc 0 t, ∀ v ∈ Icc 0 t, ∀ x : ℝ, |x| ≤ 3*r0 δ →
      (law W P Q ν τ A).real {z | δ⁻¹ < W0 u v δ z + |B z.2 x|} ≤ δ^N := by
  filter_upwards [linear_negligible hW hν hτ hA hP hQ ht N, radius_eventually,
    radius_small zero_lt_one (show 0 < (1:ℝ)/2 by norm_num) 1] with δ hv hd hr
  rw [pow_one,rpow_neg hd.1.le, rpow_one] at hr
  intro u hu v hw x hx
  refine (measureReal_mono ?_).trans (hv hu.2 hw.2)
  intro z hz h
  change δ⁻¹ < W0 u v δ z + |B z.2 x| at hz
  linarith only [hz,hr,hx,hd.2.2.1,h.bound,h.input x]

end LPP.BarrierLength
