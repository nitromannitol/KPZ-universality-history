module

public import Mathlib.MeasureTheory.Measure.Portmanteau
public import Mathlib.MeasureTheory.Measure.Support

/-!
# Transferring upper and lower tails under weak convergence, Lemma 5.1

The comparison hypothesis applies to open half-lines for the approximating
laws. Portmanteau supplies these two input estimates. The output first
passes to the limit on a closed half-line.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.Support

/-- The probability comparison needed from the finite-dimensional problem. -/
def UpperTransfer (P : ℕ → ProbabilityMeasure ℝ) : Prop :=
  ∀ r t q : ℝ, q < 2*t-r → ∀ p : ℝ, 0 < p →
    (∀ᶠ n in atTop, p ≤ (P n : Measure ℝ).real (Ioi t) ∧
      p ≤ (P n : Measure ℝ).real (Iio r)) →
    ∃ b : ℝ, 0 < b ∧ ∀ᶠ n in atTop, b ≤ (P n : Measure ℝ).real (Ioi q)

variable {P : ℕ → ProbabilityMeasure ℝ} {Q : ProbabilityMeasure ℝ}

theorem eventual_lower_open (hlim : Tendsto P atTop (𝓝 Q)) {G : Set ℝ}
    (ho : IsOpen G) (hg : 0 < (Q : Measure ℝ) G) :
    ∃ p : ℝ, 0 < p ∧ ∀ᶠ n in atTop, p ≤ (P n : Measure ℝ).real G := by
  have hr : 0 < (Q : Measure ℝ).real G :=
    ENNReal.toReal_pos hg.ne' (measure_ne_top _ _)
  obtain ⟨p,hp,hp'⟩ := exists_between hr
  have he := (ENNReal.ofReal_lt_iff_lt_toReal hp.le (measure_ne_top (Q : Measure ℝ) G)).mpr hp'
  have hl := ProbabilityMeasure.le_liminf_measure_open_of_tendsto hlim ho
  refine ⟨p,hp,?_⟩
  filter_upwards [eventually_lt_of_lt_liminf (he.trans_le hl)] with n hn
  exact (ENNReal.ofReal_le_iff_le_toReal (measure_ne_top (P n : Measure ℝ) G)).mp hn.le

theorem lower_closed_of_eventual (hlim : Tendsto P atTop (𝓝 Q)) {F : Set ℝ}
    (hc : IsClosed F) {b : ℝ} (he : ∀ᶠ n in atTop, b ≤ (P n : Measure ℝ).real F) :
    b ≤ (Q : Measure ℝ).real F := by
  have h : ∀ᶠ n in atTop, ENNReal.ofReal b ≤ (P n : Measure ℝ) F := by
    filter_upwards [he] with n hn
    exact (ENNReal.ofReal_le_iff_le_toReal (measure_ne_top (P n : Measure ℝ) F)).mpr hn
  apply (ENNReal.ofReal_le_iff_le_toReal (measure_ne_top (Q : Measure ℝ) F)).mp
  apply le_trans _ (ProbabilityMeasure.limsup_measure_closed_le_of_tendsto hlim hc)
  simpa only [limsup_const] using limsup_le_limsup h

theorem UpperTransfer.closed_pos (transfer : UpperTransfer P) (hlim : Tendsto P atTop (𝓝 Q))
    {r t q : ℝ} (hq : q < 2*t-r) (ht : 0 < (Q : Measure ℝ) (Ioi t))
    (hr : 0 < (Q : Measure ℝ) (Iio r)) :
    0 < (Q : Measure ℝ).real (Ici q) := by
  obtain ⟨u,hu,hu'⟩ := eventual_lower_open hlim isOpen_Ioi ht
  obtain ⟨v,hv,hv'⟩ := eventual_lower_open hlim isOpen_Iio hr
  have he : ∀ᶠ n in atTop, min u v ≤ (P n : Measure ℝ).real (Ioi t) ∧
      min u v ≤ (P n : Measure ℝ).real (Iio r) := by
    filter_upwards [hu',hv'] with n hn hn'
    exact ⟨(min_le_left ..).trans hn,(min_le_right ..).trans hn'⟩
  obtain ⟨b,hb,hb'⟩ := transfer r t q hq (min u v) (lt_min hu hv) he
  refine hb.trans_le (lower_closed_of_eventual hlim isClosed_Ici ?_)
  filter_upwards [hb'] with n hn
  exact hn.trans (measureReal_mono Ioi_subset_Ici_self)

end LPP.Support
