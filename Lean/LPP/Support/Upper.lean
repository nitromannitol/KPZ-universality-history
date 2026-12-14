module

public import LPP.Support.UpperBasic
import Mathlib.Tactic.Linarith

/-!
# The upper support of a nonconstant limit, Lemma 5.1

If the support had a finite supremum a, it would contain a point below a.
Choose r above that point but below a, then choose t sufficiently close to
a that 2t-r exceeds a. The transferred bound puts positive mass on a closed
half-line strictly above a, contradicting the definition of support.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Support

variable {P : ℕ → ProbabilityMeasure ℝ} {Q : ProbabilityMeasure ℝ}

theorem UpperTransfer.not_bddAbove (transfer : UpperTransfer P)
    (hlim : Tendsto P atTop (𝓝 Q))
    (hQ : ¬ ∃ a : ℝ, ∀ᵐ x ∂(Q : Measure ℝ), x = a) :
    ¬ BddAbove (Q : Measure ℝ).support := by
  intro hbd
  let S := (Q : Measure ℝ).support
  let a := sSup S
  have hae : ∀ᵐ z ∂(Q : Measure ℝ), z ∈ S := Measure.support_mem_ae
  have hbelow : ∃ x ∈ S, x < a := by
    by_contra hn
    refine hQ ⟨a,?_⟩
    filter_upwards [hae] with z hz
    exact le_antisymm (le_csSup hbd hz) (not_lt.mp fun h => hn ⟨z,hz,h⟩)
  obtain ⟨x,hx,hxa⟩ := hbelow
  obtain ⟨r,hxr,hra⟩ := exists_between hxa
  obtain ⟨t,hrt,hta⟩ := exists_between (show (a+r)/2 < a by linarith only [hra])
  obtain ⟨q,haq,hqt⟩ := exists_between (show a < 2*t-r by linarith only [hrt])
  obtain ⟨y,hy,hty⟩ := exists_lt_of_lt_csSup (show S.Nonempty from ⟨x,hx⟩) hta
  have ht : 0 < (Q : Measure ℝ) (Ioi t) :=
    (Measure.mem_support_iff_forall y).mp hy _ (Ioi_mem_nhds hty)
  have hr : 0 < (Q : Measure ℝ) (Iio r) :=
    (Measure.mem_support_iff_forall x).mp hx _ (Iio_mem_nhds hxr)
  have hz : (Q : Measure ℝ) (Ici q) = 0 := by
    apply measure_eq_zero_iff_ae_notMem.mpr
    filter_upwards [hae] with z hz
    exact not_le.mpr ((le_csSup hbd hz).trans_lt haq)
  have hp := transfer.closed_pos hlim hqt ht hr
  rw [measureReal_def,hz,ENNReal.toReal_zero] at hp
  exact lt_irrefl _ hp

theorem UpperTransfer.upper_pos (transfer : UpperTransfer P)
    (hlim : Tendsto P atTop (𝓝 Q))
    (hQ : ¬ ∃ a : ℝ, ∀ᵐ x ∂(Q : Measure ℝ), x = a) (s : ℝ) :
    0 < (Q : Measure ℝ).real (Ioi s) := by
  obtain ⟨y,hy,hsy⟩ := not_bddAbove_iff.mp (transfer.not_bddAbove hlim hQ) s
  exact ENNReal.toReal_pos
    ((Measure.mem_support_iff_forall y).mp hy _ (Ioi_mem_nhds hsy)).ne'
    (measure_ne_top _ _)

end LPP.Support
