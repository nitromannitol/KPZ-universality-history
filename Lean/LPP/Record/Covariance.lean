module

public import LPP.Record.Kernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The covariance bound for two columns, pp. 79–80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary Directional Shape Profile LowerTail Slab Real

/-- Combine a constant bound near the diagonal with the stretched
exponential bound away from it. -/
private theorem compare_kernel {c χ D M : ℝ} (hc : 0 < c) (hχ : 0 < χ)
    (hD : 0 < D) (hM : 0 < M) :
    ∃ B : ℝ, 0 < B ∧ ∀ (x u : ℝ), 0 ≤ x → u ≤ √(16*M) →
      (∀ L : ℝ, 1 ≤ L → 2*L < x → u ≤ √(16*M) * √(8*(D*exp (-c*L^χ)))) →
      u ≤ B * (1/(1+x)^2) := by
  obtain ⟨L₀,h₀,hsmall⟩ := eventually_small_tail hc hχ
  refine ⟨max (√(16*M)*(1+3*L₀)^2) (√(16*M)*√(8*D)*16),
    lt_of_lt_of_le (by positivity) (le_max_right ..),?_⟩
  intro x u hx hu h
  rw [← mul_div_assoc,mul_one,le_div_iff₀ (by positivity)]
  rcases le_total x (3*L₀) with hs | hs
  · exact le_trans (mul_le_mul hu (pow_le_pow_left₀ (by positivity)
      (add_le_add_right hs _) _) (sq_nonneg _) (sqrt_nonneg _)) (le_max_left ..)
  let L := x/3
  have hL : L₀ ≤ L := by unfold L; linarith only [hs]
  have hL' := h₀.trans hL
  have hv := h L hL' (by unfold L; linarith only [hs,h₀])
  rw [← mul_assoc 8 D,Real.sqrt_mul (by positivity : (0:ℝ) ≤ 8*D)] at hv
  have hb : (1+x)^2 ≤ (4*L)^2 := pow_le_pow_left₀ (by positivity)
    (by unfold L; linarith only [hs,h₀]) _
  refine le_trans ?_ (le_max_right ..)
  refine (mul_le_mul hv hb (sq_nonneg _) (by positivity)).trans ?_
  have ht := mul_le_mul_of_nonneg_left (hsmall L hL)
    (by positivity : 0 ≤ √(16*M)*√(8*D)*16)
  linarith only [ht]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}

/-- The normalization in §§6.3 and 6.4 is by the scale at T. The
second copy shares the entire terminal environment with the first. -/
theorem covariance_kernel (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) :
    ∃ B : ℝ, 0 < B ∧ ∀ p ∈ Icc p₀ p₁, ∀ r : SampleLaw μ p C,
      ∀ {T : ℤ} (hT : 0 < T), ∀ i j : ℤ,
        let P := (iid μ).prod (iid μ)
        let f := fun z => r.difference hT i z * r.difference hT j z
        Integrable f P ∧ |∫ z, f z ∂P| ≤ B * (1/(1+|(i:ℝ)-j|/width μ p hT)^2) := by
  obtain ⟨M,hM,hf⟩ := score_fourth hμ hp₀ hI hC
  obtain ⟨D,c,χ,hD,hc,hχ,hl⟩ := localization_firstMin hμ hp₀ hI hC
  obtain ⟨B,hB,h⟩ := compare_kernel hc hχ hD hM
  refine ⟨B,hB,?_⟩
  intro p hp r T hT i j P f
  obtain ⟨hi,hm⟩ := pair_moment r hT i j (hf p hp r hT)
  have hme : Measurable f := (r.measurable_difference hT i).mul (r.measurable_difference hT j)
  have h₂ : MemLp f 2 P := (memLp_two_iff_integrable_sq hme.aestronglyMeasurable).mpr hi
  refine ⟨h₂.integrable (by norm_num),h _ _ (by positivity) ?_ ?_⟩
  · have hb := exchange_mean_bound hme hi (MeasurePreserving.id _)
    refine hb.trans ((mul_le_mul (sqrt_le_sqrt hm) (sqrt_le_sqrt measureReal_le_one)
      (sqrt_nonneg _) (sqrt_nonneg _)).trans_eq ?_)
    rw [Real.sqrt_one,mul_one]
  intro L hL hsep
  have hp' := hp₀.trans_le hp.1
  have hw : (0:ℝ) < width μ p hT := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp'
  exact r.separated_bound hμ hp' hT (hl p hp r.law r.directed r.bound hT ρ hρ L hL)
    ((lt_div_iff₀ hw).mp hsep) (hf p hp r hT)

end LPP.Record
