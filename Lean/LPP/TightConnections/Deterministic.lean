module

public import LPP.TightConnections.Scales
public import LPP.TightConnections.Rounding
public import LPP.Layer.Fixed
public import LPP.NeighborWidth.Label
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Apply uniform pair estimates to all characteristic segments, p. 145 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal NNReal

namespace LPP.TightGrid

open Landscape Layer Shape NeighborWidth Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β d b v R Y : ℝ}
  {ω : Site → ℝ} {s t : ℤ} {N : ℕ} {a z : Site}

namespace Connection

variable {k : ℕ} {S θ C M Z : ℝ}

def Test (μ : Measure ℝ) [IsProbabilityMeasure μ] (N : ℕ) (β d R S θ M Z : ℝ)
    (k : ℕ) (i j : ℤ) (ω : Site → ℝ) : Prop :=
  UniformPairs μ (label μ d) (height_pos N R k) (i*chunk N R k)
    (j*spacing N R β k) S θ (M*level Z k) ω

theorem of_test (hμ : ConditionB μ) (hN : 0 < N) (hα : 0 < α) (hβ : 0 < β)
    (hR : 2 ≤ R) (hS : 4 ≤ S) (hC : 0 < C) (hM : 0 < M) (hZ : 1 ≤ Z)
    (hsc : ∀ k : ℕ,
      spacing N R β k + 1 ≤ S * W μ d (height_pos N R k) ∧
      A μ d (height_pos N R k) ≤ C*(4*(chunk N R k:ℝ))^(1/3:ℝ))
    (ht : ∀ k : ℕ, ∀ i ∈ indices k, ∀ j ∈ indices k, Test μ N β d R S θ M Z k i j ω) :
    Connect N (velocity μ d) α β d (intercept (simplex μ) d) R
      (amplitude R α C M Z) ω := by
  refine Along.connect ?_ hN hβ (velocity_range hμ d)
  intro a z ha hz hp hlt haz h
  have h₁ : (↑(layer z-layer a):ℝ) ≤ 2*R*N := by
    rw [Int.cast_sub]
    linarith only [(abs_le.mp hz).2,(abs_le.mp ha).1]
  obtain ⟨k,hk,hk',hk''⟩ := partition (sub_pos.mpr hlt) h₁
  obtain ⟨hw,hu⟩ := hsc k
  obtain ⟨i,hi,j,hj,ha',hz'⟩ := boxes hN hR hβ ha hlt hp h hk' (W_pos hμ ..) hw
  have hh : (chunk N R k:ℝ) ≤ (layer z:ℝ)-layer a := by exact_mod_cast hk
  have hg : (height N R k:ℝ)/S ≤ (layer z:ℝ)-layer a := by
    have ht' : 0 < S := by linarith only [hS]
    rw [div_le_iff₀ ht']
    have hh' : 0 < (layer z:ℝ)-layer a := sub_pos.mpr (Int.cast_lt.mpr hlt)
    unfold height
    push_cast
    linarith only [hh,mul_le_mul_of_nonneg_left hS hh'.le]
  have ht' : UniformPairs μ (label μ d) (height_pos N R k) (i*chunk N R k)
      (j*spacing N R β k) S θ (M*level Z k) ω := ht k i hi j hj
  have hk₀ := ht'.score _ _ ha' hz' hg haz
  rw [slope_label hμ,price_label hμ] at hk₀
  rw [Int.cast_sub] at hk''
  have hs := cost_bound hα hN hC hM hZ hR hh hk'' hu
  rw [value_eq _ _ _ _ _ hlt haz, neg_mul]
  have hs' : |K ω d (intercept (simplex μ) d) haz / scale N α| ≤
      amplitude R α C M Z * (((layer z:ℝ)-layer a)/N)^(1/4:ℝ) := by
    rw [abs_div,abs_of_pos (scale_pos hN hα)]
    exact (div_le_div_of_nonneg_right hk₀ (scale_pos hN hα).le).trans hs
  exact (abs_le.mp hs').1

end Connection

end LPP.TightGrid
