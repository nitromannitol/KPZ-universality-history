module

public import LPP.Profile.TwoSiteIntegral

/-! # All marked experiments on the ordinary stationary space, pp. 109–110 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary

/-- Age and station of the left child, in that order. -/
abbrev Source := ℕ × ℤ

/-- The displaced law retains the source and the full original state. -/
abbrev Sample := Source × State

variable (μ : Measure ℝ) (k : ℕ) (o : Source)

def marks (σ : State) : ℝ × ℝ :=
  (cdf μ (W (-(o.1:ℤ)) σ o.2),cdf μ (W (-(o.1:ℤ)) σ (o.2+1)))

def trial (σ : State) : Trial := (marks μ o σ,σ)

def success (σ : State) : Prop :=
  MarkedPair o.1 o.2 0 k 0 (marks μ o σ).1 (marks μ o σ).2 σ

def output (σ : State) : Row :=
  markedOutput o.1 o.2 0 (marks μ o σ).1 (marks μ o σ).2 σ

def observed (r : Sample) : Row := output μ r.1 r.2

@[fun_prop] theorem measurable_marks : Measurable (marks μ o) := by
  have h (i : ℤ) := (monotone_cdf μ).measurable.comp
    ((measurable_pi_apply i).comp (measurable_W (-(o.1:ℤ))))
  exact (h o.2).prodMk (h (o.2+1))

@[fun_prop] theorem measurable_trial : Measurable (trial μ o) :=
  (measurable_marks ..).prodMk measurable_id

theorem measurableSet_success : MeasurableSet {σ | success μ k o σ} :=
  (measurableSet_pairEvent o.1 o.2 0 k).preimage (measurable_trial μ o)

@[fun_prop] theorem measurable_output : Measurable (output μ o) :=
  (measurable_result.comp (measurable_tag o.1 o.2)).comp (measurable_trial μ o)

@[fun_prop] theorem measurable_observed : Measurable (observed μ) :=
  measurable_from_prod_countable_right fun o => measurable_output μ o

variable {μ k o} {σ : State}

theorem success.range (h : success μ k o σ) :
    o.2 ∈ Icc (-(o.1:ℤ)) 0 ∧ o.2+1 ∈ Icc ((k:ℤ)-o.1) k := by
  simpa only [zero_sub] using MarkedPair.range h

theorem success.age (h : success μ k o σ) : k ≤ o.1 + 1 := by
  have h' := (MarkedPair.dist h).2
  omega

end LPP.SeparationLaw
