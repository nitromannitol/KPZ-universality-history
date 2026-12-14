module

public import LPP.Connection.Exposure

/-! # Exposing fresh layers in succession, pp. 108–109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Successive
open Layer Priced BlockDensity RewardTubes RewardTrial

/-- Splicing a new block commutes with keeping the prescribed exterior fixed. -/
theorem splice_exchange (U D : Set Site) (ω η ζ : ArrayEnv) :
    splice U (ω,splice D (η,ζ)) = splice D (splice U (ω,η),splice U (ω,ζ)) := by
  funext z
  by_cases h : z ∈ D <;> simp [splice,h]

/-- First choose an array in E, then resample the fresh sites in D.
The earlier event need not be invariant if its consequences already enter Z. -/
theorem step {μ : Measure ℝ} [IsProbabilityMeasure μ] {U D : Set Site}
    {ω : ArrayEnv} {E Z : Set ArrayEnv} {a : ℝ}
    (hE : MeasurableSet E) (hZ : MeasurableSet Z) (ha : 0 ≤ a)
    (hs : ∀ η ∈ E, a ≤ (iid μ).real (test U ω {ζ | splice D (η,ζ) ∈ Z})) :
    (iid μ).real (test U ω E)*a ≤ (iid μ).real (test U ω Z) := by
  refine Connection.splice_lower D (Connection.measurable_test U ω hE)
    (Connection.measurable_test U ω hZ) ha ?_
  intro η hη
  have h : test D η (test U ω Z) =
      test U ω {ζ | splice D (splice U (ω,η),ζ) ∈ Z} := by
    ext ζ
    simp only [test,mem_ofPred,splice_exchange U D ω η ζ]
  rw [h]
  exact hs _ hη

theorem measurableSet_prefix {E : ℕ → Set ArrayEnv} {n : ℕ}
    (he : ∀ i < n, MeasurableSet (E i)) :
    MeasurableSet {η | ∀ i < n, η ∈ E i} := by
  simp only [ofPred_forall]
  exact MeasurableSet.iInter fun i => MeasurableSet.iInter fun h => he i h

/-- A product lower bound for simultaneous reward trials. -/
theorem many {μ : Measure ℝ} [IsProbabilityMeasure μ] {U : Set Site}
    {ω : ArrayEnv} {D : ℕ → Set Site} {E : ℕ → Set ArrayEnv} {n : ℕ} {m : ℝ}
    (hm : 0 ≤ m) (he : ∀ i < n, Reads (D i) (E i))
    (hd : ∀ i < n, ∀ j < n, i ≠ j → Disjoint (D i) (D j))
    (hs : ∀ i < n, m ≤ (iid μ).real (test U ω (E i))) :
    m^n ≤ (iid μ).real (test U ω {η | ∀ i < n, η ∈ E i}) := by
  induction n with
  | zero =>
    simp [test]
  | succ n ih =>
    have hE := fun i (hi : i < n) => he i (Nat.lt_succ_of_lt hi)
    have hf := ih hE (fun i hi j hj => hd i (Nat.lt_succ_of_lt hi) j
      (Nat.lt_succ_of_lt hj)) (fun i hi => hs i (Nat.lt_succ_of_lt hi))
    rw [pow_succ]
    refine (mul_le_mul_of_nonneg_right hf hm).trans (step (D := D n)
      (measurableSet_prefix (fun i hi => (hE i hi).1))
      (measurableSet_prefix (fun i hi => (he i hi).1)) hm ?_)
    intro η hη
    refine (hs n (Nat.lt_succ_self n)).trans (measureReal_mono ?_ (measure_ne_top _ _))
    intro ζ hζ i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
    · refine ((hE i h).2 η _ ?_).mp (hη i h)
      intro z hz
      have hn := Set.disjoint_left.mp (hd i hi n (Nat.lt_succ_self _) h.ne) hz
      exact (ite_eq_right hn).symm
    exact ((he i hi).splice_iff (Set.Subset.refl _) η _).mpr hζ

end LPP.Successive
