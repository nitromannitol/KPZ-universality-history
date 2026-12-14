module

public import LPP.Profile.AverageTk
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The contribution of the event on which every tube fails, p. 70 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology

namespace LPP.Growth

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {F X : Ω → ℝ} {T A C u c : ℝ} {B : Set Ω}

/-- Cauchy–Schwarz bounds the cost of using the fallback on B. -/
theorem fallback_integral (hB : MeasurableSet B) (hX : MemLp X 2 P) (hT : 0 ≤ T)
    (hm : (∫ ω, X ω ^ 2 ∂P) ≤ T ^ 2) :
    (∫ ω, B.indicator X ω ∂P) ≤ Real.sqrt (P.real B) * T := by
  let I := B.indicator (fun _ => (1:ℝ))
  have hi : MemLp I 2 P := (memLp_const _).indicator hB.nullMeasurableSet
  have he : (∫ ω, I ω ^ 2 ∂P) = P.real B := by
    have hsq (ω) : I ω ^ 2 = I ω := by
      by_cases h : ω ∈ B <;> simp [I,h]
    simp_rw [hsq]
    unfold I
    rw [integral_indicator_const _ hB,smul_eq_mul,mul_one]
  have hi' : (∫ ω, B.indicator X ω ∂P) = ∫ ω, I ω * X ω ∂P := by
    apply integral_congr_ae
    filter_upwards with ω
    by_cases h : ω ∈ B <;> simp [I,h]
  rw [hi']
  refine (le_abs_self _).trans ((Profile.abs_integral_mul_le_sqrt_sq hi hX).trans ?_)
  rw [he]
  exact mul_le_mul_of_nonneg_left (Real.sqrt_le_iff.mpr ⟨hT,hm⟩) (Real.sqrt_nonneg _)

theorem mean_with_fallback (hF : Integrable F P) (hB : MeasurableSet B)
    (hX : MemLp X 2 P) (hC : 0 ≤ C) (hm : (∫ ω, X ω ^ 2 ∂P) ≤ C ^ 2)
    (hs : ∀ᵐ ω ∂P, ω ∉ B → T ≤ F ω) (hf : ∀ᵐ ω ∂P, -X ω ≤ F ω) :
    T * (1 - P.real B) - Real.sqrt (P.real B) * C ≤ ∫ ω, F ω ∂P := by
  have hi : Integrable (Bᶜ.indicator fun _ => T) P := (integrable_const _).indicator hB.compl
  have hx := (hX.integrable (by norm_num)).indicator hB
  have hle : (∫ ω, Bᶜ.indicator (fun _ => T) ω - B.indicator X ω ∂P) ≤ ∫ ω, F ω ∂P := by
    refine integral_mono_ae (hi.sub hx) hF ?_
    filter_upwards [hs,hf] with ω hs' hf'
    change Bᶜ.indicator (fun _ => T) ω - B.indicator X ω ≤ F ω
    by_cases h : ω ∈ B
    · simpa [h] using hf'
    · simpa [h] using hs' h
  rw [integral_sub hi hx,integral_indicator_const _ hB.compl,smul_eq_mul,
    probReal_compl_eq_one_sub hB,mul_comm] at hle
  exact (sub_le_sub_left (fallback_integral hB hX hC hm) _).trans hle

/-- A uniform number of copies suffices, even when the radius or the height varies. -/
theorem exists_boost_count (hC : 0 ≤ C) (hu : 0 < u) (hc : 0 < c) :
    ∃ J : ℕ, 0 < J ∧ ∀ x y : ℝ, c ≤ x → x ≤ 1 → y ≤ (1-x)^J →
      u/4 < (u/2)*(1-y) - Real.sqrt y * C := by
  let q := max (1-c) 0
  have hq : q < 1 := max_lt (by linarith only [hc]) zero_lt_one
  have ht := tendsto_pow_atTop_nhds_zero_of_lt_one (show 0 ≤ q from le_max_right ..) hq
  have he := ((tendsto_const_nhds (x := (1:ℝ))).sub ht).const_mul (u/2)
  have hl := he.sub (ht.sqrt.mul_const C)
  obtain ⟨J,hJ,hs⟩ := ((eventually_gt_atTop 0).and (hl.eventually
    (lt_mem_nhds (show u/4 < u/2 * (1-0) - Real.sqrt 0 * C by
      rw [Real.sqrt_zero]; linarith only [hu])))).exists
  refine ⟨J,hJ,?_⟩
  intro x y hx hx' hy
  have hb : y ≤ q^J := hy.trans (pow_le_pow_left₀ (sub_nonneg.mpr hx')
    ((sub_le_sub_left hx _).trans (le_max_left _ _)) J)
  exact lt_of_lt_of_le hs (sub_le_sub
    (mul_le_mul_of_nonneg_left (sub_le_sub_left hb _) (by positivity))
    (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt hb) hC))

end LPP.Growth
