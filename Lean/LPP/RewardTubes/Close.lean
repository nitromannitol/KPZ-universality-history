module

public import LPP.RewardTubes.Bins
public import LPP.RewardTubes.Conditioned
import Mathlib.Tactic.Ring

/-! # Positive probability of two close reward maxima, p. 105 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardTubes
open Layer Priced BlockDensity LocalKernel Deficit

variable {v c c' W α β κ Y δ : ℝ} {s t k H : ℤ} {E E' G : Set ArrayEnv}

theorem freeMax_close (μ : Measure ℝ) [IsProbabilityMeasure μ] (d q A : ℝ)
    (hW : 0 < W) (hc : c' = c+k) (hd : Disjoint (tube v c W α) (tube v c' W α))
    (hE : Reads (counted s t v c W α) E) (hE' : Reads (counted s t v c' W α) E')
    (he : ∀ ω, ω ∈ E' ↔ translate (site k 0) ω ∈ E)
    (hκ : 0 < κ) (hδ : δ ≤ binShare Y κ)
    (hbad : (iid μ).real ((E ∩ E') \ G) ≤ δ * (iid μ).real (E ∩ E'))
    (hr : ∀ ω ∈ (E ∩ E') ∩ G, freeMax s t d q A v c W α ω ∈ Icc 0 Y) :
    binShare Y κ * (iid μ).real (E ∩ E') ≤ (iid μ).real (((E ∩ E') ∩ G) ∩
      {ω | |freeMax s t d q A v c W α ω - freeMax s t d q A v c' W α ω| ≤ κ}) := by
  refine same_bin (hE.1.inter hE'.1) (measurable_freeMax ..) (measurable_freeMax ..)
    hκ hδ ?_ hbad hr
  intro I hI
  have hx : (iid μ).real E' = (iid μ).real E := by
    rw [show E' = translate (site k 0) ⁻¹' E from Set.ext he]
    exact (iid_translate μ _).measureReal_preimage hE.1.nullMeasurableSet
  have hh : (iid μ).real ((E ∩ E') ∩ (freeMax s t d q A v c W α ⁻¹' I)) =
      (iid μ).real (E ∩ (freeMax s t d q A v c W α ⁻¹' I)) * (iid μ).real E' := by
    rw [inter_right_comm]
    exact Reads.inter_real μ (hE.inter (reads_freeMax _ _ _ _ _ _ _ _ _ hI)) hE'
      (counted_disjoint _ _ hd)
  rw [hh,freeMax_pair_inter μ d q A hW hc hd hE hE' he hI hI,
    Reads.inter_real μ hE hE' (counted_disjoint _ _ hd),hx]
  ring

/-- In particular one may impose all the slice conditions in the two
cores before the comparison and intersect with any other good event. -/
theorem allCores_close (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (s : ℤ) (hH : 0 < H) (n : ℕ) (d q A F : ℝ)
    (hW : 0 < W) (hb : β ≤ α) (hc : ∃ k : ℤ, c' = c+k)
    (hd : Disjoint (tube v c W α) (tube v c' W α))
    (hκ : 0 < κ) (hδ : δ ≤ binShare Y κ) :
    let C := allCores s H n d q F v c W β ∩ allCores s H n d q F v c' W β
    let f := freeMax s (cutTime s H n) d q A v c W α
    let g := freeMax s (cutTime s H n) d q A v c' W α
    (iid μ).real (C \ G) ≤ δ * (iid μ).real C →
    (∀ ω ∈ C ∩ G, f ω ∈ Icc 0 Y) →
    binShare Y κ * (iid μ).real C ≤ (iid μ).real ((C ∩ G) ∩ {ω | |f ω-g ω| ≤ κ}) := by
  intro C f g hbad hr
  have hE := reads_allCores s hH n d q F v c W hb
  have hE' := reads_allCores s hH n d q F v c' W hb
  exact same_bin (hE.1.inter hE'.1) (measurable_freeMax ..) (measurable_freeMax ..)
    hκ hδ (fun _ hI => allCores_pair μ s hH n d q A F hW hb hc hd hI hI) hbad hr

end LPP.RewardTubes
