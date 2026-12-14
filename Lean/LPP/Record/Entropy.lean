module

public import LPP.Record.EntropyBound
import Mathlib.Tactic.NormNum

/-! # Expected score sums along a random sequence of slab indices, pp. 80–81 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace LPP.Record

theorem measurable_index_sum {Ω : Type*} [MeasurableSpace Ω] {q : ℕ}
    {Y : Fin q → ℤ → Ω → ℝ} (hY : ∀ l i, Measurable (Y l i))
    {k : Ω → Fin (q+1) → ℤ} (hk : Measurable k) :
    Measurable (fun ω => ∑ l : Fin q, Y l (k ω l.castSucc) ω) := by
  have he (l : Fin q) : Measurable (fun ω => Y l (k ω l.castSucc) ω) := by
    have hm : Measurable (fun z : Ω × ℤ => Y l z.2 z.1) :=
      measurable_from_prod_countable_left (hY l)
    exact hm.comp (measurable_id.prodMk (hk.eval (a := l.castSucc)))
  exact Finset.measurable_sum _ fun l _ => he l

variable {θ M u : ℝ}

/-- Expectation bound for any measurable choice of indices, possibly depending
on all slabs. The joint moment is tested only on deterministic indices. -/
theorem entropy_integral (hθ : 0 < θ) (hM : 1 ≤ M) (hu : 0 < u) :
    ∃ C : ℝ, 0 < C ∧ ∀ {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
      [IsProbabilityMeasure P] {q : ℕ} (Y : Fin q → ℤ → Ω → ℝ),
      (∀ l i, Measurable (Y l i)) → (∀ l i ω, 0 ≤ Y l i ω) →
      (∀ a : Fin q → ℤ, (∫⁻ ω, ENNReal.ofReal (Real.exp (θ * ∑ l, Y l (a l) ω)) ∂P)
        ≤ ENNReal.ofReal (M^q)) →
      ∀ k : Ω → Fin (q+1) → ℤ, Measurable k → (∀ᵐ ω ∂P, k ω 0 = 0) →
      Integrable (fun ω => variation (k ω)) P →
      Integrable (fun ω => ∑ l : Fin q, Y l (k ω l.castSucc) ω) P ∧
      (∫ ω, ∑ l : Fin q, Y l (k ω l.castSucc) ω ∂P) ≤
        u * (∫ ω, variation (k ω) ∂P) + C*q := by
  obtain ⟨C,hC,h⟩ := entropy_bound hθ hM hu
  refine ⟨C,hC,?_⟩
  intro Ω _ P _ q Y hY hY₀ hmgf k hk hk₀ hi
  obtain ⟨Z,_,_,hZ,hZ',hdom⟩ := h P Y hY hmgf
  have hg := (hi.const_mul u).add hZ
  have hle : ∀ᵐ ω ∂P, (∑ l : Fin q, Y l (k ω l.castSucc) ω) ≤
      u * variation (k ω) + Z ω := by
    filter_upwards [hdom,hk₀] with ω hω h₀ using hω (k ω) h₀
  have hf : Integrable (fun ω => ∑ l : Fin q, Y l (k ω l.castSucc) ω) P := by
    apply hg.mono' (measurable_index_sum hY hk).aestronglyMeasurable
    filter_upwards [hle] with ω hω
    rw [Real.norm_of_nonneg (Finset.sum_nonneg (fun l _ => hY₀ l (k ω l.castSucc) ω))]
    exact hω
  refine ⟨hf,(integral_mono_ae hf hg hle).trans ?_⟩
  simp only [Pi.add_apply, integral_add (hi.const_mul u) hZ, integral_const_mul]
  exact add_le_add le_rfl hZ'

/-- The fixed-index independence criterion used for the slab envelopes. -/
theorem entropy_independent (hθ : 0 < θ) (hM : 1 ≤ M) (hu : 0 < u) :
    ∃ C : ℝ, 0 < C ∧ ∀ {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
      [IsProbabilityMeasure P] {q : ℕ} (Y : Fin q → ℤ → Ω → ℝ),
      (∀ l i, Measurable (Y l i)) → (∀ l i ω, 0 ≤ Y l i ω) →
      (∀ a : Fin q → ℤ, iIndepFun (fun l => Y l (a l)) P) →
      (∀ l i, (∫⁻ ω, ENNReal.ofReal (Real.exp (θ * Y l i ω)) ∂P) ≤ ENNReal.ofReal M) →
      ∀ k : Ω → Fin (q+1) → ℤ, Measurable k → (∀ᵐ ω ∂P, k ω 0 = 0) →
      Integrable (fun ω => variation (k ω)) P →
      Integrable (fun ω => ∑ l : Fin q, Y l (k ω l.castSucc) ω) P ∧
      (∫ ω, ∑ l : Fin q, Y l (k ω l.castSucc) ω ∂P) ≤
        u * (∫ ω, variation (k ω) ∂P) + C*q := by
  obtain ⟨C,hC,h⟩ := entropy_integral hθ hM hu
  refine ⟨C,hC,?_⟩
  intro Ω _ P _ q Y hY hY₀ hind hmgf
  exact h P Y hY hY₀ (joint_mgf (zero_le_one.trans hM) hY hind hmgf)

/-- The constant for the exceptional-slab indicators is uniform in the
exponential parameter, chosen before the indicator threshold. -/
theorem entropy_scaled :
    ∃ C : ℝ, 0 < C ∧ ∀ b : ℝ, 0 < b → ∀ {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
      [IsProbabilityMeasure P] {q : ℕ} (Y : Fin q → ℤ → Ω → ℝ),
      (∀ l i, Measurable (Y l i)) → (∀ l i ω, 0 ≤ Y l i ω) →
      (∀ a : Fin q → ℤ, iIndepFun (fun l => Y l (a l)) P) →
      (∀ l i, (∫⁻ ω, ENNReal.ofReal (Real.exp (b * Y l i ω)) ∂P) ≤ ENNReal.ofReal 2) →
      ∀ k : Ω → Fin (q+1) → ℤ, Measurable k → (∀ᵐ ω ∂P, k ω 0 = 0) →
      Integrable (fun ω => variation (k ω)) P →
      Integrable (fun ω => ∑ l : Fin q, Y l (k ω l.castSucc) ω) P ∧
      b * (∫ ω, ∑ l : Fin q, Y l (k ω l.castSucc) ω ∂P) ≤
        (∫ ω, variation (k ω) ∂P) + C*q := by
  obtain ⟨C,hC,h⟩ := entropy_integral (θ := 1) (M := 2) (u := 1)
    zero_lt_one (by norm_num) zero_lt_one
  refine ⟨C,hC,?_⟩
  intro b hb Ω _ P _ q Y hY hY₀ hind hmgf k hk hk₀ hi
  have hj := joint_mgf (M := 2) (by norm_num) hY hind hmgf
  let X := fun (l : Fin q) (i : ℤ) (ω : Ω) => b * Y l i ω
  have hs := h P X (fun l i => measurable_const.mul (hY l i))
    (fun l i ω => mul_nonneg hb.le (hY₀ l i ω))
    (fun a => by simpa only [X,one_mul,Finset.mul_sum] using hj a) k hk hk₀ hi
  simp only [X, ← Finset.mul_sum, integral_const_mul, one_mul] at hs
  refine ⟨?_,hs.2⟩
  simpa only [inv_mul_cancel_left₀ hb.ne'] using hs.1.const_mul b⁻¹

end LPP.Record
