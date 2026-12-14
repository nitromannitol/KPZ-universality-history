module

public import LPP.ExpStart.Window
public import LPP.ExpTight.Proposition
public import LPP.Burke.Drift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Tightness of the maximizing starts for the unperturbed walk, p. 157 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ExpStart
open Landscape Layer TightGrid Burke ExpTight
open Evolution (Curve)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h x y a b ε : ℝ} {n : ℕ} {i j : ℤ} {k : ℕ → ℕ}


def diff (n : ℕ) (m : ℝ) (z : Space) (x : ℝ) :=
  H n (pn n m) z.1 x - H n (1/2) z.1 x

theorem first : MeasurePreserving Prod.fst (sample : Measure Space) (noise.prod noise) :=
  measurePreserving_fst (ν:=iid DV.weights)

theorem drift_bound (m x : ℝ) (hε : 0 < ε) :
    ∀ᶠ n in atTop, (sample : Measure Space).real {z |
      1 ≤ |diff n m z x - m*x|} ≤ ε := by
  have hd : TendstoInMeasure (sample : Measure Space) (fun n z => diff n m z x)
      atTop (fun _ => m*x) := by
    apply tendstoInMeasure_of_tendsto_ae
    · intro n
      unfold diff
      have h₁ (p : ℝ) : Measurable (fun z : Space => H n p z.1 x) :=
        (continuous_eval_const x).measurable.comp ((measurable_H n p).comp measurable_fst)
      exact ((h₁ _).sub (h₁ _)).aestronglyMeasurable
    exact first.quasiMeasurePreserving.ae (drift_ae m x)
  have he := tendstoInMeasure_iff_measureReal_norm.mp hd 1 zero_lt_one
  simpa only [Real.norm_eq_abs] using (he.eventually (gt_mem_nhds hε)).mono (fun _ h => h.le)

theorem drift_mono (hn : 0 < n) {m : ℝ} (hs : m = 1 ∨ m = -1) :
    ∀ᵐ z ∂(sample : Measure Space), ∀ x y, m*x ≤ m*y → diff n m z x ≤ diff n m z y := by
  rcases hs with rfl|rfl
  · filter_upwards [first.quasiMeasurePreserving.ae (drift_monotone hn zero_le_one)] with z hz
    intro x y h
    exact hz (by simpa using h)
  filter_upwards [first.quasiMeasurePreserving.ae
    (drift_antitone hn (by norm_num : (-1:ℝ) ≤ 0))] with z hz
  intro x y h
  exact hz (by simpa using h)

end LPP.ExpStart
