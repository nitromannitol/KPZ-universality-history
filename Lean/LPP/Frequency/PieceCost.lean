module

public import LPP.Frequency.Selection
public import LPP.Slab.Mean
public import LPP.Slab.RecordLarge
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The endpoint cost on one piece of a long displacement, p. 85 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Frequency
open Slab LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- At a large record, displacements within a fixed fraction of a width
of any contact direction have uniformly bounded normalized mean cost. -/
theorem near_contact_cost (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ (ε C : ℝ) (N : ℤ), 0 < ε ∧ 0 < C ∧ 1 ≤ N ∧
      ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p, ∀ {r : ℤ} (hr : 0 < r),
        N ≤ r → IsRecord μ p hr α B →
          ∀ z : ℕ, |(z:ℝ)-ρ*r| ≤ ε * width μ p hr →
            endpointCost μ p hr z ≤ C * costScale μ p hr := by
  obtain ⟨ε,M,hε,hM,he⟩ := deficit_neighborhood hμ hp₀ hI hα hB (le_refl 1)
  obtain ⟨C,N,hC,_,hc⟩ := mean_at_record hμ hp₀ hI hα hB
    (show (1:ℝ) ≤ 1+1 by norm_num)
  refine ⟨ε,C,max M N,hε,zero_lt_one.trans_le hC,by omega,?_⟩
  intro p hp ρ hρ r hr hN hrec z hz
  have hr' : 0 < (r:ℝ) := Int.cast_pos.mpr hr
  have hd : r * deficit μ p ρ ≤ 1 * costScale μ p hr := by
    rw [hρ.2, mul_zero, one_mul]
    exact (costScale_pos hμ (hp₀.trans_le hp.1) hr).le
  have hh : |(z:ℝ)/r-ρ| ≤ ε * width μ p hr / r := by
    rw [show (z:ℝ)/r-ρ = ((z:ℝ)-ρ*r)/r by rw [sub_div, mul_div_cancel_right₀ _ hr'.ne'],
      abs_div, abs_of_pos hr']
    exact div_le_div_of_nonneg_right hz hr'.le
  exact hc p hp hr ((le_max_right ..).trans hN) hrec z
    (he p hp hr ((le_max_left ..).trans hN) hrec ρ hρ.1 hd _ hh).2

private theorem rounded_error {r h W w K ε : ℝ} (hh : 0 < h) (hr : r ≤ 2*h)
    (hW : 0 ≤ W) (hK : 0 < K) (hε : 0 < ε) (hw : 2/ε ≤ w) (hu : W ≤ K*w) :
    1 + r*(W/h)/max 2 (4*K/ε) ≤ ε*w := by
  have ht : 2 ≤ ε*w := (div_le_iff₀' hε).mp hw
  have hw' : 0 ≤ w := (by positivity : 0 ≤ 2/ε).trans hw
  have h₁ : r*(W/h) ≤ 2*(K*w) := by
    have hx := mul_le_mul_of_nonneg_right hr (div_nonneg hW hh.le)
    rw [mul_assoc, mul_div_cancel₀ _ hh.ne'] at hx
    exact hx.trans (mul_le_mul_of_nonneg_left hu (by norm_num))
  have h₂ := div_le_div₀ (by positivity : 0 ≤ 2*(K*w)) h₁
    (by positivity : 0 < 4*K/ε) (le_max_right (2:ℝ) _)
  rw [show 2*(K*w)/(4*K/ε) = ε*w/2 by field_simp; ring] at h₂
  linarith only [h₂,ht]

/-- The piece may have any height in the dyadic block. Uniform growth
of widths absorbs the single lattice rounding error. -/
theorem piece_cost (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) :
    ∃ (D C : ℝ) (N : ℤ), 2 ≤ D ∧ 0 < C ∧ 1 ≤ N ∧
      ∀ p ∈ Icc p₀ p₁, ∀ ρ ∈ contacts μ p, ∀ {l : ℕ}, l ∈ records μ p (α/2) →
        N ≤ (2:ℤ)^l → ∀ {r : ℤ} (hr : 0 < r), (2:ℤ)^l ≤ r → r ≤ 2*(2:ℤ)^l →
          ∀ z : ℕ, |(z:ℝ)-ρ*r| ≤ 1 + (r:ℝ)*(W μ p l / (2:ℝ)^l)/D →
            endpointCost μ p hr z ≤ C * costScale μ p hr := by
  have ha : α/2 ∈ Ioo (0:ℝ) 1 := ⟨half_pos hα.1,by linarith only [hα.2]⟩
  obtain ⟨B,hB,hb⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨E,hE,he⟩ := record_comparable hμ hp₀ hI ha.1.le hB 2
  obtain ⟨ε,C,M,hε,hC,hM,hc⟩ := near_contact_cost hμ hp₀ hI ha hE
  obtain ⟨K,hK,hk⟩ := scales_of_height_le hμ hp₀ hI 2
  obtain ⟨N,_,hn⟩ := width_large hμ hp₀ hI (2/ε)
  refine ⟨max 2 (4*K/ε),C,max M N,le_max_left ..,hC,hM.trans (le_max_left ..),?_⟩
  intro p hp ρ hρ l hl hN r hr h₁ h₂ z hz
  have h₁' : (((2:ℤ)^l:ℤ):ℝ) ≤ 2*r := by
    exact_mod_cast (show (2:ℤ)^l ≤ 2*r by omega)
  have h₂' : (r:ℝ) ≤ 2*(((2:ℤ)^l:ℤ):ℝ) := by exact_mod_cast h₂
  have hr' := he p hp (dyadic_pos l) hr (hb p hp (Ioo_subset_Icc_self ha) hl) h₂' h₁'
  refine hc p hp ρ hρ hr ((le_max_left ..).trans (hN.trans h₁)) hr' z (hz.trans ?_)
  have hu : W μ p l ≤ K * width μ p hr := (hk p hp hr (dyadic_pos l) h₁').1
  exact rounded_error (by positivity) (by exact_mod_cast h₂)
    (W_pos hμ (hp₀.trans_le hp.1) l).le (zero_lt_one.trans_le hK) hε
    (hn p hp hr ((le_max_right ..).trans (hN.trans h₁))).le hu

end LPP.Frequency
