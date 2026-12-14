module

public import LPP.BarrierTail.Moment
public import LPP.BarrierTail.Error
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Discarding exceptional events at a cost negligible compared with the time step -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.BarrierLength

open Evolution TwoSided Landscape ProfileMeasure Cylinder ParabolicBox BarrierTransfer HeightChange

variable {W P Q : ProbabilityMeasure Curve} {ν τ A : ProbabilityMeasure Landscape.Field}
  {u v t δ ε r d η : ℝ} {l g b a : Curve} {S : Set ℝ}

/-- A bound for any event, including a nonmeasurable exceptional set.
The measurable hull has exactly the same outer measure. -/
theorem indicator_W0 (μ : Measure Sample) [IsProbabilityMeasure μ]
    (hi : MemLp (W0 u v δ) 2 μ) (E : Set Sample) :
    (∫⁻ z, E.indicator (fun z => ENNReal.ofReal (W0 u v δ z)) z ∂μ) ≤
      ENNReal.ofReal (Real.sqrt (∫ z, W0 u v δ z ^ 2 ∂μ) * Real.sqrt (μ.real E)) := by
  let H := toMeasurable μ E
  have hh : MeasurableSet H := measurableSet_toMeasurable _ _
  have hn : ∀ᵐ z ∂μ, 0 ≤ W0 u v δ z := .of_forall fun z => (W0_pos u v δ z).le
  have hm : μ.real H = μ.real E := by simp only [H,measureReal_def,measure_toMeasurable]
  have ht := LPP.Support.event_mass_le H hi hn
  rw [hm] at ht
  refine le_trans ?_ (ENNReal.ofReal_le_ofReal ht)
  rw [ofReal_integral_eq_lintegral_ofReal (hi.integrable (by norm_num)).integrableOn
    (ae_restrict_of_ae hn),← lintegral_indicator hh]
  refine lintegral_mono fun z => ?_
  by_cases hz : z ∈ E
  · rw [indicator_of_mem hz, indicator_of_mem (show z ∈ H from subset_toMeasurable μ E hz)]
  rw [indicator_of_notMem hz]
  exact zero_le

theorem discard_W0 (hW : IsBrownian W) (hν : T2 ν) (hτ : T2 τ) (hA : T2 A)
    (hP : Admissible W P) (hQ : Admissible W Q) (ht : 0 < t) (hε : 0 < ε) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ u ∈ Icc 0 t, ∀ v ∈ Icc 0 t, ∀ E : Set Sample,
      (law W P Q ν τ A).real E ≤ δ^8 →
      (∫⁻ z, E.indicator (fun z => ENNReal.ofReal (W0 u v δ z)) z ∂law W P Q ν τ A) ≤
        ENNReal.ofReal (ε*δ) := by
  obtain ⟨K,hK,h⟩ := W0_second hW hν hτ hA hP hQ ht
  filter_upwards [radius_eventually,eventually_nhdsWithin_of_eventually_nhds
    (gt_mem_nhds (show 0 < ε / Real.sqrt K by positivity))] with δ hd hδ
  intro u hu v hv E hE
  obtain ⟨hi,he⟩ := h hu.2 hv.2 hd.2.1
  have hs : Real.sqrt K * δ ≤ ε := by
    rw [mul_comm]
    exact (le_div_iff₀ (Real.sqrt_pos.mpr hK)).mp (le_of_lt hδ)
  refine (indicator_W0 _ hi E).trans (ENNReal.ofReal_le_ofReal ?_)
  have hp := hd.1
  have he' : Real.sqrt ((law W P Q ν τ A).real E) ≤ δ^4 := by
    refine (Real.sqrt_le_sqrt hE).trans_eq ?_
    rw [show δ^8 = (δ^4)^2 by ring, Real.sqrt_sq (by positivity)]
  calc
    _ ≤ Real.sqrt K * δ^4 := mul_le_mul (Real.sqrt_le_sqrt he) he' (by positivity) (by positivity)
    _ = (Real.sqrt K * δ) * δ^3 := by ring
    _ ≤ ε * δ := mul_le_mul hs (by simpa only [pow_one] using
        (pow_le_pow_of_le_one hp.le hd.2.1 (by decide : (1:ℕ) ≤ 3)))
      (by positivity) hε.le

theorem discard (hW : IsBrownian W) (hν : T2 ν) (hτ : T2 τ) (hA : T2 A)
    (hP : Admissible W P) (hQ : Admissible W Q) (ht : 0 < t) (hε : 0 < ε) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ u ∈ Icc 0 t, ∀ v ∈ Icc 0 t, ∀ E : Set Sample,
      (law W P Q ν τ A).real E ≤ δ^8 → ∀ S : Set ℝ, 0 ∈ S →
      (∫⁻ z, E.indicator (value S u v δ) z ∂law W P Q ν τ A) ≤ ENNReal.ofReal (ε*δ) := by
  filter_upwards [discard_W0 hW hν hτ hA hP hQ ht hε] with δ hv
  intro u hu v hw E hE S hS
  refine le_trans (lintegral_mono_ae ?_) (hv u hu v hw E hE)
  filter_upwards [ae_B_zero hW P Q ν τ A] with z hz
  by_cases he : z ∈ E
  · rw [indicator_of_mem he,indicator_of_mem he]
    exact value_le_W0 hz hS
  rw [indicator_of_notMem he,indicator_of_notMem he]

end LPP.BarrierLength
