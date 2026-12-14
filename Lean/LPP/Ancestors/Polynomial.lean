module

public import LPP.Ancestors.Time
public import LPP.Ancestors.Record
public import LPP.Directional.Scale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Polynomial time to coalescence, (7.11) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail Slab

private theorem polynomial_bound {c C D : ℝ} (hc : 0 < c) (hC : 0 < C)
    {n k T W : ℕ} (hn : 1 ≤ n) (hk : k ≤ n^2) (hT : (n^(⌈D⌉₊+2))^2 ≤ T)
    (hw : c * Real.sqrt (T:ℝ) ≤ W) :
    C*k/(W:ℝ) ≤ (C/c)*(n:ℝ)^(-D) := by
  have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  have hn₀ := zero_lt_one.trans_le hn'
  have h : (n:ℝ)^(⌈D⌉₊+2) ≤ Real.sqrt T :=
    (Real.le_sqrt (by positivity) (by positivity)).mpr (by exact_mod_cast hT)
  have h₁ : (n:ℝ)^D*n^2 ≤ Real.sqrt T := by
    refine le_trans ?_ h
    rw [pow_add]
    exact mul_le_mul_of_nonneg_right
      ((Real.rpow_le_rpow_of_exponent_le hn' (Nat.le_ceil D)).trans_eq
        (Real.rpow_natCast ..)) (by positivity)
  have h₂ := (mul_le_mul_of_nonneg_left h₁ hc.le).trans hw
  have hW : 0 < (W:ℝ) := lt_of_lt_of_le (by positivity) h₂
  have h₃ : c*((n:ℝ)^D*k) ≤ W :=
    (mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left (by exact_mod_cast hk : (k:ℝ) ≤ (n:ℝ)^2) (by positivity))
      hc.le).trans h₂
  rw [Real.rpow_neg hn₀.le]
  have hd : 0 < (n:ℝ)^D := by positivity
  field_simp
  linarith only [h₃,mul_le_mul_of_nonneg_left h₃ hC.le]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}

/-- Uniformly in all starting positions and all spacings k ≤ n².
A natural power is used for the integer time threshold. -/
theorem polynomial_time (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) {D : ℝ} (hD : 0 < D) :
    ∃ (K : ℕ) (L : ℝ), 0 < K ∧ 0 < L ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ (t i : ℤ) (n k : ℕ), 1 ≤ n → k ≤ n^2 →
        (ν : Measure State).real {s | (↑(n^K):ℕ∞) < τ t i k s} ≤ L*(n:ℝ)^(-D) := by
  let m := ⌈D⌉₊ + 2
  obtain ⟨B,N,hB,hN,hr⟩ := polynomial_record hμ hp₀ hI m (by unfold m; omega)
  obtain ⟨H,_,_,hH,_,_,ht⟩ := time_tail hμ hp₀ hI hC
    (by norm_num : (1/6:ℝ) ∈ Ioo (0:ℝ) 1) hB
  obtain ⟨a,_,ha,_,hw⟩ := scale_estimates hμ hp₀ hI
  let L := max (H/a) ((N:ℝ)^D)
  refine ⟨4*m+1,L,by omega,(div_pos hH ha).trans_le (le_max_left ..),?_⟩
  intro p hp ν hν hd hm t i n k hn hk
  have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr hn
  rcases le_total N n with h|h
  · obtain ⟨T,hT,hrec,hl,hu⟩ := hr n h p hp
    have ht' := (ht p hp hν hd hm hT hrec t i k).1
    rw [Int.toNat_natCast] at ht'
    have hw' := (hw p hp hT).2
    simp only [Int.cast_natCast] at hw'
    refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
      (ht'.trans ((polynomial_bound ha hH hn hk hl hw').trans
        (mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity))))
    exact fun _ h' => lt_of_le_of_lt (ENat.natCast_le_natCast.mpr hu) h'
  refine measureReal_le_one.trans ?_
  rw [Real.rpow_neg hn'.le,← div_eq_mul_inv,one_le_div (by positivity)]
  exact (Real.rpow_le_rpow hn'.le (Nat.cast_le.mpr h) hD.le).trans (le_max_right ..)

end LPP.Ancestors
