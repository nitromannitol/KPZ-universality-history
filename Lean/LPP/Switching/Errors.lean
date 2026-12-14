module

public import LPP.Switching.Basic
public import LPP.EdgeTests.Exact
public import LPP.EdgeTests.Low
public import LPP.BrownianMax.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Exceptions to the finite switching comparison, p. 163 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family)
open LocalChange (joint truncated)

variable {h r ε a b Δ C c : ℝ} {hh : 0 < h} {S O : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

def largeChange (hh : 0 < h) (r : ℝ) (S : Finset ℝ) : Set (Sample S) :=
  ⋃ i : S, {w | r/5 < |d hh r i w|}

def largeIncrement (r : ℝ) (S : Finset ℝ) : Set (Sample S) :=
  ⋃ i : S, {w | ∃ j : S, |(i:ℝ)-j| ≤ 8*r ∧ r/5 < |B w i - B w j|}

def failure (hh : 0 < h) (r : ℝ) (S : Finset ℝ) :=
  bad hh r (Finset.univ : Finset ↥S) ∪ largeChange hh r S ∪ largeIncrement r S

theorem change_bound (ht : LocalChange.Tails W ν 0 C c) (hr : 1 ≤ r)
    (hq : StripLaw.Coupled ν hh r ε Q) :
    (joint W Q).real (largeChange hh r S) ≤ S.card * (C * Real.exp (-(c/5)*r)) := by
  have hr' := zero_le_one.trans hr
  have h0 : HeightChange.Lipschitz 0 0 := by intro i j; simp
  refine (measureReal_iUnion_fintype_le _).trans
    ((Finset.sum_le_sum (g:=fun _ => C*Real.exp (-(c/5)*r)) ?_).trans_eq (by simp))
  intro i _
  have he := ht.clip hh h0 i (r/5) (by positivity) hr'
  simp only [add_zero,show -c*(r/5) = -(c/5)*r by ring] at he
  exact (real_preimage_le (LocalChange.project W hq (some i))
    {p | r/5 < |truncated r (kh hh p.2) (input 0 p.1) i|}).trans he

theorem increment_bound (hW : IsBrownian W) (hr : 1 ≤ r) (Q : ProbabilityMeasure (Family S)) :
    (joint W Q).real (largeIncrement r S) ≤ S.card * (4 * Real.exp (-(1/6400)*r)) := by
  have hr' := zero_lt_one.trans_le hr
  refine (measureReal_iUnion_fintype_le _).trans
    ((Finset.sum_le_sum (g:=fun _ => 4 * Real.exp (-(1/6400)*r)) ?_).trans_eq (by simp))
  intro i _
  have he := BrownianMax.oscillation hW (show (i:ℝ)-8*r < i+8*r by linarith)
    (show 0 ≤ r/5 by positivity)
  rw [show -((r/5)^2)/(16*((i:ℝ)+8*r-(i-8*r))) = -(1/6400)*r by
    rw [show (i:ℝ)+8*r-(i-8*r) = 16*r by ring]
    field_simp
    ring] at he
  refine (measureReal_mono ?_).trans ((real_preimage_le measurePreserving_fst _).trans he)
  rintro w ⟨j,hj,hb⟩
  obtain ⟨hl,hu⟩ := abs_le.mp hj
  exact ⟨i,⟨by linarith,by linarith⟩,j,⟨by linarith,by linarith⟩,hb⟩

theorem failure_bound (hW : IsBrownian W) (hT : T2 ν) (hC : 0 < C) (hc : 0 < c) :
    ∃ K k : ℝ, 0 < K ∧ 0 < k ∧ ∀ {h r : ℝ} {hh : 0 < h}, 1 ≤ r →
      ∀ {S : Finset ℝ} {Q : ProbabilityMeasure (Family S)},
      LocalChange.Coupling W ν hh r 5 C c Q →
      (joint W Q).real (failure hh r S) ≤ S.card * (K * Real.exp (-k*r)) := by
  obtain ⟨D,e,ht⟩ := LocalChange.tails hW hT 0
  have hD := ht.pos
  have he := ht.rate
  let k := min c (min (e/5) (1/6400))
  refine ⟨C+D+4,k,by positivity,by unfold k; positivity,?_⟩
  intro h r hh hr S Q hq
  have h₁ := bad_bound hq Finset.univ
  simp only [Finset.card_univ,Fintype.card_coe] at h₁
  have hr' := zero_le_one.trans hr
  have h₂ : k ≤ e/5 := (min_le_right ..).trans (min_le_left ..)
  have h₃ : k ≤ 1/6400 := (min_le_right ..).trans (min_le_right ..)
  refine (measureReal_union_le ..).trans ((add_le_add
    ((measureReal_union_le ..).trans (add_le_add h₁ (change_bound ht hr hq.strip)))
    (increment_bound hW hr Q)).trans ?_)
  simp only [add_mul,mul_add]
  exact add_le_add (add_le_add
    (mul_le_mul_of_nonneg_left (relax hC.le (min_le_left ..) hr') (by positivity))
    (mul_le_mul_of_nonneg_left (relax hD.le h₂ hr') (by positivity)))
    (mul_le_mul_of_nonneg_left (relax (by norm_num) h₃ hr') (by positivity))

end LPP.Switching
