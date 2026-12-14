module

public import LPP.Slab.Displacement
public import LPP.Slab.LocalizationUnion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Moving the target column in (6.6), p. 74 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open Stationary Directional Shape Profile

open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p q ρ A B z : ℝ}
  {j m i : ℤ} {w : ℕ} {s : State}

theorem Localized.move (hl : Localized p q ρ m i A w z s)
    (hA : 0 < A) (hB : 0 ≤ B) (hz : 0 ≤ z)
    (hh : |centered p q (i,m) (j,m) s| ≤ z * (B*A)) :
    Localized p q ρ m j A w ((1+B)*z) s := by
  have hu := hl.mono (le_mul_of_one_le_left hz (le_add_of_nonneg_right hB))
  refine ⟨(div_le_iff₀ hA).mpr ?_,hu.2⟩
  rw [← centered_add p q s 0 (i,m) (j,m)]
  exact (abs_add_le _ _).trans ((add_le_add ((div_le_iff₀ hA).mp hl.1) hh).trans_eq
    (by ring))

theorem column_radius (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (C₀ : ℝ) :
    ∃ B : ℝ, 0 < B ∧ ∀ p ∈ Icc p₀ p₁, ∀ {m : ℤ} (hm : 0 < m),
      ∀ ρ ∈ contacts μ p, ∀ j : ℤ, |(j:ℝ)-ρ*m| ≤ C₀ * width μ p hm →
      ∃ n : ℕ, 0 < n ∧ |(firstMin μ p hm:ℤ) - j| ≤ (n:ℤ) ∧
        Λ μ p n ≤ B * costScale μ p hm := by
  obtain ⟨L,_,_,_,_,_,hl⟩ := Tube.contact_estimates hμ hp₀ hI
  obtain ⟨K,hK⟩ := exists_nat_gt (max 1 (L+C₀))
  have hk : (1:ℝ) ≤ K := (le_max_left ..).trans hK.le
  have hk' : 0 < K := Nat.cast_pos.mp (zero_lt_one.trans_le hk)
  obtain ⟨_,D,β,_,hD,_,hd⟩ := Λ_power hμ hp₀ hI
  obtain ⟨E,hE,he⟩ := Λ_width hμ hp₀ hI
  have hd' := zero_lt_one.trans_le hD
  have he' := zero_lt_one.trans_le hE
  refine ⟨D * (K:ℝ)^β * E,by positivity,?_⟩
  intro p hp m hm ρ hρ j hj
  have hw : 0 < width μ p hm := widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl
  have hw' : (1:ℝ) ≤ width μ p hm := by exact_mod_cast hw
  refine ⟨K * width μ p hm, Nat.mul_pos hk' hw,?_,?_⟩
  · have hfirst := ((hl p hp hm le_rfl).2.2 ρ hρ).1
    change |(firstMin μ p hm:ℝ) - m * ρ| ≤ L * width μ p hm at hfirst
    rw [mul_comm (m:ℝ)] at hfirst
    have h := (abs_sub_le (firstMin μ p hm:ℝ) (ρ*m) j)
    rw [abs_sub_comm (ρ*m) j] at h
    have hu := h.trans (add_le_add hfirst hj)
    rw [← add_mul] at hu
    exact_mod_cast hu.trans (mul_le_mul_of_nonneg_right ((le_max_right ..).trans hK.le)
      (Nat.cast_nonneg _))
  · have h := (hd _ hp hw' (le_mul_of_one_le_left (zero_le_one.trans hw') hk)).2
    rw [mul_div_cancel_right₀ _ (zero_lt_one.trans_le hw').ne'] at h
    rw [Nat.cast_mul,mul_assoc]
    exact h.trans (mul_le_mul_of_nonneg_left (he _ hp hm).2 (by positivity))

end LPP.Slab
