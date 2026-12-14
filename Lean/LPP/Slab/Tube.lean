module

public import LPP.Slab.TubeCover
import Mathlib.Tactic.Linarith

/-! # The two probability-one-half tube estimates of Lemma 6.4, p. 75 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open Tube Shape LowerTail

variable {p q ρ R F A c z : ℝ} {H k : ℤ} {N w : ℕ}

/-- Exiting the tube uses up the whole threshold and a further F units
of the scale. Only the vertices contributing to the score are required. -/
theorem tubeBound_subset_exitLow (hH : 0 < H) (hw : 0 < w) (hA : 0 < A)
    (hc : 0 < c) (hN : (N:ℝ) + 1 ≤ R*w) :
    tubeBound H ρ R w p q A c z ⊆ exitLow p q ρ H N ((z+F)/c*w) (-F*A) := by
  rintro ω hω i hi y a ⟨v,hv,hx⟩
  let b : Piece := ⟨(i,0),(y,H-1),a⟩
  have hi' : |position ρ b.start| ≤ R*w := by
    simp only [position,b,Int.cast_zero,mul_zero,sub_zero,Int.cast_natCast,
      abs_of_nonneg (Nat.cast_nonneg (α := ℝ) i)]
    exact (Nat.cast_le.mpr hi).trans ((le_add_of_nonneg_right zero_le_one).trans hN)
  have ht := hω b le_rfl (by dsimp [b]; omega) hi' v hv
  have hw' : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  have hu := (div_lt_iff₀' hc).mp ((lt_div_iff₀ hw').mpr hx)
  rw [← mul_div_assoc] at hu
  change b.score ω p q ≤ -F*A
  rw [← div_le_iff₀ hA]
  linarith only [ht,hu]

/-- The same bound applies to a suffix starting at any cut row k. -/
theorem tubeBound_subset_restLow (hA : 0 < A) (hc : 0 < c) (hk : 0 ≤ k) (hkH : k < H) :
    tubeBound H ρ R w p q A c z ⊆ restLow p q ρ H k (R*w) (z*A) := by
  intro ω hω i hi y a
  let b : Piece := ⟨(i,k),(y,H-1),a⟩
  have ht := hω b hk (by dsimp [b]; omega) hi (i,k) a.visits_start
  exact (div_le_iff₀ hA).mp ((le_add_of_nonneg_right (by positivity)).trans ht)

/-- Uniform choices at height H, independent of the number and sizes of
the shorter slabs. The two events are decreasing in the whole field. -/
theorem tube_low {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}
    (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hR : 0 < R) (hF : 0 < F) :
    ∃ R' C : ℝ, 0 < R' ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p, ∀ {H : ℤ} (hH : 0 < H),
        (∀ N : ℕ, (N:ℝ)+1 ≤ R*width μ p hH →
          1/2 ≤ (iid μ).real (exitLow p (price μ p) ρ H N
            (R'*width μ p hH) (-F*costScale μ p hH))) ∧
        (∀ k : ℤ, 0 ≤ k → k < H →
          1/2 ≤ (iid μ).real (restLow p (price μ p) ρ H k
            (R'*width μ p hH) (C*costScale μ p hH))) := by
  obtain ⟨c,hc,h⟩ := tubeBound_half hμ hp₀ hI
  obtain ⟨z,hz,he⟩ := h R hR
  have hR' : 0 < (z+F)/c := by positivity
  obtain ⟨C,hC,hr⟩ := h _ hR'
  refine ⟨_,C,hR',hC,?_⟩
  intro p hp ρ hρ H hH
  have hp' := hp₀.trans_le hp.1
  have hA := costScale_pos hμ hp' hH
  have hw : 0 < width μ p hH := widthAt_pos hμ hp' le_rfl
  exact ⟨fun N hN => (he p hp ρ hρ hH).trans
      (measureReal_mono (tubeBound_subset_exitLow hH hw hA hc hN)),
    fun k hk hkH => (hr p hp ρ hρ hH).trans
      (measureReal_mono (tubeBound_subset_restLow hA hc hk hkH))⟩

end LPP.Slab
