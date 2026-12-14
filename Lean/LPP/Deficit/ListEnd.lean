module

public import LPP.Deficit.ListBasic
public import LPP.Deficit.ClipTail
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Moment of the unrestricted suffix from the final window, p. 100 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {s T H : ℤ} {M w : ℕ} {v d q F t c C y : ℝ} {I : ℕ → Finset ℤ}

/-- No restriction is needed on the terminal window. The initial station
of the suffix suffices in the two-sided score estimate (7.3). -/
theorem exp_endClip (hc : 0 < c) (hC : 0 < C) (ht : 0 < t) (htc : t < c)
    (h₂ : T ≤ (M:ℤ)*H+H) (hw : 0 < w)
    (hi : ∀ i ∈ I M, |(i:ℝ)-y| ≤ w)
    (h : ∀ (s : ℤ) (c₀ z : ℝ), 0 ≤ z →
      (iid μ).real (layerAlarm s H v c₀ w d q F c z) ≤ C*Real.exp (-c*z)) :
    Integrable (fun ω => Real.exp (t*endClip s T H M d q F I ω)) (iid μ) ∧
      (∫ ω, Real.exp (t*endClip s T H M d q F I ω) ∂iid μ) ≤ 1+C*t/(c-t) := by
  have hm : Measurable (endClip s T H M d q F I) := measurable_clip ..
  have h₀ (ω : Site → ℝ) : 0 ≤ endClip s T H M d q F I ω := by
    simpa only [neg_zero] using
      (show -0 ≤ endClip s T H M d q F I ω from floor_le_clip)
  refine Rhone.Probability.integrable_exp_mul_of_tail (iid μ) hm
    (.of_forall h₀) ht htc hC.le ?_
  intro z hz
  let u := cutTime s H M
  let c₀ := y-v*u
  rw [← neg_mul]
  refine (measureReal_mono ?_).trans (h u c₀ z hz.le)
  intro ω hω
  change z < clip u (s+T) d q F 0 (I M) (endWindow H (I M)) ω at hω
  obtain ⟨i,hi',j,_,hij,hz'⟩ := lt_clip (by simpa only [neg_zero] using hz.le) hω
  obtain ⟨π,hπ⟩ := exists_geodesic ω hij
  refine ⟨_,_,π,(layer_site ..).ge,?_,.inl ?_,?_⟩
  · rw [layer_site]
    unfold u cutTime
    omega
  · have he : x v c₀ w (site i u) = (i-y)/w := by
      rw [x,layer_site]
      simp only [site,c₀]
      ring
    rw [he,abs_div,abs_of_pos (show (0:ℝ) < w from Nat.cast_pos.mpr hw),div_le_one (Nat.cast_pos.mpr hw)]
    exact hi i hi'
  · rw [← K_eq_geodesic_score ω d q hij (show π.IsGeodesic ω from hπ)]
    exact hz'.trans_le (le_add_of_nonneg_right (mul_nonneg hc.le (diam_nonneg ..)))

end LPP.Deficit
