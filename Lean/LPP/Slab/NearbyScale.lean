module

public import LPP.Slab.NearbyBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-! # Comparing the two cost scales in (6.4), p. 71 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Growth LowerTail Shape Density

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {b p : ℝ} {m : ℤ}

private theorem mean_change {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X Y : Ω → ℝ} (hi : Integrable X P) (hj : Integrable Y P)
    {D : ℝ} (he : ∀ ω, |Y ω - X ω| ≤ D) :
    |absMean P Y - absMean P X| ≤ D := by
  unfold absMean
  rw [← integral_sub hj.abs hi.abs]
  refine abs_integral_le_integral_abs.trans ?_
  have h : (∫ ω, abs (|Y ω| - |X ω|) ∂P) ≤ ∫ _ω, D ∂P :=
    integral_mono (hj.abs.sub hi.abs).abs (integrable_const _) fun ω =>
      (abs_abs_sub_abs_le_abs_sub _ _).trans (he ω)
  rwa [integral_const,probReal_univ,one_smul] at h

variable (hμ : ConditionB μ) (hb : (∫ x, x ∂μ) < b)
  (hp : (∫ x, x ∂μ) < p) (hm : 0 < m)
  (hd : |p-b| * lengthRatio μ b (scaleSlope μ b hm) ≤ 1/32)

include hμ hb hp hd

/-- The uniform deficit bound evaluated at a fixed displacement also
controls its first absolute moment after the change of label. -/
theorem nearby_endpoint (j : ℕ) :
    let M := fun r => absMean (iid μ)
      (fun ω => endpointValue ω r (price μ r) hm (Int.natCast_nonneg j))
    |M p - M b| ≤ (costScale μ b hm + M b) / 16 := by
  intro M
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hb
  have hm' := (Int.cast_pos (R := ℝ)).mpr hm
  let x := (j:ℝ)/m
  have hx : 0 ≤ x := div_nonneg (Nat.cast_nonneg _) hm'.le
  have hs := nearby_deficit hμ hb hp (scaleSlope_pos hμ hb hm) hd hx
  have he : (m:ℝ) * deficit μ b x ≤ M b := by
    have H := (cost_deficit hμ hb hm (Int.natCast_nonneg j)).2
    rw [Int.cast_natCast] at H
    exact H.trans ((neg_le_abs _).trans abs_integral_le_integral_abs)
  apply mean_change (integrable_endpoint hμ b (price μ b) hm _)
    (integrable_endpoint hμ p (price μ p) hm _)
  intro ω
  have hscore : endpointValue ω p (price μ p) hm (Int.natCast_nonneg j) -
      endpointValue ω b (price μ b) hm (Int.natCast_nonneg j) =
      (m:ℝ) * (deficit μ b x - deficit μ p x) := by
    rw [endpointValue_zero_label_change hρ p,Int.cast_natCast,deficit_label_change hρ p x]
    have hj : (m:ℝ) * x = j := mul_div_cancel₀ _ hm'.ne'
    linear_combination (p-b) * hj
  rw [hscore,abs_mul,abs_of_pos hm',abs_sub_comm]
  refine (mul_le_mul_of_nonneg_left hs hm'.le).trans ?_
  rw [← mul_div_assoc,mul_add,scaleSlope,mul_div_cancel₀ _ hm'.ne']
  exact div_le_div_of_nonneg_right (add_le_add le_rfl he) (by norm_num)

theorem nearby_scales :
    costScale μ p hm ≤ 4 * costScale μ b hm ∧
      costScale μ b hm ≤ 4 * costScale μ p hm := by
  constructor
  · have h := (abs_le.mp (nearby_endpoint hμ hb hp hm hd (firstMin μ b hm))).2
    have h₁ := (firstMin_absMean_bounds hμ hb hm).2
    have h₂ := (endpoint_absMean_bounds hμ hp hm (firstMin μ b hm)).2
    linarith only [h,h₁,h₂,costScale_pos hμ hb hm]
  · have h := (abs_le.mp (nearby_endpoint hμ hb hp hm hd (firstMin μ p hm))).1
    have h₁ := (firstMin_absMean_bounds hμ hp hm).2
    have h₂ := (endpoint_absMean_bounds hμ hb hm (firstMin μ p hm)).2
    linarith only [h,h₁,h₂]

end LPP.Slab
