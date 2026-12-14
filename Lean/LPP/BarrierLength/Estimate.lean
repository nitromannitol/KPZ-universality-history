module

public import LPP.BarrierLength.Reduction
public import LPP.Replacement.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # One-step comparison from the uniform estimate for the finite grid -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

open Replacement (Close)

theorem reduced_le (W P Q : ProbabilityMeasure Curve) (ν τ A A' : ProbabilityMeasure Landscape.Field)
    (hd : 0 < δ) (h : ∀ z ∈ keep u v δ, ∀ c ∈ block δ,
      WK W A (check δ (L u z) (U v z) c) ≤
        WK W A' (check δ (L u z) (U v z) c) + ENNReal.ofReal (δ^3)) :
    reduced W P Q ν τ A u v δ ≤ reduced W P Q ν τ A' u v δ + ENNReal.ofReal (2*δ^2) := by
  have hi : (∫⁻ _c in block δ, ENNReal.ofReal (δ^3) ∂volume) = ENNReal.ofReal (2*δ^2) := by
    rw [setLIntegral_const,block,Real.volume_Icc,← ENNReal.ofReal_mul (by positivity)]
    congr 1
    field_simp
    ring
  have ho : (∫⁻ _z in keep u v δ, ENNReal.ofReal (2*δ^2) ∂pairLaw P Q ν τ) ≤
      ENNReal.ofReal (2*δ^2) := by
    rw [setLIntegral_const]
    exact mul_le_of_le_one_right zero_le prob_le_one
  unfold reduced
  refine le_trans ?_ (add_le_add le_rfl ho)
  rw [← lintegral_add_right _ measurable_const]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem (measurable_keep u v δ)] with z hz
  rw [← hi,← lintegral_add_right _ measurable_const]
  exact lintegral_mono_ae ((ae_restrict_mem (show MeasurableSet (block δ) from
    measurableSet_Icc)).mono (h z hz))

theorem estimate (hW : IsBrownian W) (hP : Admissible W P) (hQ : Admissible W Q)
    (hν : T2 ν) (hτ : T2 τ) (h₁ : T3 ν) (h₂ : T3 τ) (ht : 0 < t)
    (h : ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ u ∈ Icc 0 t, ∀ v ∈ Icc 0 t,
      ∀ z ∈ keep u v δ, ∀ c ∈ block δ,
        Close (WK W τ (check δ (L u z) (U v z) c))
          (WK W ν (check δ (L u z) (U v z) c)) (ENNReal.ofReal (δ^3))) :
    Replacement.Estimate W τ ν (Cylinder.test P) (R (Cylinder.test Q)) t := by
  intro ε hε
  have he : 0 < ε/3 := by positivity
  filter_upwards [h,reduction hW hP hQ hν hτ hτ h₁ h₂ h₂ ht he,
    reduction hW hP hQ hν hτ hν h₁ h₂ h₁ ht he,self_mem_nhdsWithin,
    eventually_nhdsWithin_of_eventually_nhds (gt_mem_nhds (show 0 < ε/6 by positivity))]
    with δ hcmp hleft hright hd hδ
  change 0 < δ at hd
  intro u v hu hv heq
  have ht₁ : u ∈ Icc 0 t := ⟨hu,by linarith⟩
  have ht₂ : v ∈ Icc 0 t := ⟨hv,by linarith⟩
  specialize hcmp u ht₁ v ht₂
  have hsmall : ENNReal.ofReal (2*δ^2) ≤ ENNReal.ofReal (ε/3*δ) :=
    ENNReal.ofReal_le_ofReal (by linarith only [mul_le_mul_of_nonneg_right (le_of_lt hδ) hd.le])
  have hc : Close (reduced W P Q ν τ τ u v δ) (reduced W P Q ν τ ν u v δ)
      (ENNReal.ofReal (ε/3*δ)) :=
    ⟨(reduced_le W P Q ν τ τ ν hd (fun z hz c hc => (hcmp z hz c hc).1)).trans
        (add_le_add le_rfl hsmall),
      (reduced_le W P Q ν τ ν τ hd (fun z hz c hc => (hcmp z hz c hc).2)).trans
        (add_le_add le_rfl hsmall)⟩
  have hr := hright u ht₁ v ht₂
  have hs := ((hleft u ht₁ v ht₂).trans hc).trans
    (show Close _ _ (ENNReal.ofReal (ε/3*δ)) from ⟨hr.2,hr.1⟩)
  rw [← ENNReal.ofReal_add (by positivity) (by positivity),
    ← ENNReal.ofReal_add (by positivity) (by positivity),
    show ε/3*δ + ε/3*δ + ε/3*δ = ε*δ by ring] at hs
  exact hs

end LPP.BarrierLength

