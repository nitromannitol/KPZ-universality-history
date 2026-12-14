module

public import LPP.BlockDensity.Sum
import Mathlib.Probability.Independence.InfinitePi

/-! # Densities of affine transforms of sums in the full array -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.BlockDensity

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {k : ℕ} {A : ℝ} {E : Set ℝ}

/-- A translated sum of k distinct vertex weights. -/
theorem sites_density (hμ : ConditionB μ) (hk : Regular μ k)
    {u : Fin k → Site} (hu : Function.Injective u) (c : ℝ) (hE : MeasurableSet E) :
    iid μ {ω | (∑ i, ω (u i)) + c ∈ E} ≤ ENNReal.ofReal (bound μ k) * volume E := by
  have hm : MeasurePreserving (fun ω : Site → ℝ => fun i => ω (u i))
      (iid μ) (Measure.pi fun _ : Fin k => μ) := by
    rw [← Measure.infinitePi_eq_pi]
    exact ⟨Measurable.of_eval fun _ => measurable_pi_apply _,
      Measure.map_infinitePi_infinitePi_of_inj (P := fun _ : Site => μ) hu⟩
  let H := (fun x => x+c) ⁻¹' E
  have hh : MeasurableSet H := hE.preimage (measurable_id.add measurable_const)
  have hs : MeasurableSet {y : Fin k → ℝ | (∑ i, y i) ∈ H} :=
    hh.preimage (by fun_prop : Measurable (fun y : Fin k → ℝ => ∑ i, y i))
  exact (hm.measure_preimage hs.nullMeasurableSet).trans_le
    ((sum_density hμ hk hh).trans_eq (congrArg (_ * ·) (measure_preimage_add_right volume c E)))

/-- Normalizing by the scale A multiplies the density bound by A. -/
theorem normalized_density (hμ : ConditionB μ) (hk : Regular μ k)
    {u : Fin k → Site} (hu : Function.Injective u) (c : ℝ) (hA : 0 < A)
    (hE : MeasurableSet E) :
    iid μ {ω | ((∑ i, ω (u i)) + c)/A ∈ E} ≤
      ENNReal.ofReal (bound μ k * A) * volume E := by
  let H := (fun x => x/A) ⁻¹' E
  have hh : MeasurableSet H := hE.preimage (measurable_id.div_const _)
  have hv : volume H = ENNReal.ofReal A * volume E := by
    have he : H = (fun x => A⁻¹ * x) ⁻¹' E := by
      ext x
      simp only [H,mem_preimage,div_eq_inv_mul]
    rw [he,Real.volume_preimage_mul_left (inv_ne_zero hA.ne'),inv_inv,abs_of_pos hA]
  refine (sites_density hμ hk hu c hh).trans_eq ?_
  rw [hv,ENNReal.ofReal_mul (bound_pos hμ k).le,mul_assoc]

end LPP.BlockDensity
