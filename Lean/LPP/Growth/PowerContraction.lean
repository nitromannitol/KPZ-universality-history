module
public import LPP.Growth.PowerBasic
public import LPP.Growth.Subadd
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! A power bound on the cost scale from a single contraction of the running maximum. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology

namespace LPP.Growth
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

def HeightContraction (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ : ℝ) : Prop :=
  ∃ (K : ℕ) (_hK : 2 ≤ K) (a : ℝ), 1 < a ∧ a < K ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      maxScale μ p (mul_pos (show 0 < (K : ℤ) by omega) hm) ≤ a * maxScale μ p hm

theorem height_power_of_contraction (hμ : ConditionB μ) (hp₀ : (∫ t, t ∂μ) < p₀)
    (hc : HeightContraction μ p₀ p₁) :
    ∃ C η : ℝ, 0 < C ∧ η ∈ Ioo (0 : ℝ) 1 ∧ ∀ p ∈ Icc p₀ p₁,
    ∀ {m N : ℤ} (hm : 0 < m) (hN : 0 < N), m ≤ N →
      costScale μ p hN ≤ C * ((N : ℝ) / m) ^ (1 - η) * costScale μ p hm := by
  obtain ⟨K,hK,a,ha,haK,hs⟩ := hc
  have hsc := shortCost_nonneg
  have ha' := zero_lt_one.trans ha
  refine ⟨2 * a * (shortCost + 2), heightEta K a, by positivity, heightEta_mem ha haK, ?_⟩
  intro p hp m N hm hN hmN
  have hp' := hp₀.trans_le hp.1
  have hu := height_power_bound (M := fun _ h => maxScale μ p h) hK ha haK
    (fun hj => (maxScale_pos hμ hp' hj).le) (maxScale_mono μ p) (hs p hp) hm hN hmN
  obtain ⟨h₁,_,h₂,_⟩ := scale_comparison hμ hp' hN
  have hm' : 0 < (m : ℝ) := Int.cast_pos.mpr hm
  have hN' : 0 < (N : ℝ) := Int.cast_pos.mpr hN
  have h := (h₁.trans h₂).trans (hu.trans
    (mul_le_mul_of_nonneg_left (maxScale_le_costScale hμ hp' hm) (by positivity)))
  linarith only [h]

theorem exists_large_ratio (hc : ¬ HeightContraction μ p₀ p₁)
    {k : ℕ} (hk : 2 ≤ k) :
    ∃ (p : ℝ) (m : ℤ) (hm : 0 < m), p ∈ Icc p₀ p₁ ∧
      ((k : ℝ)^2 - 1) * maxScale μ p hm <
      maxScale μ p (mul_pos (Int.natCast_pos.mpr (pow_pos (by omega : 0 < k) 2)) hm) := by
  have hK : 2 ≤ k ^ 2 := by nlinarith
  have hkr : (2 : ℝ) ≤ k := by exact_mod_cast hk
  by_contra! hn
  refine hc ⟨k ^ 2,hK,(k : ℝ)^2 - 1, by nlinarith, ?_, ?_⟩
  · rw [Nat.cast_pow]
    linarith
  · intro p hp m hm
    exact hn p m hm hp

end LPP.Growth

