module

public import LPP.Slab.ParametersBasic
public import LPP.Slab.ParametersBudget
public import LPP.Slab.ParametersScale
import Mathlib.Tactic.Linarith

/-! # Deterministic choice of lengths and labels, pp. 72–73 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b p₀ p₁ K : ℝ}

/-- Both signs share the same thresholds. The constants are uniform on
the given compact subinterval of the auxiliary labels. -/
theorem exists_parameters (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (ha : (∫ x, x ∂μ) < a) (ha₀ : a < p₀) (hb : p₁ < b)
    (hK : 0 < K) :
    ∃ c χ U : ℝ, 0 < c ∧ 0 < χ ∧ 1 ≤ U ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ (n : ℕ) (u : ℝ), 0 < n → U ≤ u → u ≤ c*n/Λ μ p n →
        Nonempty (Parameters μ a b p n u χ K) := by
  obtain ⟨C,β,hC,hβ,hclass⟩ := class_scale_bound hμ ha (ha₀.le.trans (hI.trans hb.le))
  obtain ⟨χ,U,hχ,hU,hbudget⟩ := exists_label_budget hβ.2 (mul_pos hK hC)
  let c := min (weightSpread μ) (min (p₀-a) (b-p₁))
  have hc : 0 < c := lt_min (weightSpread_pos hμ) (lt_min (sub_pos.mpr ha₀) (sub_pos.mpr hb))
  refine ⟨c,χ,U,hc,hχ,hU,?_⟩
  intro p hp n u hn hu hur
  have hp' := hp₀.trans_le hp.1
  have hp'' : p ∈ Icc a b := ⟨ha₀.le.trans hp.1,hp.2.trans hb.le⟩
  have hn' : (0:ℝ) < n := Nat.cast_pos.mpr hn
  have hu' := hU.trans hu
  have hup := zero_lt_one.trans_le hu'
  have hA := Λ_pos hμ hp' n
  have hsmall := (le_div_iff₀ hA).mp hur
  have hun : u ≤ (n:ℝ) := by
    have hca : c ≤ Λ μ p n := (min_le_left ..).trans
      (costScale_lower hμ hp' (height_pos μ p n)).2
    exact le_of_mul_le_mul_right (hsmall.trans
      ((mul_le_mul_of_nonneg_right hca hn'.le).trans_eq (mul_comm ..))) hA
  let τ := u * Λ μ p n / n
  have hτ : τ ≤ c := (div_le_iff₀ hn').mpr hsmall
  have hτ' : 0 < τ := by unfold τ; positivity
  obtain ⟨t,hanti,hl,ht,hz⟩ := hbudget u hu n (Λ μ p n) hn' hA
  let z := fun j : ℕ => ((2:ℝ)^j*n) * (t j - t (j+1)) / 4
  have ht' (j : ℕ) : 0 < t j := (show 0 < τ/4 by positivity).trans_le (hl j)
  have hdist (j : ℕ) (σ : ℝ) (hσ : |σ| = 1) :
      |p - (p + σ*t (j+1))| ≤ τ := by
    rw [sub_add_cancel_left, abs_neg, abs_mul, hσ, one_mul, abs_of_pos (ht' _)]
    exact (ht _).trans (half_le_self hτ'.le)
  have hlabel (j : ℕ) (σ : ℝ) (hσ : |σ| = 1) :
      p + σ*t (j+1) ∈ Icc a b := by
    have hd := abs_le.mp ((hdist j σ hσ).trans hτ)
    have hl' : c ≤ p₀-a := (min_le_right ..).trans (min_le_left ..)
    have hu'' : c ≤ b-p₁ := (min_le_right ..).trans (min_le_right ..)
    exact ⟨by linarith only [hp.1,hl',hd.2],by linarith only [hp.2,hu'',hd.1]⟩
  refine ⟨⟨hn,hu',hχ,hK,t,z,hl,ht,ht',hanti,?_,hlabel,?_,?_⟩⟩
  · intro j
    unfold z
    ring
  · intro j
    exact lt_of_lt_of_le (by positivity) (hz j)
  · intro j σ hσ
    have hsc := hclass p hp'' _ (hlabel j σ hσ) hu' hun (hdist j σ hσ) j
    refine (mul_le_mul_of_nonneg_left hsc (by positivity)).trans ?_
    exact le_trans (le_of_eq (by ring)) (hz j)

end LPP.Slab
