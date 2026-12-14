module
public import LPP.Growth.ContradictionIntegral

/-! Incompatibility of pointwise small block maxima with the two moment estimates. -/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth
open Contradiction

/-- The numerical contradiction on p. 66. For each fixed block count,
sum the three terms of the truncation bound and send the sample index
to infinity. The two surviving terms decay as the block count grows. -/
theorem block_contradiction {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {F : ℕ → ℕ → ℤ → Ω → ℝ≥0∞} {β δ C : ℝ}
    (hβ : 0 < β) (hδ : 0 < δ) (hC : 0 < C)
    (hmeas : ∀ n q l, Measurable (F n q l))
    (hlo : ∀ n q : ℕ, 0 < q → 1 ≤ ∑' l, ∫⁻ ω, F n q l ω ∂μ)
    (hhi : ∀ n q : ℕ, 0 < q →
      (∑' l : ℤ, ENNReal.ofReal (Real.exp (δ * |(l : ℝ)|)) *
        ∫⁻ ω, (F n q l ω)^2 ∂μ) ≤ ENNReal.ofReal C ^ q)
    (ht : ∀ q : ℕ, 0 < q → ∀ l : ℤ,
      Tendsto (fun n => μ {ω | ENNReal.ofReal (Real.exp (-β * q)) < F n q l ω})
        atTop (𝓝 0)) : False := by
  let D := C + β
  obtain ⟨γ,hγ,hinterp⟩ := interpolate hβ (show 0 < D from add_pos hC hβ) hδ
  obtain ⟨K,_,hK⟩ := sum_mass hγ
  have hmain (q : ℕ) (hq : 0 < q) :
      1 ≤ mass (-(β/2) * q) * ENNReal.ofReal K + mass (-β * q) := by
    let E (n : ℕ) (l : ℤ) := {ω | mass (-β * q) < F n q l ω}
    let B (n : ℕ) := ∑' l : ℤ, mass (D * q - δ * |(l : ℝ)|) * μ (E n l)
    have hB : Tendsto B atTop (𝓝 0) :=
      sum_bad_tendsto hδ (D * q) (E := E) (ht q hq)
    have hbound (n : ℕ) : 1 ≤ mass (-(β/2) * q) * ENNReal.ofReal K + B n +
        mass (-β * q) := by
      refine (hlo n q hq).trans ?_
      have hs := fun l : ℤ => integral_bound (μ := μ) (hmeas n q l) (hinterp q |(l : ℝ)|)
      refine le_trans (tsum_le_tsum hs) ?_
      rw [tsum_add, tsum_add, ENNReal.tsum_mul_left]
      exact add_le_add (add_le_add (hK _) le_rfl)
        ((mul_le_mul' le_rfl (hhi n q hq)).trans (quadratic_cost hC β q))
    have hlim := ((tendsto_const_nhds
      (x := mass (-(β/2) * q) * ENNReal.ofReal K)).add hB).add
        (tendsto_const_nhds (x := mass (-β * q)))
    simpa only [add_zero] using ge_of_tendsto' hlim hbound
  have hlim := (ENNReal.Tendsto.mul_const (b := ENNReal.ofReal K)
    (mass_tendsto_zero (half_pos hβ)) (Or.inr ENNReal.ofReal_ne_top)).add
      (mass_tendsto_zero hβ)
  have hbad := ge_of_tendsto hlim ((eventually_gt_atTop (0 : ℕ)).mono hmain)
  simp only [zero_mul, zero_add] at hbad
  exact one_pos.not_ge hbad

end LPP.Growth

