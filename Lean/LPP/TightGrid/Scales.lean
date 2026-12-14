module

public import LPP.TightGrid.Basic
public import LPP.Curvature.Scales
public import LPP.Layer.Window
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # A deterministic layer interval for all the cuts in a compact window -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set

namespace LPP.TightGrid
open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b c v R θ ψ B U X : ℝ}
  {ω : Site → ℝ} {s T : ℤ} {N : ℕ} {a z : Site}

variable {S l u : ℝ} {hT : 0 < T}

/-- The two ratios have uniform positive lower and upper bounds. The first
ratio converts space from the landscape units to the width at height T.
The second converts scores in the opposite direction. -/
structure Fits (μ : Measure ℝ) [IsProbabilityMeasure μ] (d : ℝ) {T : ℤ}
    (hT : 0 < T) (s : ℤ) (N : ℕ) (α β R S l u : ℝ) : Prop where
  time : ∀ a : Site, |(layer a:ℝ)| ≤ R*N → s ≤ layer a ∧ layer a ≤ s+T
  length : (N:ℝ) ≤ T
  gap : (T:ℝ)/S ≤ N/R
  enlarged : u*R ≤ S
  horiz : space N β / W μ d hT ∈ Icc l u
  vert : A μ d hT / scale N α ∈ Icc l u

theorem fits (hμ : ConditionB μ) (hr : Curvature.LocalRatio (intercept (simplex μ)))
    (hα : 0 < α) (hβ : 0 < β) (d : ℝ) (hR : 2 ≤ R) :
    ∃ S l u : ℝ, 2 ≤ S ∧ 0 < l ∧ 0 < u ∧ ∀ N : ℕ, 0 < N →
      ∃ s T : ℤ, ∃ hT : 0 < T, Fits μ d hT s N α β R S l u := by
  obtain ⟨a₀,b₀,ha,hb,h⟩ := Curvature.scales hμ hr (abs_nonneg d)
  let L := 2*R+2
  have hr' : 0 < R := by linarith
  have hL : 0 < L := by unfold L; positivity
  let l := min (β/(b₀*L^(2/3:ℝ))) (a₀/α)
  let u := max (β/a₀) (b₀*L^(1/3:ℝ)/α)
  have hl : 0 < l := by unfold l; positivity
  have hu : 0 < u := by unfold u; positivity
  let S := max 2 (max (u*R) (L*R))
  have hS : 2 ≤ S := le_max_left ..
  have hS' : 0 < S := by linarith
  refine ⟨S,l,u,hS,hl,hu,?_⟩
  intro N hN
  have hn : 1 ≤ (N:ℝ) := by exact_mod_cast hN
  have hn' := zero_lt_one.trans_le hn
  let m := ⌈R*N⌉
  let T := 2*m
  have hm : R*N ≤ (m:ℝ) := Int.le_ceil _
  have hmn : (N:ℝ) ≤ m := (le_mul_of_one_le_left hn'.le (one_le_two.trans hR)).trans hm
  have ht : (N:ℝ) ≤ T := by unfold T; push_cast; linarith
  have ht' : (T:ℝ) ≤ L*N := by
    have hm' : (m:ℝ) < R*N+1 := Int.ceil_lt_add_one _
    unfold T L
    push_cast
    linarith
  have hT := Int.cast_pos.mp (hn'.trans_le ht)
  have hp (e : ℝ) (he : 0 ≤ e) :
      (N:ℝ)^e ≤ (T:ℝ)^e ∧ (T:ℝ)^e ≤ L^e*(N:ℝ)^e := by
    rw [← Real.mul_rpow hL.le hn'.le]
    exact ⟨Real.rpow_le_rpow hn'.le ht he,Real.rpow_le_rpow (hn'.le.trans ht) ht' he⟩
  obtain ⟨h₁,h₂,h₃,h₄⟩ := h d le_rfl hT
  have hw := W_pos hμ d hT
  have hs := scale_pos hN hα
  refine ⟨-m,T,hT,⟨?_,ht,?_,(le_max_left ..).trans (le_max_right ..),?_,?_⟩⟩
  · intro z hz
    have hz' : |layer z| ≤ m := by exact_mod_cast hz.trans hm
    rw [abs_le] at hz'
    unfold T
    omega
  · rw [div_le_div_iff₀ hS' hr']
    refine (mul_le_mul_of_nonneg_right ht' hr'.le).trans ?_
    rw [mul_right_comm,mul_comm _ (N:ℝ)]
    exact mul_le_mul_of_nonneg_left ((le_max_right ..).trans (le_max_right ..)) hn'.le
  · obtain ⟨hl',hu'⟩ := hp (2/3) (by norm_num)
    constructor
    · refine (min_le_left ..).trans ?_
      rw [div_le_div_iff₀ (by positivity) hw]
      refine (mul_le_mul_of_nonneg_left (h₂.trans
        (mul_le_mul_of_nonneg_left hu' hb.le)) hβ.le).trans_eq ?_
      unfold space
      ring
    · refine le_trans ?_ (le_max_left ..)
      rw [div_le_div_iff₀ hw ha]
      refine le_trans ?_ (mul_le_mul_of_nonneg_left
        ((mul_le_mul_of_nonneg_left hl' ha.le).trans h₁) hβ.le)
      unfold space
      exact le_of_eq (by ring)
  obtain ⟨hl',hu'⟩ := hp (1/3) (by norm_num)
  constructor
  · refine (min_le_right ..).trans ?_
    rw [div_le_div_iff₀ hα hs]
    refine le_trans ?_ (mul_le_mul_of_nonneg_right
      ((mul_le_mul_of_nonneg_left hl' ha.le).trans h₃) hα.le)
    unfold scale
    exact le_of_eq (by ring)
  · refine le_trans ?_ (le_max_right ..)
    rw [div_le_div_iff₀ hs hα]
    refine (mul_le_mul_of_nonneg_right (h₄.trans
      (mul_le_mul_of_nonneg_left hu' hb.le)) hα.le).trans_eq ?_
    unfold scale
    ring

theorem Fits.inside (h : Fits μ d hT s N α β R S l u) (hw : 0 < space N β)
    (hl : 0 < l) (ha : Inside N (velocity μ d) β R a) :
    inWindow (velocity μ d) 0 (W μ d hT) S s T a := by
  obtain ⟨hs,he⟩ := h.time a ha.1
  refine ⟨hs,he,?_⟩
  have hp := hl.trans_le h.horiz.1
  rw [show x (velocity μ d) 0 (W μ d hT) a =
      space N β / W μ d hT * pos N (velocity μ d) β a by
    unfold pos x
    rw [div_mul_div_comm,mul_comm (space N β)]
    exact (mul_div_mul_right _ _ hw.ne').symm,abs_mul,abs_of_pos hp]
  exact (mul_le_mul h.horiz.2 ha.2 (abs_nonneg _) (hp.le.trans h.horiz.2)).trans h.enlarged

end LPP.TightGrid
