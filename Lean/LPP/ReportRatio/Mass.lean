module

public import LPP.ReportRatio.Basic
public import LPP.Profile.LinearLimit
import Mathlib.Tactic.Linarith

/-! # The mass sequence and the common constant at a given slope -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

open Profile Shape Landscape ProbabilityTheory
open scoped Topology
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v w d C ρ : ℝ}

def q (r : Realization μ v) (k : ℕ) : ℝ :=
  (Dij μ r.ν 0 k (fun _ => 1)).toReal

theorem q_nonneg (r : Realization μ v) (k : ℕ) : 0 ≤ q r k := ENNReal.toReal_nonneg

theorem q_recurrence (hμ : ConditionB μ) (r : Realization μ v) {k : ℕ} (hk : 1 ≤ k) :
    horizontalVariance μ r.B k - horizontalVariance μ r.B (k-1) =
      deriv (simplex μ) v ^ 2 + 2 * q r k := by
  rw [r.variance_eq,r.variance_eq,Nat.cast_sub hk,Nat.cast_one]
  simpa only [sub_zero,q] using
    r.variance_recurrence hμ (i:=0) (j:=k) (by omega)

theorem q_linear (hμ : ConditionB μ) (r : Realization μ v) {k : ℕ} (hk : 1 ≤ k) :
    q r k ≤ 2 * r.C^2 * k := by
  have hn : 0 ≤ horizontalVariance μ r.B (k-1) := variance_nonneg _ _
  linarith only [q_recurrence hμ r hk,r.variance_le k,hn,sq_nonneg (deriv (simplex μ) v)]

theorem q_eq (hμ : ConditionB μ) (r : Realization μ v) (s : Realization μ w)
    (he : deriv (simplex μ) v = deriv (simplex μ) w) {k : ℕ} (hk : 1 ≤ k) :
    q r k = q s k := by
  have hc : v ∈ simplexContacts μ (Shape.slope μ s.p) := by
    rw [s.slope_eq,← he]
    exact deriv_contact hμ r.interior ((Directional.simplex_regular hμ).1 v r.interior)
  have hh := r.busemann.unique (s.represents.limit hc) r.interior
  have hv (n : ℕ) : horizontalVariance μ r.B n = horizontalVariance μ s.B n :=
    variance_congr (hh.mono fun _ h => congrFun (congrFun h 0) (n,-(n:ℤ)))
  have h := q_recurrence hμ r hk
  rw [hv,hv,he] at h
  linarith only [h,q_recurrence hμ s hk]

def massAt (μ : Measure ℝ) [IsProbabilityMeasure μ] (d : ℝ) (k : ℕ) : ℝ :=
  sSup {z : ℝ | ∃ (v : ℝ) (r : Realization μ v), deriv (simplex μ) v = d ∧ q r k = z}

def δ (μ : Measure ℝ) [IsProbabilityMeasure μ] (d : ℝ) : ℝ :=
  max (limUnder atTop (massAt μ d)) 0

theorem δ_nonneg (μ : Measure ℝ) [IsProbabilityMeasure μ] (d : ℝ) : 0 ≤ δ μ d :=
  le_max_right ..

theorem massAt_eq (hμ : ConditionB μ) (r : Realization μ v) {k : ℕ} (hk : 1 ≤ k) :
    massAt μ (deriv (simplex μ) v) k = q r k := by
  unfold massAt
  refine (congrArg sSup ?_).trans (csSup_singleton (q r k))
  ext z
  constructor
  · rintro ⟨w,s,he,rfl⟩
    exact q_eq hμ s r he hk
  rintro rfl
  exact ⟨v,r,rfl,rfl⟩

theorem δ_eq (hμ : ConditionB μ) (r : Realization μ v) {a : ℝ}
    (ht : Tendsto (q r) atTop (𝓝 a)) :
    δ μ (deriv (simplex μ) v) = a := by
  have hh : Tendsto (massAt μ (deriv (simplex μ) v)) atTop (𝓝 a) :=
    ht.congr' ((eventually_ge_atTop 1).mono fun _ hk => (massAt_eq hμ r hk).symm)
  have ha := ge_of_tendsto ht (Eventually.of_forall (q_nonneg r))
  rw [δ,hh.limUnder_eq,max_eq_left ha]

end LPP.ReportRatio
