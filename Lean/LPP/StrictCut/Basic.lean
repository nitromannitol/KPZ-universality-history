module

public import LPP.SeparationLaw.Segments
public import LPP.SeparationLaw.Past

/-! # Continuations and selected stations at a cut, §9.3 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

/-- s is the age at the cut. The modified layer is strictly earlier. -/
def After (s : ℕ) : Option Source → Prop
  | none => True
  | some o => s < o.1

/-- The ordinary row is pinned at the preceding layer. The modified
row retains the pinning from its source experiment. -/
def prior (μ : Measure ℝ) (s : ℕ) : Option Source → State → Row
  | none => pinned (-(s:ℤ)-1)
  | some o => evolved μ o (o.1-s-1)

def cutRow (μ : Measure ℝ) (s : ℕ) (o : Option Source) (σ : State) : Row :=
  update (W (-(s:ℤ)) σ) (prior μ s o σ)

def pick (μ : Measure ℝ) (s : ℕ) (o : Option Source) (i : ℤ) (σ : State) :=
  ancestor (later s σ) s (cutRow μ s o σ) i

def terminal (μ : Measure ℝ) : Option Source → State → Row
  | none => H 0
  | some o => output μ o

def difference (μ : Measure ℝ) (k : ℕ) (o : Option Source) (σ : State) :=
  terminal μ o σ 0 - terminal μ o σ k

/-- This score is used only on a feasible continuation, namely l ∈ [i-s,i]. -/
def continuation (s : ℕ) (l i : ℤ) (σ : State) :=
  routeWeight (later s σ) s i l

def Δ (s k : ℕ) (l : ℤ) (σ : State) := continuation s l 0 σ - continuation s l k σ

def score (μ : Measure ℝ) (s : ℕ) (o : Option Source) (l i : ℤ) (σ : State) :=
  continuation s l i σ + cutRow μ s o σ l

def Feasible (s k : ℕ) (l r : ℤ) : Prop :=
  l ∈ Icc ((k:ℤ)-s) (k:ℤ) ∧ r ∈ Icc (0-(s:ℤ)) 0

def Slack (s k : ℕ) (l r : ℤ) (z ℓ : ℝ) (σ : State) : Prop :=
  z + ℓ < Δ s k l σ ∧ Δ s k r σ < z

variable {μ : Measure ℝ} {o : Option Source} {s k : ℕ} {σ : State}

@[fun_prop] theorem measurable_prior (μ : Measure ℝ) (s : ℕ) (o : Option Source) :
    Measurable (prior μ s o) := by
  cases o
  · exact measurable_pinned _
  exact measurable_evolved _ _

theorem adapted_prior {ν : ProbabilityMeasure State} {v : ℝ}
    (hv : v ∈ Ioo (0:ℝ) 1) (hlim : DirectionalLimit ν v) (ha : After s o) :
    Adapted ν (-(s:ℤ)-1) (prior μ s o) := by
  cases o with
  | none => exact pinned_past_version hv hlim _
  | some o =>
    change s < o.1 at ha
    have hh := adapted_evolved (μ := μ) hv hlim o (o.1-s-1)
    rw [show -(o.1:ℤ) + ((o.1-s-1:ℕ):ℤ) = -(s:ℤ)-1 by omega] at hh
    exact hh

@[fun_prop] theorem measurable_cutRow (μ : Measure ℝ) (s : ℕ) (o : Option Source) :
    Measurable (cutRow μ s o) :=
  measurable_update.comp ((measurable_W _).prodMk (measurable_prior ..))

@[fun_prop] theorem measurable_continuation (s : ℕ) (l i : ℤ) :
    Measurable (continuation s l i) :=
  (measurable_routeWeight s i l).comp (measurable_later s)

@[fun_prop] theorem measurable_score (μ : Measure ℝ) (s : ℕ) (o : Option Source) (l i : ℤ) :
    Measurable (score μ s o l i) :=
  (measurable_continuation ..).add ((measurable_pi_apply l).comp (measurable_cutRow ..))

theorem pick_mem (μ : Measure ℝ) (s : ℕ) (o : Option Source) (i : ℤ) (σ : State) :
    pick μ s o i σ ∈ Icc (i-s) i := ancestor_mem ..

theorem picked (μ : Measure ℝ) (s : ℕ) (o : Option Source) (i : ℤ) (σ : State) :
    score μ s o (pick μ s o i σ) i σ = Qs (later s σ) s (cutRow μ s o σ) i :=
  ancestor_attains ..

theorem pick_le (μ : Measure ℝ) (s : ℕ) (o : Option Source) (k : ℕ) (σ : State) :
    pick μ s o 0 σ ≤ pick μ s o k σ := ancestor_mono _ _ _ (Int.natCast_nonneg k)

end LPP.StrictCut
