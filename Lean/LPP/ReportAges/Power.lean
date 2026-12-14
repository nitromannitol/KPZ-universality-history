module

public import LPP.ReportAges.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A polynomial truncation uniform in the terminal displacement -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace LPP.ReportAges
open Stationary Profile Directional SeparationLaw Ancestors Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C B p₀ p₁ : ℝ} {n k : ℕ}

theorem displaced_power (hμ : ConditionB μ) (r : Realization μ v) (hB : 0 < B)
    (h : ∀ {i j : ℤ} {m : ℕ}, i < j → 8*(j-i) ≤ (m:ℤ) →
        remoteMass μ r.ν i j m ≤ ENNReal.ofReal (B * (j-i : ℤ) * (m:ℝ)^(-remoteExponent)))
    (hn : 2 ≤ n) (hk : 0 < k) (hu : k ≤ n^2) :
    (displaced μ r.ν k).real {x | n^3456 ≤ x.1.1} ≤ B*(n:ℝ)^(-(10:ℝ)) := by
  have h₁ : 8*k ≤ n^3456 := by
    calc
      _ ≤ n^3 * n^2 := Nat.mul_le_mul (Nat.pow_le_pow_left hn 3) hu
      _ = n^5 := (pow_add ..).symm
      _ ≤ _ := Nat.pow_le_pow_right (by omega) (by decide)
  have ht : 8*((k:ℤ)-0) ≤ ((n^3456:ℕ):ℤ) := by rw [sub_zero]; exact_mod_cast h₁
  have hh := h (Int.natCast_pos.mpr hk) ht
  have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr (by omega)
  rw [Measure.real,displaced_age hμ]
  refine (ENNReal.toReal_mono ENNReal.ofReal_ne_top hh).trans ?_
  rw [sub_zero,Int.cast_natCast,Nat.cast_pow,ENNReal.toReal_ofReal (by positivity)]
  have hu' : (k:ℝ) ≤ (n:ℝ)^2 := by exact_mod_cast hu
  calc
    _ ≤ B*(n:ℝ)^2*((n:ℝ)^3456)^(-remoteExponent) := by gcongr
    _ = _ := by
      rw [mul_assoc,← Real.rpow_natCast,← Real.rpow_natCast,← Real.rpow_mul hn'.le,
        ← Real.rpow_add hn']
      congr 2
      unfold remoteExponent
      norm_num

theorem floor_power {K : ℝ} {m : ℕ} (hn : 1 ≤ n) (hm : (m:ℝ) ≤ K) :
    n^m ≤ ⌊(n:ℝ)^K⌋₊ := by
  apply Nat.le_floor
  rw [Nat.cast_pow,← Real.rpow_natCast]
  exact Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast hn) hm

theorem age_estimate (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hC : 0 < C) :
    ∃ K₀ B : ℝ, 4 < K₀ ∧ 0 < B ∧ ∀ K ≥ K₀, ∀ {v : ℝ} (r : Realization μ v),
    r.p ∈ Icc p₀ p₁ → r.C ≤ C → ∀ n k : ℕ, 2 ≤ n → n ≤ k → k ≤ n^2 →
    let H := ⌊(n:ℝ)^K⌋₊
    (r.ν : Measure State).real {s | (H:ℕ∞) < τ 0 0 k s} ≤ B*(n:ℝ)^(-(10:ℝ)) ∧
    (displaced μ r.ν k).real {x | H < x.1.1} ≤ B*(n:ℝ)^(-(10:ℝ)) := by
  let D := max |Shape.slope μ p₀| |Shape.slope μ p₁|
  have hD : 0 ≤ D := (abs_nonneg _).trans (le_max_left ..)
  obtain ⟨B,hB,h⟩ := Realization.tail_and_lift hμ hC hD
  obtain ⟨m,L,_,hL,ht⟩ := polynomial_time hμ hp₀ hI hC (by norm_num : (0:ℝ)<10)
  refine ⟨max 3456 m,max L B,lt_of_lt_of_le (by norm_num) (le_max_left ..),
    hL.trans_le (le_max_left ..),?_⟩
  intro K hK v r hp hr n k hn hl hu H
  have hn' : 1 ≤ n := by omega
  have hm : n^m ≤ H := floor_power hn' ((le_max_right ..).trans hK)
  have h₁ : n^3456 ≤ H :=
    floor_power hn' (by push_cast; exact (le_max_left ..).trans hK)
  constructor
  · have ho := ht r.p hp r.law (directed hμ r) (r.maximal.mono hr) 0 0 n k hn' hu
    refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (ho.trans
      (mul_le_mul_of_nonneg_right (le_max_left ..) (by positivity)))
    exact fun _ hs => lt_of_le_of_lt (ENat.natCast_le_natCast.mpr hm) hs
  · have hs : Shape.slope μ r.p ∈ Icc (Shape.slope μ p₀) (Shape.slope μ p₁) := by
      rw [← slope_image_Icc hμ hp₀ (hp₀.trans_le hI)]
      exact mem_image_of_mem _ hp
    have hd : |deriv (simplex μ) v| ≤ D := by
      rw [← r.slope_eq]
      exact abs_le.mpr ⟨(neg_le.mpr ((neg_le_abs _).trans (le_max_left ..))).trans hs.1,
        hs.2.trans ((le_abs_self _).trans (le_max_right ..))⟩
    have hi := displaced_power hμ r hB (h r hr hd).1 hn (by omega : 0 < k) hu
    let := displaced_finite hμ r k
    refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
      (hi.trans (mul_le_mul_of_nonneg_right (le_max_right ..) (by positivity)))
    exact fun _ hs => h₁.trans (le_of_lt hs)

end LPP.ReportAges
