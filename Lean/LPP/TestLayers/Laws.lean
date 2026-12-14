module

public import LPP.TestLayers.Transfer
public import LPP.TestLayers.Separated

/-! # Tests of the old array at the random meeting or displaced source -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal

namespace LPP.TestLayers
open BlockDensity RewardTubes RewardTrial ReportGrid ReportAges SeparationLaw
open Stationary LowerTail Profile

def oldFailure (g : Grid) (n k : ℕ) (K : ℝ) (E : Site → Set ArrayEnv) : Set State :=
  {s | ∃ o : Source, meeting k o s ∧ kept g n K o ∧ halfTurn 0 (weights s) ∈ E (point o)}

def sourceFailure (E : Site → Set ArrayEnv) : Set Sample :=
  {x | halfTurn 0 (weights x.2) ∈ E (point x.1)}

/-- The two experiments use the same tests and the same constants. -/
def Rare (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (g : Grid) (n k : ℕ) (K D : ℝ) (E : Site → Set ArrayEnv) : Prop :=
  (ν : Measure State).real (oldFailure g n k K E) ≤ 4*(n:ℝ)^(-D) ∧
    (truncated μ ν g n k K).real (sourceFailure E) ≤ 4*(n:ℝ)^(-D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v K D : ℝ} {n k : ℕ} {g : Grid}
    {ν : ProbabilityMeasure State} {o : Source} {E : Site → Set ArrayEnv}

theorem transfer (hμ : ConditionB μ) (r : Realization μ v) (hn : 2 ≤ n) (hK : 1 ≤ K)
    (hg : g.Valid) (ht : 16*g.T ≤ (n:ℤ)) (k : ℕ)
    (he : ∀ z, (iid μ).real (E z) ≤ (n:ℝ)^(-(D+2*(K+1)))) :
    Rare μ r.ν g n k K D E := by
  constructor
  · refine candidates_bound hn hK (r.ν : Measure State) (F := fun o =>
      {s | halfTurn 0 (weights s) ∈ E (point o)}) ?_ (fun o => (actual_bound r.law _).trans (he _))
    refine ae_of_all _ fun s hs => ?_
    obtain ⟨o,hm,ho,ha⟩ := hs
    refine ⟨o,?_,ha⟩
    have hh := kept_age hn hK hg ht ho
    obtain ⟨h₁,h₂⟩ := hm.range
    rw [candidates,Finset.mem_product,Finset.mem_range,Finset.mem_Icc]
    exact ⟨by omega,by omega,h₂⟩
  · let := displaced_finite hμ r k
    rw [truncated,measureReal_restrict_apply' (measurableSet_accepted ..)]
    refine candidates_bound hn hK (displaced μ r.ν k) (F := fun o =>
      {x | x.1 = o ∧ halfTurn 0 (weights x.2) ∈ E (point o)}) ?_
      (fun o => (source_bound r.law k o _).trans (he _))
    filter_upwards [ae_success μ r.ν k] with x hx
    intro hs
    exact ⟨x.1,mem_candidates μ k hx (kept_age hn hK hg ht hs.2),rfl,hs.1⟩

end LPP.TestLayers
