module

public import LPP.CloseLists.Probability
public import LPP.CloseLists.Net

/-! # Estimating the close path event from a finite cover -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.CloseLists
open Layer BlockDensity Alternation Deficit

variable {T H : ℤ} {M : ℕ} {d q A v c W D ε δ r N q₀ : ℝ}

/-- The net can be chosen separately for each first array. Only its
cardinality and radius need uniform bounds. -/
theorem closeHit_net_le (μ : Measure ℝ) [IsProbabilityMeasure μ] {Bad : Set ArrayEnv}
    (hW : 0 < W) (hH : 0 < H) (hM : (M:ℤ)*H ≤ T) (hδ : δ ≤ r)
    (hq : 0 ≤ q₀)
    (hnet : ∀ ω ∉ Bad, ∃ S : Finset (Fin (M+1) → ℝ), (S.card:ℝ) ≤ N ∧
      ∀ g ∈ lists T H M d q A v c W D ε ω, ∃ f ∈ S, ∀ n, |g n-f n| ≤ r)
    (hsec : ∀ f : Fin (M+1) → ℝ,
      N*(iid μ).real (movingListHit 0 T H M d q (D*A) v c W (2*r) f) ≤ q₀) :
    ((iid μ).prod (iid μ)).real (closeHit T d q A v c W D ε δ) ≤
      (iid μ).real Bad + q₀ := by
  refine closeHit_le μ hq ?_
  intro ω hω
  obtain ⟨S,hcard,hs⟩ := hnet ω hω
  refine (measureReal_mono (section_subset hW hH hM hδ hs) (measure_ne_top _ _)).trans
    ((measureReal_biUnion_finset_le _ _).trans ?_)
  rcases S.eq_empty_or_nonempty with rfl | hS
  · rw [Finset.sum_empty]
    exact hq
  obtain ⟨f,_,hf⟩ := Finset.exists_max_image S
    (fun f => (iid μ).real (movingListHit 0 T H M d q (D*A) v c W (2*r) f)) hS
  refine (Finset.sum_le_sum hf).trans ?_
  rw [Finset.sum_const,nsmul_eq_mul]
  exact (mul_le_mul_of_nonneg_right hcard measureReal_nonneg).trans (hsec f)

end LPP.CloseLists
