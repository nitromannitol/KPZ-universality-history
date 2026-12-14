module

public import LPP.Record.EntropyPartition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform control of randomly chosen indices, pp. 80–81 -/

@[expose] public section
noncomputable section
open MeasureTheory
open scoped ENNReal

namespace LPP.Record

variable {θ M u : ℝ}

private theorem cost_le {B x L T : ℝ} {q : ℕ} (hθ : 0 < θ) (hB : 0 < B)
    (hx : Real.exp (-(θ*u) * L + θ*x) ≤ T) :
    x ≤ u*L + (q * Real.log B + T / B^q) / θ := by
  let z := -(θ*u) * L + θ*x - q * Real.log B
  have h : z ≤ T / B^q := by
    refine le_trans (show z ≤ Real.exp z by linarith only [Real.add_one_le_exp z]) ?_
    unfold z
    rw [Real.exp_sub,Real.exp_nat_mul,Real.exp_log hB]
    exact div_le_div_of_nonneg_right hx (pow_nonneg hB.le _)
  rw [add_comm, ← sub_le_iff_le_add, le_div_iff₀ hθ]
  unfold z at h
  linarith only [h]

/-- A single integrable nonnegative error controls every random index choice.
The exceptional null set is independent of that choice. -/
theorem entropy_bound (hθ : 0 < θ) (hM : 1 ≤ M) (hu : 0 < u) :
    ∃ C : ℝ, 0 < C ∧ ∀ {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
      [IsProbabilityMeasure P] {q : ℕ} (Y : Fin q → ℤ → Ω → ℝ),
      (∀ l i, Measurable (Y l i)) →
      (∀ a : Fin q → ℤ, (∫⁻ ω, ENNReal.ofReal (Real.exp (θ * ∑ l, Y l (a l) ω)) ∂P)
        ≤ ENNReal.ofReal (M^q)) →
      ∃ Z : Ω → ℝ, Measurable Z ∧ (∀ ω, 0 ≤ Z ω) ∧ Integrable Z P ∧
        (∫ ω, Z ω ∂P) ≤ C * q ∧ ∀ᵐ ω ∂P, ∀ k : Fin (q+1) → ℤ, k 0 = 0 →
          (∑ l : Fin q, Y l (k l.castSucc) ω) ≤ u * variation k + Z ω := by
  obtain ⟨K,hK,hv⟩ := variation_sum (mul_pos hθ hu)
  let B := K * M
  have hB : 1 ≤ B := one_le_mul_of_one_le_of_one_le hK hM
  have hb := zero_lt_one.trans_le hB
  have hl := Real.log_nonneg hB
  refine ⟨(Real.log B+1)/θ, by positivity, ?_⟩
  intro Ω _ P _ q Y hY hmgf
  by_cases hq : q = 0
  · subst q
    refine ⟨fun _ => 0, measurable_const, fun _ => le_rfl, integrable_const _, ?_, ?_⟩ <;>
      simp [variation]
  let S := partition θ u Y
  have hm : Measurable S := measurable_partition θ u hY
  have hi : (∫⁻ ω, S ω ∂P) ≤ ENNReal.ofReal (B^q) := partition_integral hK (hv q) hY hmgf
  have hf := ne_top_of_le_ne_top ENNReal.ofReal_ne_top hi
  have ha := ae_lt_top hm hf
  have ht := integrable_toReal_of_lintegral_ne_top hm.aemeasurable hf
  let Z (ω : Ω) := (q * Real.log B + (S ω).toReal / B^q) / θ
  refine ⟨Z, by unfold Z; fun_prop, fun ω => by unfold Z; positivity,
    ((integrable_const _).add (ht.div_const _)).div_const _, ?_, ?_⟩
  · have hi' : (∫ ω, (S ω).toReal ∂P) ≤ B^q := by
      rw [integral_toReal hm.aemeasurable ha]
      simpa only [ENNReal.toReal_ofReal (pow_nonneg hb.le _)] using
        ENNReal.toReal_mono ENNReal.ofReal_ne_top hi
    have hq' : 1 ≤ (q:ℝ) := by exact_mod_cast (Nat.one_le_iff_ne_zero.mpr hq)
    unfold Z
    rw [integral_div,integral_add (integrable_const _) (ht.div_const _),
      integral_const,probReal_univ,one_smul,integral_div,div_mul_eq_mul_div]
    apply div_le_div_of_nonneg_right _ hθ.le
    linarith only [(div_le_one (pow_pos hb q)).mpr hi', hq']
  · filter_upwards [ha] with ω hω
    intro k hk
    exact cost_le hθ hb (le_partition θ u Y ω hω.ne k hk)

end LPP.Record
