module

public import LPP.Slab.TiltCostBasic
public import LPP.Tube.Uniform
public import LPP.LowerTail.FreeUnique
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Covering starts at the tilted width, (6.13), p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Slab
open LowerTail Tube Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {b q ρ c D A V E : ℝ}
  {H : ℤ} {N W w : ℕ}

/-- A high endpoint from one of the first W starting points yields
a deviation in a block of width w. Take half the threshold to pass
from a closed comparison of scores to an open deviation event. -/
theorem tilt_score_cover (hH : 0 < H) (hw : 0 < w) (hc : 0 < c)
    (hD : 0 < D) (hA : 0 < A) (hV : 0 < V) (hN : N+1 ≤ W)
    (ht : ∀ γ z : ℝ, 0 ≤ z →
      (iid μ).real (deviation H ρ γ w b q V c z) ≤ E * exp (-c*z)) :
    (iid μ).real {ω | ∃ i : ℕ, i ≤ N ∧ ∃ j : ℕ, D*A/4 ≤
      endpointValue (translate (i,0) ω) b q hH (Int.natCast_nonneg j)} ≤
      (⌈(W:ℝ)/w⌉₊:ℝ) * (E * exp (-c*(D*A/8/V))) := by
  let z := D*A/8/V
  let K := ⌈(W:ℝ)/w⌉₊
  let F (k : ℕ) := deviation H ρ (↑(k*w:ℕ)) w b q V c z
  have hw' : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  have hk : W ≤ K*w := by
    have hh : (W:ℝ) ≤ K*w := (div_le_iff₀ hw').mp (Nat.le_ceil _)
    exact_mod_cast hh
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
    ((measureReal_biUnion_finset_le (Finset.range K) F).trans ?_)
  · rintro ω ⟨i,hi,j,hj⟩
    let k := i/w
    have hkw : k < K := (Nat.div_lt_iff_lt_mul hw).mpr ((hi.trans_lt hN).trans_le hk)
    have hy : ((i,0):Site) ≤ ((i:ℤ)+j,H-1) := ⟨by dsimp; omega,by dsimp; omega⟩
    obtain ⟨a,ha⟩ := exists_optimal_piece ω b q hy
    rw [rowValue_translate ω b q hH hy (by simp)] at ha
    simp only [add_sub_cancel_left] at ha
    have hs : D*A/8 < a.rowScore ω b q := by
      rw [ha]
      exact lt_of_lt_of_le (by linarith only [mul_pos hD hA] : D*A/8 < D*A/4) hj
    refine mem_iUnion₂.mpr ⟨k,Finset.mem_range.mpr hkw,⟨(i,0),((i:ℤ)+j,H-1),a⟩,
      le_rfl,by dsimp; omega,?_,(i,0),a.visits_start,?_⟩
    · have hi' : i % w + k*w = i := by simpa only [k, Nat.mul_comm w] using Nat.mod_add_div i w
      have he : (i:ℝ) - (↑(k*w:ℕ):ℝ) = (i%w:ℕ) := by
        rw [sub_eq_iff_eq_add]
        exact_mod_cast hi'.symm
      simp only [position,Int.cast_natCast, Int.cast_zero,mul_zero,sub_zero,he,
        abs_of_nonneg (Nat.cast_nonneg _ : 0 ≤ (↑(i%w:ℕ):ℝ))]
      exact Nat.cast_le.mpr (Nat.mod_lt _ hw).le
    · exact (div_lt_div_of_pos_right hs hV).trans_le (le_add_of_nonneg_right (by positivity))
  · refine (Finset.sum_le_sum (s := Finset.range K)
      (fun k _ => ht (↑(k*w:ℕ)) z (by unfold z; positivity))).trans ?_
    rw [Finset.sum_const,nsmul_eq_mul,Finset.card_range]

end LPP.Slab
