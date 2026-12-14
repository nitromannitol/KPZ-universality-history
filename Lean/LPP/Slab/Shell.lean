module

public import LPP.Slab.ShellSum
public import LPP.Slab.Signed
import Mathlib.Tactic.Linarith

/-! # The one-sided penalty on the upper row, Lemma 6.3, pp. 73–74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Slab
open Stationary Directional Shape LowerTail

private theorem centered_signed (p q : ℝ) (m j y : ℤ) (s : State) :
    ∃ k : ℕ, |(y:ℝ)-j| = k ∧
      (centered p q (y,m) (j,m) s = signedS p 1 (j,m) k s ∨
       centered p q (y,m) (j,m) s = signedS p (-1) (j,m) k s) := by
  rcases le_total y j with h | h
  · refine ⟨(j-y).toNat,?_,Or.inl ?_⟩
    · rw [abs_of_nonpos (sub_nonpos.mpr (by exact_mod_cast h)), neg_sub]
      exact_mod_cast (Int.toNat_of_nonneg (sub_nonneg.mpr h)).symm
    · rw [signedS_eq p 1 q,show movingEnd 1 (j,m) (j-y).toNat = (y,m) by
        simp [movingEnd, Int.toNat_of_nonneg (sub_nonneg.mpr h)]]
  · refine ⟨(y-j).toNat,?_,Or.inr ?_⟩
    · rw [abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast h))]
      exact_mod_cast (Int.toNat_of_nonneg (sub_nonneg.mpr h)).symm
    · rw [signedS_eq p (-1) q,show movingEnd (-1) (j,m) (y-j).toNat = (y,m) by
        norm_num [movingEnd, Int.toNat_of_nonneg (sub_nonneg.mpr h)]]

private theorem both_signs {ν : ProbabilityMeasure State} {p D c χ L : ℝ} {n : ℕ}
    (hc : 0 < c) (hχ : 0 < χ) (x : Site)
    (h : ∀ σ : ℝ, |σ| = 1 → ∀ x : Site, ∀ u : ℝ, 1 ≤ u →
      (ν:Measure State).real {s | ∃ k : ℕ, k ≤ n ∧ u*L < signedS p σ x k s} ≤
        D * Real.exp (-c * u^χ)) {u : ℝ} (hu : 0 < u) :
    (ν:Measure State).real ({s | ∃ k : ℕ, k ≤ n ∧ u*L < signedS p 1 x k s} ∪
      {s | ∃ k : ℕ, k ≤ n ∧ u*L < signedS p (-1) x k s}) ≤
      max (2*D) (Real.exp c) * Real.exp (-c * u^χ) := by
  rcases le_total 1 u with ht | ht
  · refine (measureReal_union_le _ _).trans ?_
    refine (add_le_add (h 1 (by norm_num) x u ht) (h (-1) (by norm_num) x u ht)).trans ?_
    rw [← two_mul,← mul_assoc]
    exact mul_le_mul_of_nonneg_right (le_max_left ..) (Real.exp_pos _).le
  · refine measureReal_le_one.trans (le_trans ?_
      (mul_le_mul_of_nonneg_right (le_max_right ..) (Real.exp_pos _).le))
    rw [← Real.exp_add,Real.one_le_exp_iff]
    have hpow := Real.rpow_le_rpow hu.le ht hχ.le
    rw [Real.one_rpow] at hpow
    linarith only [mul_le_mul_of_nonneg_left hpow hc.le]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C ε : ℝ}

/-- First estimate of Lemma 6.3. Every possible initial column on the
upper row is tested at once, with the same deterministic terminal column. -/
theorem shell_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hε : 0 < ε) :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {m : ℤ} (hm : 0 < m) (j : ℤ) (z : ℝ), 1 ≤ z →
        (ν:Measure State).real {s | ∃ y : ℤ,
          z < centered p (price μ p) (y,m) (j,m) s / costScale μ p hm -
            ε * |(y:ℝ)-j| / width μ p hm} ≤ D * Real.exp (-c * z^χ) := by
  obtain ⟨d,γ,hd,hγ,hscale⟩ := shell_scale hμ hp₀ hI hε
  obtain ⟨D,c,χ,hD,hc,hχ,h⟩ := signed_tail hμ hp₀ hI hC
  have hD' : 0 < max (2*D) (Real.exp c) := by positivity
  obtain ⟨B,b,ξ,hB,hb,hξ,hunion⟩ := shell_union (Ω := State) hD' hc hχ hd hγ
  refine ⟨B,b,ξ,hB,hb,hξ,?_⟩
  intro p hp ν hν hs hmax m hm j z hz
  let w := width μ p hm
  let n (i : ℕ) := 2^(i+1)*w
  let u (i : ℕ) := d * z^γ * ((2:ℝ)^i)^γ
  let E (i : ℕ) (σ : ℝ) :=
    {s | ∃ k : ℕ, k ≤ n i ∧ u i * Λ μ p (n i) < signedS p σ (j,m) k s}
  have hp' := hp₀.trans_le hp.1
  have hw : 0 < w := widthAt_pos hμ hp' le_rfl
  have hA := costScale_pos hμ hp' hm
  have hz' := zero_lt_one.trans_le hz
  refine (measureReal_mono ?_).trans
    (hunion (P := (ν:Measure State)) z hz (fun i => E i 1 ∪ E i (-1)) ?_)
  · rintro s ⟨y,hy⟩
    obtain ⟨k,hk,he⟩ := centered_signed p (price μ p) m j y s
    obtain ⟨i,hi,ht⟩ := hscale p hp hm z hz k
    rw [hk,lt_sub_iff_add_lt,lt_div_iff₀ hA] at hy
    have hu : u i * Λ μ p (n i) < centered p (price μ p) (y,m) (j,m) s := by
      unfold n w u
      push_cast
      exact ht.trans_lt hy
    refine mem_iUnion.mpr ⟨i,?_⟩
    rcases he with he | he
    · exact Or.inl ⟨k,hi,hu.trans_eq he⟩
    · exact Or.inr ⟨k,hi,hu.trans_eq he⟩
  · intro i
    exact both_signs hc hχ (j,m) (h p hp hν hs hmax (n i) (by unfold n; positivity))
      (show 0 < u i by unfold u; positivity)

end LPP.Slab
