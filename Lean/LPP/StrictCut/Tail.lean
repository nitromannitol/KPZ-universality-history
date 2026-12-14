module

public import LPP.StrictCut.Boxes
public import LPP.Layer.PrescribedGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Simultaneous strict comparisons under both laws, p. 115 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.StrictCut
open Profile Stationary SeparationLaw

open Layer SeparationPosition ReportGrid Directional Contact LowerTail Filter

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ C K B γ ω P α U D : ℝ}

theorem ready_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hC : 0 < C) (hK : 0 ≤ K) (hω : 0 < ω) (hB : 0 < B)
    (hw : ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), (width μ p hT:ℝ) ≤ B*(T:ℝ)^(1-ω))
    (hγ : γ < ω) (hU : 0 < U) (hb : SmallBall μ U α)
    (hD : 0 < D) (hP : D+7*K ≤ P*α) :
    ∃ L : ℝ, 0 < L ∧ ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
      MaxBound μ p ν C → ∀ {u : ℝ}, u ∈ Ioo (0:ℝ) 1 → DirectionalLimit ν u →
      ∀ k : ℕ,
        let E := {σ | ¬ Ready μ k n ⌊(n:ℝ)^K⌋₊ (fraction (ρ μ p)) γ L ((n:ℝ)^(-P)) σ}
        (ν : Measure State).real E ≤ (13+512*U)*(n:ℝ)^(-D) ∧
          (displaced μ ν k).real {r | (r.1.1:ℝ) ≤ (n:ℝ)^K ∧ r.2 ∈ E} ≤
            4*(13+512*U)*(n:ℝ)^(-D) := by
  have hD' : 0 < D+2*K := by positivity
  obtain ⟨L,hL,hseg⟩ := segment_bounds_tail hμ hp₀ hI hC hK hD'
  refine ⟨L,hL,?_⟩
  filter_upwards [eventually_ge_atTop (1:ℕ),
    coarse_tail hμ hp₀ hI hC hK hω hB hw hγ hL hD'] with n hn hco
  intro p hp ν hν hd hm u hu hlim k E
  have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  have hn₀ := zero_lt_one.trans_le hn'
  have h₁ := hco p hp hν hd hm
  have h₂ := hseg p hp hν hm hn' k
  have h₃ := separated_power hν hu hlim hU hb hn' hK hP k
  have h : (ν : Measure State).real E ≤ (13+512*U)*(n:ℝ)^(-(D+2*K)) := by
    refine le_trans ?_ (le_trans (measureReal_union_le _ _)
      (le_trans (add_le_add h₁ ((measureReal_union_le _ _).trans (add_le_add h₂ h₃)))
        (le_of_eq (by ring))))
    apply ENNReal.toReal_mono (measure_ne_top _ _)
    refine measure_mono_ae ?_
    filter_upwards [hν.localRule] with σ hr
    intro he
    by_contra hh
    simp only [mem_union,mem_ofPred,not_or,not_not] at hh
    exact he ⟨hr,hh.1,fun o ho => hh.2.1 o (ho.trans (Nat.floor_le (by positivity))),hh.2.2⟩
  exact ⟨h.trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le hn' (by linarith only [hK])) (by positivity)),
    age_pow_bound μ ν k hn' hK h⟩

theorem margins_eventually (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hγ : 0 < γ) {β : ℝ} (hβ : β ∈ Ico (0:ℝ) 1) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁,
      ∀ g : Grid, (g.T:ℝ) ≤ (n:ℝ)^β → Margins n (fraction (ρ μ p)) γ ε g := by
  obtain ⟨η,b,hη,_,hvel⟩ := fraction_margin hμ hp₀ hI
  refine ⟨η/2,by positivity,?_⟩
  have hnat := tendsto_natCast_atTop_atTop (R := ℝ)
  filter_upwards [eventually_ge_atTop (1:ℕ),
    hnat.eventually ((tendsto_rpow_neg_atTop hγ).eventually_lt_const (half_pos hη)),
    hnat.eventually ((tendsto_rpow_neg_atTop (sub_pos.mpr hβ.2)).eventually_lt_const
      (show 0 < η/16 by positivity))] with n hn h₁ h₂
  intro p hp g hg
  obtain ⟨_,hl,hr⟩ := hvel p hp _ (ρ_mem hμ (hp₀.trans_le hp.1))
  refine ⟨half_pos hη,⟨by linarith,by linarith⟩,h₁.le,?_⟩
  have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  have hn₀ := zero_lt_one.trans_le hn'
  have he := mul_le_mul_of_nonneg_right h₂.le hn₀.le
  rw [show -(1-β) = β-1 by ring,Real.rpow_sub_one hn₀.ne',div_mul_cancel₀ _ hn₀.ne'] at he
  linarith only [hg,he,Real.one_le_rpow hn' hβ.1]

end LPP.StrictCut
