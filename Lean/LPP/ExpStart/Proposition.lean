module

public import LPP.ExpStart.Drift
public import LPP.ExpTight.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Both tails of the maximizing start, p. 157 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ExpStart
open Landscape Layer TightGrid Burke ExpTight
open Evolution (Curve)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h x y a b ε : ℝ} {n : ℕ} {i j : ℤ} {k : ℕ → ℕ}


theorem side (hi : DV.Input ν) (hh : 0 < h) (y : ℝ) {m : ℝ} (hs : m = 1 ∨ m = -1)
    (hε : 0 < ε) : ∃ R : ℝ, ∀ᶠ n in atTop, (sample : Measure Space).real
      {z | R < m*loc n h z (station n h y)} ≤ ε := by
  have hp : 0 < ε/3 := by positivity
  obtain ⟨C,_,hC⟩ := V_tight hi hh m (station_limit h y) hp
  obtain ⟨D,_,hD⟩ := V_tight hi hh 0 (station_limit h y) hp
  simp only [pn_zero] at hD
  let R := C + D + 2
  let x := m*R
  have he : m*x = R := by unfold x; rcases hs with rfl|rfl <;> ring
  refine ⟨R,?_⟩
  filter_upwards [hC,hD,drift_bound m x hp,eventually_gt_atTop 0,level_pos hh]
    with n hC hD hb hn hm
  let j := station n h y
  let E := {z : Space | C < |response n h (pn n m) z j|}
  let F := {z : Space | D < |response n h (1/2) z j|}
  let G := {z : Space | 1 ≤ |diff n m z x - m*x|}
  have hsub : ∀ᵐ z ∂(sample:Measure Space), z ∈ {w | R < m*loc n h w j} → z ∈ E ∪ F ∪ G := by
    filter_upwards [drift_mono hn hs] with z hz
    intro hw
    change R < m*loc n h z j at hw
    by_contra ht
    have ha : |response n h (pn n m) z j| ≤ C :=
      le_of_not_gt fun h => ht (Or.inl (Or.inl h))
    have ha' : |response n h (1/2) z j| ≤ D :=
      le_of_not_gt fun h => ht (Or.inl (Or.inr h))
    have hc : |diff n m z x - m*x| < 1 :=
      lt_of_not_ge fun h => ht (Or.inr h)
    have hu := (hz x _ (he.trans_le hw.le)).trans (compare hn hm (pn n m) z j)
    rw [he] at hc
    unfold R at hc
    linarith only [hu,(abs_lt.mp hc).1,(abs_le.mp ha).2,(abs_le.mp ha').1]
  refine le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae hsub))
    ((measureReal_union_le _ _).trans ((add_le_add ((measureReal_union_le _ _).trans
      (add_le_add hC hD)) hb).trans ?_))
  linarith

theorem tight (hi : DV.Input ν) (hh : 0 < h) : Tight h := by
  intro y ε hε
  obtain ⟨a,ha⟩ := side hi hh y (m:=1) (Or.inl rfl) (half_pos hε)
  obtain ⟨b,hb⟩ := side hi hh y (m:=-1) (Or.inr rfl) (half_pos hε)
  refine ⟨max a b,?_⟩
  filter_upwards [ha,hb] with n ha hb
  refine le_trans (measureReal_mono ?_) ((measureReal_union_le _ _).trans
    ((add_le_add ha hb).trans_eq (add_halves ε)))
  intro z hz
  change max a b < |loc n h z (station n h y)| at hz
  rcases lt_abs.mp hz with h|h
  · exact Or.inl (by simpa using (le_max_left a b).trans_lt h)
  exact Or.inr (by simpa using (le_max_right a b).trans_lt h)

end LPP.ExpStart
