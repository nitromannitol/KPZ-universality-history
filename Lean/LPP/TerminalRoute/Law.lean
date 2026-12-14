module

public import LPP.TerminalRoute.Old
public import LPP.Refinements.Threshold
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Distribution of the exterior threshold for a fixed list, (10.6) -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

open ReportMarks (Data)

variable {t₀ i l : ℤ} {P₀ ZY : ℝ} {z z' : Data} {e : Bool} {a' b' : Site}

variable {L : Bool → ℤ → ℝ}

open scoped ENNReal
open RewardTrial Refinements

variable {sel : Option Site} {z₀ ℓ a₀ : ℝ} {D : Set Site}

/-- The conditional estimate obtained on the good exterior from Proposition 8.2. -/
def Tested (μ : Measure ℝ) [IsProbabilityMeasure μ] (r : Targets.Frame) (a₀ : ℝ)
    (D : Set Site) (ω : ArrayEnv) : Prop :=
  ∀ P Q : ℤ → ℝ, r.Bounded P Q →
    ∀ I : Set ℝ, MeasurableSet I → I ⊆ Icc (-4*r.B) (4*r.B) →
      a₀*volume.real I ≤ (iid μ).real (test D ω (r.S ∩ r.difference P Q ⁻¹' I))

def freshQ (p : CommonPrefix.Plan) (r : Targets.Frame) (z : Data) (k : ℕ)
    (z₀ : ℝ) (L : Bool → ℤ → ℝ) (D : Set Site) (ω η : ArrayEnv) :=
  q p r z k z₀ L (splice D (ω,η))

@[fun_prop] theorem measurable_q (p : CommonPrefix.Plan) (r : Targets.Frame)
    (z : Data) (k : ℕ) (z₀ : ℝ) (L : Bool → ℤ → ℝ) :
    Measurable (q p r z k z₀ L) :=
  measurable_const.sub (r.measurable_difference _ _)

@[fun_prop] theorem measurable_freshQ (p : CommonPrefix.Plan) (r : Targets.Frame)
    (z : Data) (k : ℕ) (z₀ : ℝ) (L : Bool → ℤ → ℝ) (D : Set Site) (ω : ArrayEnv) :
    Measurable (freshQ p r z k z₀ L D ω) :=
  (measurable_q ..).comp (measurable_fresh D ω)

theorem measurable_test (r : Targets.Frame) (D : Set Site) (ω : ArrayEnv) :
    MeasurableSet (test D ω r.S) :=
  r.measurable_S.preimage (measurable_fresh D ω)

theorem Old.law [IsProbabilityMeasure μ] (h : Old p r μ sel z t₀ P₀ k z₀ ℓ)
    (hb : response μ sel z t₀ k ∈ Ico z₀ (z₀+ℓ)) (hℓ : ℓ ≤ p.f.A)
    (hl : ∀ e i, p.cut p.s₁ (p.side e) i → |L e i| ≤ 2*p.B)
    (ha : 0 < a₀) (ht : Tested μ r a₀ D ω) :
    ENNReal.ofReal a₀ • volume.restrict (Icc (-2*p.B-2) (2*p.B+2)) ≤
      ((iid μ).restrict (test D ω r.S)).map (freshQ p r z k z₀ L D ω) := by
  refine (threshold_law ha (h.bin_size hb hℓ) (ht _ _ (h.bounded hl))).trans_eq
    (Measure.map_congr ?_)
  filter_upwards [ae_restrict_mem (measurable_test r D ω)] with η hη
  exact (h.size.q_eq (ω := splice D (ω,η)) hη z k z₀ P₀
    (refHeight p μ sel z t₀ 0) (refHeight p μ sel z t₀ k) L).symm

end LPP.TerminalRoute
