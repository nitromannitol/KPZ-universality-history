module

public import LPP.Growth.Connect
public import LPP.LowerTail.IntervalMax

/-! # Applying (5.5) to starts in a bounded number of windows, p. 67 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {h l : ℤ} {p V : ℝ}
  (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
  (hh : 0 < h) (hl : 0 < l) {N K : ℕ}

include hμ hp

/-- Cover an interval of N+1 starts by K translated cost bands. -/
theorem freeStartMax_connection_cover (hN : N < K * width μ p hh) (t : ℝ) :
    (iid μ).real {ω | t + 6 * costScale μ p hh < freeStartMax p (price μ p) hl N ω} ≤
      K * (2 * (iid μ).real {ω | t < freeScore p (price μ p) (add_pos hl hh) ω}) := by
  let W := width μ p hh
  let q := price μ p
  let Z := t + 6 * costScale μ p hh
  have hw : 0 < W := widthAt_pos hμ hp le_rfl
  let d (k : ℕ) : Site := (↑(k * W), 0)
  let F (k : ℕ) := slabTest p q hl (W-1) Z (d k)
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((measureReal_biUnion_finset_le (Finset.range K) F).trans ?_)
  · intro ω hω
    obtain ⟨i, hi, hv⟩ := freeStartMax_attained p q hl N ω
    let k := i / W
    have hk : k < K := (Nat.div_lt_iff_lt_mul hw).mpr (hi.trans_lt hN)
    refine mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr hk, ?_⟩
    apply (mem_slabTest_iff p q hl (W-1) Z (d k) ω).mpr
    refine ⟨i, ?_, ?_⟩
    · have hr : i % W + k * W = i := by
        simpa only [k, Nat.mul_comm W] using Nat.mod_add_div i W
      have ht := Nat.mod_lt i hw
      simp only [d, mem_Icc]
      omega
    · change Z < freeScore p q hl (translate (i,0) ω)
      rw [← hv]
      exact hω
  · refine (Finset.sum_le_sum (s := Finset.range K) fun k _ =>
      slabTest_connection hμ hp hh hl (show W-1 < W by omega) t (d k)).trans_eq ?_
    simp

theorem interval_connection_cover (hN : N < K * width μ p hh) (t : ℝ) (d : Site) :
    (iid μ).real {ω | ∃ i ∈ Icc d.1 (d.1 + (N : ℤ)),
      t + 6 * costScale μ p hh < freeScore p (price μ p) hl (translate (i,d.2) ω)} ≤
      K * (2 * (iid μ).real {ω | t < freeScore p (price μ p) (add_pos hl hh) ω}) := by
  have he : {ω | ∃ i ∈ Icc d.1 (d.1 + (N : ℤ)),
      t + 6 * costScale μ p hh < freeScore p (price μ p) hl (translate (i,d.2) ω)} =
      slabTest p (price μ p) hl N (t + 6 * costScale μ p hh) d :=
    Set.ext fun ω => (mem_slabTest_iff ..).symm
  rw [he,slabTest_law]
  exact freeStartMax_connection_cover hμ hp hh hl hN t

end LPP.Growth
