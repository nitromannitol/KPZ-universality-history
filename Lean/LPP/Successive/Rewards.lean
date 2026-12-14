module

public import LPP.Successive.Step
public import LPP.Successive.Time

/-! # Simultaneous reward events on a fixed time plan -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Successive
open Layer Priced BlockDensity RewardTubes RewardTrial

theorem rewards {μ : Measure ℝ} [IsProbabilityMeasure μ] {U : Set Site}
    {ω : ArrayEnv} {p : Routes.Plan} {E : ℕ → Set ArrayEnv} {m : ℝ}
    (ht : p.Timed) (hm : 0 ≤ m)
    (he : ∀ i ≤ p.N, Reads (layers (p.start i) (p.stop i)) (E i))
    (hs : ∀ i ≤ p.N, m ≤ (iid μ).real (test U ω (E i))) :
    m^(p.N+1) ≤ (iid μ).real (test U ω {η | ∀ i ≤ p.N, η ∈ E i}) := by
  simpa only [Nat.lt_succ_iff] using
    many (D := fun i => layers (p.start i) (p.stop i)) (n := p.N+1) (E := E)
      hm (fun i hi => he i (Nat.le_of_lt_succ hi)) (fun _ _ _ _ => reward_disjoint ht)
      (fun i hi => hs i (Nat.le_of_lt_succ hi))

end LPP.Successive
