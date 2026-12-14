module

public import LPP.Deficit.Mean
public import LPP.Deficit.Parabola
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Scores on successively translated pairs, p. 97 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deficit
open Layer Priced Shape LowerTail Directional Contact Slab
open scoped Classical


open ProbabilityTheory

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b z : Site}

def point (a b z : Site) (n : ℕ) := (a+z) + n • (b-a)

@[simp] theorem point_zero (a b z : Site) : point a b z 0 = a+z := by simp [point]

theorem point_succ (a b z : Site) (n : ℕ) : point a b z (n+1) = (b+z) + n • (b-a) := by
  rw [point,add_smul,one_smul]
  abel

theorem point_translate (a b z : Site) (n : ℕ) :
    point a b z n = point a b 0 n + z := by simp [point,add_right_comm]

theorem step_le (h : a ≤ b) (z : Site) (n : ℕ) :
    point a b z n ≤ point a b z (n+1) := by
  rw [point_succ]
  exact add_le_add (add_le_add h le_rfl) le_rfl

theorem start_le (h : a ≤ b) (z : Site) (n : ℕ) : a+z ≤ point a b z n := by
  induction n with
  | zero => simp
  | succ n ih => exact ih.trans (step_le h z n)

variable (d q A : ℝ) (h : a ≤ b) (z : Site)

def oneScore (n : ℕ) : (Site → ℝ) → ℝ := score d q A (step_le h z n)

def total (n : ℕ) (ω : Site → ℝ) : ℝ :=
  ∑ i ∈ Finset.range n, oneScore d q A h z i ω

theorem total_succ (n : ℕ) (ω : Site → ℝ) :
    total d q A h z (n+1) ω = total d q A h z n ω + oneScore d q A h z n ω := by
  rw [total,total,Finset.sum_range_succ]

theorem total_le (hA : 0 < A) (n : ℕ) (ω : Site → ℝ) :
    total d q A h z n ω ≤ score d q A (start_le h z n) ω := by
  induction n with
  | zero => simp [total,score]
  | succ n ih =>
    rw [total_succ]
    exact (add_le_add ih le_rfl).trans (score_super d q A (start_le h z n) (step_le h z n) hA ω)

theorem measurable_total (n : ℕ) : Measurable (total d q A h z n) :=
  Finset.measurable_fun_sum _ fun _ _ => measurable_score ..

theorem integrable_total (hμ : ConditionB μ) (n : ℕ) :
    Integrable (total d q A h z n) (iid μ) :=
  integrable_finsetSum _ fun _ _ => integrable_score d q A hμ _

theorem score_congr {a' b' : Site} (k : a' ≤ b') (ha : a = a') (hb : b = b') :
    score d q A h = score d q A k := by subst a' b'; rfl

theorem oneScore_as (n : ℕ) :
    oneScore d q A h z n = score d q A
      (add_le_add (add_le_add h (le_refl z)) (le_refl (n • (b-a)))) :=
  score_congr d q A _ _ rfl (point_succ ..)

theorem mean_one (μ : Measure ℝ) [IsProbabilityMeasure μ] (n : ℕ) :
    (∫ ω, oneScore d q A h z n ω ∂iid μ) = ∫ ω, score d q A h ω ∂iid μ := by
  rw [oneScore_as,mean_translate d q A (add_le_add h (le_refl z)),mean_translate d q A h]

theorem mean_total (hμ : ConditionB μ) (n : ℕ) :
    (∫ ω, total d q A h z n ω ∂iid μ) = n * ∫ ω, score d q A h ω ∂iid μ := by
  unfold total
  rw [integral_finsetSum _ (f:=oneScore d q A h z) (fun i _ => integrable_score d q A hμ (step_le h z i))]
  simp only [mean_one,Finset.sum_const,Finset.card_range,nsmul_eq_mul]

end LPP.Deficit
