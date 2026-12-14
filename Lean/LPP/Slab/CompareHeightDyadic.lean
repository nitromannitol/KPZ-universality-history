module

public import LPP.Slab.CompareHeightBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Last dyadic height admitting a small label displacement, p. 76 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p δ ε c₀ : ℝ} {H : ℤ}

/-- The next dyadic height either crosses the stopping threshold or
lies above H. In the latter case use the assumed lower bound at H. -/
private theorem last_dyadic (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hH : 0 < H) (h₁ : δ * width μ p (show (0:ℤ) < 1 by decide) ≤
      ε * costScale μ p (show (0:ℤ) < 1 by decide))
    (hL : c₀ ≤ δ * width μ p hH / costScale μ p hH) :
    ∃ h : ℤ, ∃ hh : 0 < h, h ≤ H ∧ (∃ j : ℕ, h = 2^j) ∧
      δ * width μ p hh ≤ ε * costScale μ p hh ∧
      ∃ N : ℤ, ∃ hN : 0 < N, h ≤ N ∧ N ≤ 2*h ∧
        min ε c₀ * costScale μ p hN ≤ δ * width μ p hN := by
  classical
  let S := (Finset.Icc (1:ℤ) H).filter fun h =>
    (∃ j : ℕ, h = 2^j) ∧ ∀ hh : 0 < h, δ * width μ p hh ≤ ε * costScale μ p hh
  have hS : S.Nonempty := by
    exact ⟨1,Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨le_rfl,hH⟩,⟨0,(pow_zero _).symm⟩,
      fun _ => h₁⟩⟩
  obtain ⟨h,hh,hmax⟩ := S.exists_max_image id hS
  obtain ⟨hI,⟨j,hj⟩,hgood⟩ := Finset.mem_filter.mp hh
  obtain ⟨hpos,hle⟩ := Finset.mem_Icc.mp hI
  have hh' : 0 < h := hpos
  refine ⟨h,hh',hle,⟨j,hj⟩,hgood hh',?_⟩
  rcases le_total H (2*h) with hu | hu
  · refine ⟨H,hH,hle,hu,?_⟩
    exact (mul_le_mul_of_nonneg_right (min_le_right ..) (costScale_pos hμ hp hH).le).trans
      ((le_div_iff₀ (costScale_pos hμ hp hH)).mp hL)
  · have h₂ : 0 < 2*h := by omega
    refine ⟨2*h,h₂,by omega,le_rfl,?_⟩
    refine (mul_le_mul_of_nonneg_right (min_le_left ..) (costScale_pos hμ hp h₂).le).trans ?_
    by_contra! hb
    have hmem : 2*h ∈ S :=
      Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨by omega,hu⟩,
        ⟨j+1,by rw [pow_succ',← hj]⟩,fun _ => hb.le⟩
    have : 2*h ≤ h := hmax _ hmem
    omega

/-- At the selected height the displacement times the width and the
cost are comparable, and the small-label condition still applies. -/
theorem dyadic_comparison (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hε : 0 < ε) (hc₀ : 0 < c₀) :
    ∃ e T : ℝ, 0 < e ∧ 0 < T ∧ ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H),
      ∀ δ : ℝ, 0 ≤ δ → δ ≤ e → c₀ ≤ δ * width μ p hH / costScale μ p hH →
      ∃ h : ℤ, ∃ hh : 0 < h, h ≤ H ∧ (∃ j : ℕ, h = 2^j) ∧
        δ * width μ p hh ≤ ε * costScale μ p hh ∧
        costScale μ p hh ≤ T * (δ * width μ p hh) := by
  obtain ⟨B,hB,hb⟩ := scales_linear hμ hp₀
  obtain ⟨D,hD,hd⟩ := scales_of_height_le hμ hp₀ hI 2
  have hD' := zero_lt_one.trans_le hD
  have hw := weightSpread_pos hμ
  have hc := lt_min hε hc₀
  refine ⟨ε * weightSpread μ / B,D*D/min ε c₀,by positivity,by positivity,?_⟩
  intro p hp H hH δ hδ he hL
  have hp' := hp₀.trans_le hp.1
  have ho : (0:ℤ) < 1 := by decide
  have h₁ : δ * width μ p ho ≤ ε * costScale μ p ho := by
    have hv := (hb p hp.1 ho).2
    rw [Int.cast_one,mul_one] at hv
    exact (mul_le_mul_of_nonneg_left hv hδ).trans
      (((le_div_iff₀ hB).mp he).trans (mul_le_mul_of_nonneg_left
        (costScale_lower hμ hp' ho).2 hε.le))
  obtain ⟨h,hh,hle,hdy,hg,N,hN,hl,hu,hbad⟩ := last_dyadic hμ hp' hH h₁ hL
  have hA := (hd p hp hN hh (by exact_mod_cast (show h ≤ 2*N by omega))).2
  have hW := (hd p hp hh hN (by exact_mod_cast hu)).1
  refine ⟨h,hh,hle,hdy,hg,hA.trans ?_⟩
  have hu' := hbad.trans (mul_le_mul_of_nonneg_left hW hδ)
  rw [div_mul_eq_mul_div,le_div_iff₀ hc]
  linarith only [mul_le_mul_of_nonneg_left hu' hD'.le]

end LPP.Slab
