module

public import LPP.Ancestors.Meeting

/-! # First meeting time of two stationary backward paths, p. 96 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail Slab

/-- Start at i and i+k on layer t. The infimum of the empty set is +∞. -/
def τ (t i : ℤ) (k : ℕ) (s : State) : ℕ∞ :=
  sInf ((Nat.cast : ℕ → ℕ∞) '' {n | back s (site i t) (t-n) = back s (site (i+k) t) (t-n)})

theorem gt_iff (t i : ℤ) (k n : ℕ) (s : State) :
    (n:ℕ∞) < τ t i k s ↔ back s (site i t) (t-n) ≠ back s (site (i+k) t) (t-n) := by
  constructor
  · intro h he
    exact h.not_ge (sInf_le (Set.mem_image_of_mem Nat.cast he))
  intro h
  refine lt_of_lt_of_le (ENat.natCast_lt_natCast.mpr (Nat.lt_succ_self n)) (le_sInf ?_)
  rintro _ ⟨j,hj,rfl⟩
  apply ENat.natCast_le_natCast.mpr
  by_contra! hh
  have hu : t-(n:ℤ) ≤ t-j := by omega
  change back s (site i t) (t-j) = back s (site (i+k) t) (t-j) at hj
  apply h
  rw [← back_back s (a := site i t) (by rw [layer_site]; omega) hu,hj,
    back_back s (by rw [layer_site]; omega) hu]

theorem measurable_τ (t i : ℤ) (k : ℕ) : Measurable (τ t i k) := by
  apply measurable_to_countable
  intro s
  let E (j : ℕ) := separated (t-j) j i k
  have he (η : State) (j : ℕ) :
      η ∈ E j ↔ back η (site i t) (t-j) ≠ back η (site (i+k) t) (t-j) := by
    simp only [E,separated,mem_ofPred,sub_add_cancel]
  have h : τ t i k ⁻¹' {τ t i k s} = {η | ∀ j, η ∈ E j ↔ s ∈ E j} := by
    ext η
    rw [mem_preimage,mem_singleton_iff,mem_ofPred]
    constructor
    · intro hh j
      rw [he,he,← gt_iff,← gt_iff,hh]
    intro hh
    have hm (j : ℕ) :
        back η (site i t) (t-j) = back η (site (i+k) t) (t-j) ↔
        back s (site i t) (t-j) = back s (site (i+k) t) (t-j) :=
      not_iff_not.mp ((he η j).symm.trans ((hh j).trans (he s j)))
    unfold τ
    simp_rw [hm]
  rw [h,ofPred_forall]
  apply MeasurableSet.iInter
  intro j
  have hm : MeasurableSet (E j) := measurableSet_separated ..
  by_cases hj : s ∈ E j
  · simp only [hj,iff_true]
    exact hm
  simp only [hj,iff_false]
  exact hm.compl

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B C : ℝ}

/-- The two tails of τ on record scales, (7.10). -/
theorem time_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ K c χ : ℝ, 0 < K ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B → ∀ (t i : ℤ) (k : ℕ),
        (ν : Measure State).real {s | (T.toNat:ℕ∞) < τ t i k s} ≤ K*k/(width μ p hT:ℝ) ∧
        (ν : Measure State).real {s | τ t i k s ≤ (T.toNat:ℕ∞)} ≤
          K*Real.exp (-c*((k:ℝ)/width μ p hT)^χ) := by
  obtain ⟨K,c,χ,hK,hc,hχ,h⟩ := meeting_tail hμ hp₀ hI hC hα hB
  refine ⟨K,c,χ,hK,hc,hχ,?_⟩
  intro p hp ν hν hd hm T hT hr t i k
  simpa only [← not_lt,gt_iff,Int.toNat_of_nonneg hT.le,ne_eq,not_not,sub_add_cancel] using h p hp hν hd hm hT hr (t-T) i k

end LPP.Ancestors
