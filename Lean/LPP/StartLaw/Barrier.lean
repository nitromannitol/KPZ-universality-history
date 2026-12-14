module

public import LPP.StartLaw.Basic
public import LPP.Directional.BarrierTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The linear barrier on the initial layer, p. 140 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.StartLaw
open Layer hiding Z
open Stationary Directional Shape Landscape LowerTail Contact NeighborWidth
open Profile (Z H pinned Row Realization)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T i j k : ℤ} {s : State}
  {ω : Site → ℝ} {d q v R C c z : ℝ}

open Real

def barrier (d : ℝ) (j : ℤ) (w : ℕ) (ε z : ℝ) : Set State :=
  {s | ∃ i : ℤ, z < |Z d i s - Z d j s| / √(w:ℝ) - ε * |(i:ℝ)-j| / w}

theorem barrier_tail (hC : 0 < C) {ε : ℝ} (hε : 0 < ε) :
    ∃ B c : ℝ, 0 < B ∧ 0 < c ∧ ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ]
      {v : ℝ} (r : Realization μ v), r.C ≤ C → ∀ j : ℤ, ∀ {w : ℕ}, 0 < w →
      ∀ z : ℝ, 1 ≤ z → (r.ν : Measure State).real
        (barrier (deriv (simplex μ) v) j w ε z) ≤ B * exp (-c*√z) := by
  let c := exp (-1) * min 1 ε / (4*C)
  have hc : 0 < c := by unfold c; positivity
  have hs : 4*C*c ≤ exp (-1)*min 1 ε := (mul_div_cancel₀ _ (by positivity : 4*C ≠ 0)).le
  refine ⟨exp 1 / (1-exp (-c)),c,
    div_pos (exp_pos _) (sub_pos.mpr (exp_lt_one_iff.mpr (neg_neg_of_pos hc))),hc,?_⟩
  intro μ _ v r hrc j w hw z hz
  have hw' : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  have ha := sqrt_pos.mpr hw'
  have hz' := zero_lt_one.trans_le hz
  let f := centeredMax r.p (price μ r.p) (-(site j 0)) (1,-1)
  let E (n : ℕ) := {s | (z + ε*(n:ℝ)^2)*√(w:ℝ) < f ((n+1)^2*w) s}
  refine barrier_sum hc E ?_ (fun n => probability_le_of_eLpNorm (by positivity) ?_)
  · rintro s ⟨i,hi⟩
    obtain ⟨n,hn,hr⟩ := barrier_shell_index hw i j
    have h := Profile.pinned_sub_le_centeredMax r.p (price μ r.p) 0 j hr s
    have he : |Z (deriv (simplex μ) v) i s - Z (deriv (simplex μ) v) j s| ≤
        f ((n+1)^2*w) s := by
      rw [Z,Z,← r.slope_eq,Shape.slope]
      convert h using 2
      ring
    refine mem_iUnion.mpr ⟨n, lt_of_lt_of_le ?_ he⟩
    rw [← lt_div_iff₀ ha]
    rw [mul_div_assoc] at hi
    linarith only [hi,mul_le_mul_of_nonneg_left hn hε.le]
  intro hr
  refine (r.maximal _ _ (.inr (.inr rfl)) _ hr _).trans
    (ENNReal.ofReal_le_ofReal (le_trans ?_ (barrier_moment_order le_rfl hs hε hz n)))
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hrc (zero_le_one.trans hr))
    (sqrt_nonneg _)

end LPP.StartLaw
