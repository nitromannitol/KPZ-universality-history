module

public import LPP.Record.EnvelopeBasic
public import LPP.Slab.Outside
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exponential moment for the exceptional slab indicator, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology Classical

namespace LPP.Record
open Slab Stationary LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B D b : ℝ} {H : ℤ}
  {hH : 0 < H} {ν : ProbabilityMeasure State}

private theorem exp_indicator_bound {E : Set (Site → ℝ)} (hm : MeasurableSet E)
    (he : (iid μ).real E ≤ Real.exp (-b)) :
    (∫⁻ ω, ENNReal.ofReal (Real.exp (b * E.indicator (fun _ => (1:ℝ)) ω)) ∂iid μ) ≤
      ENNReal.ofReal 2 := by
  let v := ENNReal.ofReal (Real.exp b)
  have hi (ω : Site → ℝ) : ENNReal.ofReal (Real.exp (b * E.indicator (fun _ => (1:ℝ)) ω)) ≤
      1 + E.indicator (fun _ => v) ω := by
    by_cases h : ω ∈ E
    · simp only [indicator_of_mem h,mul_one]
      exact le_add_of_nonneg_left zero_le
    simp [h]
  refine (lintegral_mono hi).trans ?_
  rw [lintegral_add_left measurable_const,lintegral_const,measure_univ,mul_one,
    lintegral_indicator_const hm,← ofReal_measureReal (measure_ne_top _ _)]
  have hu : v * ENNReal.ofReal ((iid μ).real E) ≤ 1 := by
    refine (mul_le_mul' le_rfl (ENNReal.ofReal_le_ofReal he)).trans_eq ?_
    unfold v
    rw [← ENNReal.ofReal_mul (Real.exp_pos _).le,← Real.exp_add,add_neg_cancel,Real.exp_zero,
      ENNReal.ofReal_one]
  exact (add_le_add le_rfl hu).trans (by norm_num)

theorem Z_mgf (hν : RecoveringLaw (iidLaw μ) ν)
    (he : (iid μ).real (outsideEvent μ p hH D) ≤ Real.exp (-b))
    (ρ : ℝ) (l : ℕ) (k : ℤ) :
    (∫⁻ s, ENNReal.ofReal (Real.exp (b * Z μ p hH ρ D l k s)) ∂(ν : Measure State))
      ≤ ENNReal.ofReal 2 := by
  have hmap := slabField_preserving hν H ρ (width μ p hH) l k
  have hm := measurableSet_outsideEvent μ p hH D
  have hf : Measurable (fun ω => ENNReal.ofReal (Real.exp
      (b * (outsideEvent μ p hH D).indicator (fun _ => (1:ℝ)) ω))) :=
    (measurable_const.mul (measurable_const.indicator hm)).exp.ennreal_ofReal
  exact (hmap.lintegral_comp hf).trans_le (exp_indicator_bound hm he)

/-- First choose the exponential parameter b. Then (6.13) permits a
uniform threshold for D, followed by a height threshold depending on D. -/
theorem uniform_Z (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (b : ℝ) :
    ∃ D₀ : ℝ, 1 ≤ D₀ ∧ ∀ D ≥ D₀, ∃ H₀ : ℤ, 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      ∀ (ρ : ℝ) (l : ℕ) (k : ℤ),
        (∫⁻ s, ENNReal.ofReal (Real.exp (b * Z μ p hH ρ D l k s)) ∂(ν : Measure State))
          ≤ ENNReal.ofReal 2 := by
  obtain ⟨c,C,β,hc,_,hβ,h⟩ := outside_tail hμ hp₀ hI hα hB
  have hl := (Real.tendsto_exp_neg_atTop_nhds_zero.comp
    ((tendsto_rpow_atTop (sub_pos.mpr hβ.2)).const_mul_atTop hc)).const_mul C
  rw [mul_zero] at hl
  obtain ⟨T,hT⟩ := eventually_atTop.mp (hl.eventually (gt_mem_nhds (Real.exp_pos (-b))))
  refine ⟨max 1 T,le_max_left ..,?_⟩
  intro D hD
  obtain ⟨H₀,hH₀,hd⟩ := h D ((le_max_left ..).trans hD)
  refine ⟨H₀,hH₀,?_⟩
  intro p hp H hH hlo hr ν hν ρ l k
  refine Z_mgf hν ?_ ρ l k
  have hw : 0 < width μ p hH := widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl
  have hu := hd p hp hH hlo hr (width μ p hH-1) (by omega)
  have h' : C * Real.exp (-(c * D^(1-β))) < Real.exp (-b) := hT D ((le_max_right ..).trans hD)
  rw [← neg_mul] at h'
  refine le_trans (measureReal_mono ?_) (hu.trans h'.le)
  rintro ω ⟨i,hi,hω⟩
  exact ⟨i,by omega,hω⟩

end LPP.Record

