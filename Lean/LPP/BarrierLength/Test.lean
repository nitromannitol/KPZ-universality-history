module

public import LPP.BarrierLength.Near
public import LPP.BarrierLength.Cut
public import LPP.BarrierLength.Grid
public import LPP.BarrierLength.Change
public import LPP.BarrierLength.Oscillation
public import LPP.Replacement.Sum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Discarding failures in the shifted finite-grid representation -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

open Replacement (Close)

structure Typical (u v δ : ℝ) (z : Sample) : Prop where
  first : Sound u v δ (4*r0 δ*rho δ^2) (eta δ) z
  second : Sound u v δ (δ^10) (δ^3) z
  stable : Stable δ z.2
  agree : Agrees u v δ z
  shift : W0 u v δ z + |B z.2 (star δ)| ≤ δ⁻¹

def accepted (u v δ : ℝ) : Sample → ℝ≥0∞ :=
  (retained u v δ).indicator (truncated u v δ)

theorem measurable_accepted (u v δ : ℝ) : Measurable (accepted u v δ) :=
  (measurable_truncated ..).indicator (measurable_retained ..)

theorem accepted_le (u v δ : ℝ) (z : Sample) :
    accepted u v δ z ≤ value (net δ) u v δ z := by
  unfold accepted
  by_cases h : z ∈ retained u v δ
  · rw [indicator_of_mem h]
    exact truncated_le ..
  rw [indicator_of_notMem h]
  exact zero_le

theorem Typical.upper {z : Sample} (ht : Typical u v δ z) (hd : 0 < δ) (hr : 1 ≤ r0 δ) :
    accepted u v δ z ≤ value univ u v δ z + ENNReal.ofReal (4*δ^3) := by
  obtain ⟨h₁,h₂,h₃,h₄⟩ := ht.second
  exact (accepted_le ..).trans (grid_comparison hd hr h₁ h₂ h₃ h₄ ht.agree)

theorem Typical.lower {z : Sample} (ht : Typical u v δ z) (hz : B z.2 0 = 0) :
    value univ u v δ z ≤ accepted u v δ z +
      (nearEvent u v δ).indicator (value univ u v δ) z := by
  obtain ⟨h₁,h₂,_,_⟩ := ht.first
  by_cases hs : Apart δ (L u z.1) (U v z.1)
  · have hh : z ∈ retained u v δ := ⟨hs,h₁,h₂⟩
    refine le_add_right ?_
    rw [accepted,indicator_of_mem hh,truncated_eq hz ht.shift]
    exact length_mono (subset_univ _)
  have hh : z ∈ nearEvent u v δ := ⟨h₁,h₂,ht.stable,hs⟩
  rw [indicator_of_mem hh]
  exact le_add_left le_rfl

theorem compare_lengths (μ : Measure Sample) [IsProbabilityMeasure μ]
    (hz : ∀ᵐ z ∂μ,B z.2 0 = 0) (hd : 0 < δ) (hr : 1 ≤ r0 δ)
    {e : ℝ≥0∞} (hg : ENNReal.ofReal (4*δ^3) ≤ e)
    (hn : (∫⁻ z, (nearEvent u v δ).indicator (value univ u v δ) z ∂μ) ≤ e)
    (ht : ∀ S : Set ℝ, 0 ∈ S →
      (∫⁻ z, (toMeasurable μ {y | ¬Typical u v δ y}).indicator (value S u v δ) z ∂μ) ≤ e) :
    Close (∫⁻ z, value univ u v δ z ∂μ) (∫⁻ z, accepted u v δ z ∂μ) (e+e) := by
  let E := toMeasurable μ {y | ¬Typical u v δ y}
  have hm : MeasurableSet E := measurableSet_toMeasurable ..
  have hh (z : Sample) (h : z ∉ E) : Typical u v δ z :=
    of_not_not (fun h' => h (subset_toMeasurable μ _ h'))
  constructor
  · let f := fun z => accepted u v δ z + E.indicator (value univ u v δ) z
    have hf : Measurable f :=
      (measurable_accepted ..).add ((measurable_value ..).indicator hm)
    have hs := ht univ (mem_univ 0)
    have ha : (∫⁻ z,f z ∂μ) ≤ (∫⁻ z,accepted u v δ z ∂μ) + e := by
      unfold f
      rw [lintegral_add_left (measurable_accepted ..)]
      exact add_le_add le_rfl hs
    rw [← add_assoc]
    refine le_trans ?_ (add_le_add ha hn)
    rw [← lintegral_add_left hf]
    apply lintegral_mono_ae
    filter_upwards [hz] with z hz
    change value univ u v δ z ≤ accepted u v δ z + E.indicator (value univ u v δ) z + _
    by_cases h : z ∈ E
    · rw [indicator_of_mem h]
      exact le_add_right (le_add_left le_rfl)
    rw [indicator_of_notMem h,add_zero]
    exact (hh z h).lower hz
  · let f := fun z => value univ u v δ z + E.indicator (value (net δ) u v δ) z
    have hf : Measurable f :=
      (measurable_value ..).add ((measurable_value ..).indicator hm)
    have hs := ht (net δ) (grid_contains ..).2.2
    have ha : (∫⁻ z,f z ∂μ) ≤ (∫⁻ z,value univ u v δ z ∂μ) + e := by
      unfold f
      rw [lintegral_add_left (measurable_value ..)]
      exact add_le_add le_rfl hs
    have he : (∫⁻ _z, ENNReal.ofReal (4*δ^3) ∂μ) ≤ e := by simpa using hg
    rw [← add_assoc]
    refine le_trans ?_ (add_le_add ha he)
    rw [← lintegral_add_left hf]
    apply lintegral_mono
    intro z
    change accepted u v δ z ≤ value univ u v δ z + E.indicator (value (net δ) u v δ) z + _
    by_cases h : z ∈ E
    · rw [indicator_of_mem h]
      exact le_add_right (le_add_left (accepted_le ..))
    rw [indicator_of_notMem h,add_zero]
    exact (hh z h).upper hd hr

end LPP.BarrierLength

