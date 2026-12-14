module

public import LPP.Slab.LowStartCover

/-! # Simultaneous low scores at a single shorter height, Lemma 6.4 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c A R δ : ℝ}
  {l u : ℤ} {N W : ℕ} (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
  (hl : 0 < l) (hA : 0 < A) (hc : 0 < c) (hd : c*A ≤ freeAbsMean μ p hl)
  (hu : 0 < u) (hul : u < l) (hsmall : 3 * costScale μ p hu ≤ (c/8) * (1/68) * A)

include hμ hp hl hA hc hd hu hul hsmall

/-- A single block of at most wᵤ starts. -/
theorem low_start_block (hN : N < width μ p hu) :
    (1/68:ℝ) ≤ (iid μ).real {ω | freeStartMax p (price μ p) (sub_pos.mpr hul) N ω ≤
      -(c/8)*A} := by
  refine low_start_connection hμ hp hu (sub_pos.mpr hul) hA (by positivity) hsmall ?_ hN
  have he : freeScore p (price μ p) (add_pos hu (sub_pos.mpr hul)) =
      freeScore p (price μ p) hl := by congr 1; omega
  rw [he]
  exact low_origin hμ hp hl hd

variable (hR : 0 < R) (hδ : 0 < δ) (hw : δ * (W:ℝ) ≤ width μ p hu) (hN : (N:ℝ)+1 ≤ R * W)

include hR hδ hw hN

/-- A common lower probability for any interval of at most RW starts. -/
theorem low_start :
    (1/68:ℝ)^⌈R/δ⌉₊ ≤ (iid μ).real {ω | freeStartMax p (price μ p) (sub_pos.mpr hul) N ω ≤
      -(c/8)*A} := by
  have hw' : 0 < width μ p hu := widthAt_pos hμ hp le_rfl
  exact low_start_blocks hμ hp (sub_pos.mpr hul) hw' (by norm_num)
    (low_start_block hμ hp hl hA hc hd hu hul hsmall (by omega))
    (low_start_cover_index hR hδ hw hN)

/-- Use the decreasing representative for subsequent applications of Harris. -/
theorem low_start_event (d : Site) :
    (1/68:ℝ)^⌈R/δ⌉₊ ≤ (iid μ).real
      (lowStarts p (price μ p) (sub_pos.mpr hul) N (-(c/8)*A) d) := by
  rw [lowStarts_law hμ hp]
  exact low_start hμ hp hl hA hc hd hu hul hsmall hR hδ hw hN

/-- The same bound at every deterministic location. -/
theorem low_start_translate (d : Site) :
    (1/68:ℝ)^⌈R/δ⌉₊ ≤ (iid μ).real {ω | freeStartMax p (price μ p) (sub_pos.mpr hul) N
      (translate d ω) ≤ -(c/8)*A} :=
  (low_start_event hμ hp hl hA hc hd hu hul hsmall hR hδ hw hN d).trans_eq
    (measureReal_congr (lowStarts_ae hμ hp (sub_pos.mpr hul) N (-(c/8)*A) d))

end LPP.Slab
