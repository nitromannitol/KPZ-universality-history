module

public import LPP.Growth.ContradictionBasic
import Mathlib.Tactic.Ring

/-! # Passing to limits in the sum over intermediate blocks -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.Growth
open Contradiction

/-- Pointwise convergence of the summands suffices under a uniform
exponentially weighted bound. -/
theorem sum_over_blocks {δ u : ℝ} {B : ℝ≥0∞} (hδ : 0 < δ) (hB : B ≠ ∞)
    {f : ℕ → ℤ → ℝ≥0∞}
    (hb : ∀ n (i : ℤ), mass (u + δ * |(i:ℝ)|) * f n i ≤ B)
    (hf : ∀ i, Tendsto (fun n => f n i) atTop (𝓝 0)) :
    Tendsto (fun n => ∑' i, f n i) atTop (𝓝 0) := by
  let g (i : ℤ) := mass (-u - δ * |(i:ℝ)|) * B
  obtain ⟨K,_,hK⟩ := sum_mass hδ
  have hg : (∫⁻ i, g i ∂Measure.count) ≠ ∞ := by
    unfold g
    rw [lintegral_count, ENNReal.tsum_mul_right]
    exact ENNReal.mul_ne_top (ne_top_of_le_ne_top (ENNReal.mul_ne_top ENNReal.ofReal_ne_top
      ENNReal.ofReal_ne_top) (hK (-u))) hB
  have hm (n) : f n ≤ᵐ[Measure.count] g := by
    refine .of_forall fun i => ?_
    unfold g
    have he := mul_le_mul' (le_refl (mass (-u - δ * |(i:ℝ)|))) (hb n i)
    rwa [← mul_assoc,← mass_add,show -u - δ*|(i:ℝ)| + (u + δ*|(i:ℝ)|) = 0 by ring,
      mass,Real.exp_zero,ENNReal.ofReal_one,one_mul] at he
  have H := tendsto_lintegral_of_dominated_convergence (F := f) (f := fun _ => 0) g
    (fun _ => measurable_of_countable _) hm hg (.of_forall hf)
  simpa only [lintegral_count,tsum_zero] using H

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}

theorem block_markov {F : Ω → ℝ≥0∞} (hF : Measurable F) (u : ℝ) :
    mass (2*u) * P {z | mass u < F z} ≤ ∫⁻ z, (F z)^2 ∂P := by
  have he : MeasurableSet {z | mass u < F z} := measurableSet_lt measurable_const hF
  rw [← lintegral_indicator_const he]
  refine lintegral_mono fun z => ?_
  by_cases hz : mass u < F z
  · rw [indicator_of_mem (show z ∈ {z | mass u < F z} from hz),two_mul,mass_add,← sq]
    exact pow_le_pow_left₀ (zero_le) hz.le 2
  · rw [indicator_of_notMem (show z ∉ {z | mass u < F z} from hz)]
    exact zero_le

end LPP.Growth
