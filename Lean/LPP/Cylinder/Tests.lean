module

public import LPP.Cylinder.Admissible
public import LPP.Cylinder.Joint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Measurable barrier tests and strict finite constraints, pp. 164–170 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Classical

namespace LPP.Cylinder
open Landscape Evolution ProfileMeasure
open scoped ENNReal

variable {ν reference : ProbabilityMeasure Landscape.Field} {h : ℝ} {W : ProbabilityMeasure Curve}


open BrownianSupport

def test (P : ProbabilityMeasure Curve) (f : Curve) : ℝ≥0∞ :=
  (P : Measure Curve) {l | l ≤ f}

theorem measurable_test (P : ProbabilityMeasure Curve) : Measurable (test P) := by
  have hm : MeasurableSet {z : Pair | z.2 ≤ z.1} := by
    have he : {z : Pair | z.2 ≤ z.1} = ⋂ x, {z : Pair | z.2 x ≤ z.1 x} := by
      ext z
      rw [mem_iInter]
      rfl
    rw [he]
    exact (isClosed_iInter fun x => isClosed_le
      ((continuous_eval_const x).comp continuous_snd)
      ((continuous_eval_const x).comp continuous_fst)).measurableSet
  exact measurable_measure_prodMk_left hm

theorem test_le_one (P : ProbabilityMeasure Curve) (f : Curve) : test P f ≤ 1 :=
  prob_le_one

theorem test_upper (P : ProbabilityMeasure Curve) (f : Curve) :
    R (test P) f = (P : Measure Curve) {l | f ≤ -l} := by
  change (P : Measure Curve) {l | l ≤ -f} = _
  congr 1
  ext l
  change l ≤ -f ↔ f ≤ -l
  constructor <;> intro he <;> simpa using neg_le_neg he

variable {P Q : ProbabilityMeasure Curve} {A B : Data} {f : Curve} {n : ℕ}

def At (A : Data) (n : ℕ) (P : ProbabilityMeasure Curve) :=
  ∀ᵐ l ∂(P : Measure Curve), l ∈ ball (barrier A n) (rad n)

theorem At.zero (hp : At A n P) (hf : ¬passes A f) : test P f = 0 := by
  change (P : Measure Curve) {l | l ≤ f} = 0
  refine measure_eq_zero_iff_ae_notMem.mpr ?_
  filter_upwards [hp] with l hl
  exact fun h => hf (passes_of_ball hl h)

theorem test_eventually {P : ℕ → ProbabilityMeasure Curve} (hp : ∀ n, At A n (P n))
    (hf : Sublinear f) (ha : passes A f) :
    ∀ᶠ n in atTop, test (P n) f = 1 := by
  filter_upwards [accepts hf ha] with n hn
  refine Eq.trans (measure_congr ?_) (measure_univ (μ := (P n : Measure Curve)))
  filter_upwards [hp n] with l hl
  exact iff_of_true (hn l hl) (mem_univ l)

end LPP.Cylinder
