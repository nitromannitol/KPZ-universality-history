module

public import LPP.Slab.LocalizationUnion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Extracting one measurable multiplier from simultaneous probability bounds, p. 88 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Slab Real
open scoped Classical

variable {Ω : Type*} [MeasurableSpace Ω] {K C c χ : ℝ}

/-- The exceptional sets need not be measurable. Take measurable supersets
with the same probability, then use the first successful integer threshold. -/
theorem integer_level (ξ : Measure Ω) [IsProbabilityMeasure ξ] (E : ℕ → Set Ω)
    (hc : 0 < c) (hχ : 0 < χ)
    (h : ∀ n : ℕ, 1 ≤ n → ξ.real (E n) ≤ C * exp (-c*(n:ℝ)^χ)) :
    ∃ N : Ω → ℕ, Measurable N ∧ (∀ ω, 1 ≤ N ω) ∧ (∀ᵐ ω ∂ξ, ω ∉ E (N ω)) ∧
      ∀ n : ℕ, 1 ≤ n → ξ.real {ω | n < N ω} ≤ C * exp (-c*(n:ℝ)^χ) := by
  let F := fun n => toMeasurable ξ (E n)
  have hm (n) : MeasurableSet (F n) := measurableSet_toMeasurable ..
  have hf (n) (hn : 1 ≤ n) : ξ.real (F n) ≤ C * exp (-c*(n:ℝ)^χ) := by
    simpa only [F,measureReal_def,measure_toMeasurable] using h n hn
  let B := ⋂ n : ℕ, ⋂ (_ : 1 ≤ n), F n
  have hb : MeasurableSet B := MeasurableSet.iInter (fun n => MeasurableSet.iInter fun _ => hm n)
  have hu : ∀ᵐ ω ∂ξ, ω ∉ B := by
    rw [ae_iff,← measureReal_eq_zero_iff]
    have ht : Tendsto (fun n : ℕ => C * exp (-c*(n:ℝ)^χ)) atTop (𝓝 0) := by
      simpa only [Function.comp_def,neg_mul,mul_zero] using
        (Real.tendsto_exp_neg_atTop_nhds_zero.comp
          (((tendsto_rpow_atTop hχ).comp tendsto_natCast_atTop_atTop).const_mul_atTop hc)
        ).const_mul C
    refine le_antisymm (ge_of_tendsto ht ?_) measureReal_nonneg
    filter_upwards [eventually_ge_atTop 1] with n hn
    refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (hf n hn)
    intro ω hω
    have hbad : ω ∈ B := not_not.mp hω
    exact mem_iInter₂.mp hbad n hn
  let P (ω : Ω) (n : ℕ) := 1 ≤ n ∧ (ω ∉ F n ∨ ω ∈ B)
  have hp (ω) : ∃ n, P ω n := by
    by_cases hω : ω ∈ B
    · exact ⟨1,le_rfl,Or.inr hω⟩
    simp only [B,mem_iInter] at hω
    push Not at hω
    obtain ⟨n,hn,hω⟩ := hω
    exact ⟨n,hn,Or.inl hω⟩
  refine ⟨fun ω => Nat.find (hp ω),measurable_find hp ?_,
    fun ω => (Nat.find_spec (hp ω)).1,?_,?_⟩
  · intro n
    by_cases hn : 1 ≤ n
    · simp only [P,hn,true_and]
      exact (hm n).compl.union hb
    simp [P,hn]
  · filter_upwards [hu] with ω hω
    exact fun hh => (Or.resolve_right (Nat.find_spec (hp ω)).2 hω) (subset_toMeasurable ξ _ hh)
  · intro n hn
    refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (hf n hn)
    intro ω hω
    by_contra hw
    exact (show n < Nat.find (hp ω) from hω).not_ge
      (Nat.find_min' (hp ω) (show P ω n from ⟨hn,Or.inl hw⟩))

/-- A common random factor at every site or path on the same good event. -/
theorem multiplier (ξ : Measure Ω) [IsProbabilityMeasure ξ]
    (P : ℝ → Ω → Prop) (hC : 0 < C) (hc : 0 < c) (hχ : 0 < χ)
    (hP : ∀ ω, ∀ x y : ℝ, x ≤ y → P x ω → P y ω)
    (h : ∀ z : ℝ, 1 ≤ z → ξ.real {ω | ¬ P (K*z) ω} ≤ C * exp (-c*z^χ)) :
    ∃ X : Ω → ℝ, Measurable X ∧ (∀ ω, 1 ≤ X ω) ∧ (∀ᵐ ω ∂ξ, P (X ω) ω) ∧
      ∀ z : ℝ, 0 ≤ z → ξ.real {ω | z < X ω} ≤
        max C (exp c) * exp (-(c / (2*max 1 K)^χ) * z^χ) := by
  obtain ⟨N,hm,hN,ha,ht⟩ := integer_level ξ (fun n => {ω | ¬ P (K*n) ω}) hc hχ
    (fun n hn => h n (by exact_mod_cast hn))
  let X := fun ω => max 1 K * (N ω:ℝ)
  have h₁ : 1 ≤ max 1 K := le_max_left ..
  have hm' := zero_lt_one.trans_le h₁
  refine ⟨X,measurable_const.mul ((measurable_of_countable fun n : ℕ => (n:ℝ)).comp hm),
    fun ω => one_le_mul_of_one_le_of_one_le h₁ (by exact_mod_cast hN ω),?_,?_⟩
  · filter_upwards [ha] with ω hω
    exact hP ω _ _ (mul_le_mul_of_nonneg_right (le_max_right 1 K) (Nat.cast_nonneg (N ω)))
      (not_not.mp hω)
  · refine rescale_stretched_tail (by positivity : 0 < 2*max 1 K) hc hχ
      (fun z => ξ.real {ω | z < X ω}) (fun _ => measureReal_le_one) ?_
    intro z hz
    have hn : 1 ≤ ⌈z⌉₊ := by exact_mod_cast hz.trans (Nat.le_ceil z)
    refine (measureReal_mono ?_ (measure_ne_top _ _)).trans ((ht _ hn).trans ?_)
    · intro ω hω
      change 2 * max 1 K * z < max 1 K * (N ω:ℝ) at hω
      have h₂ : (⌈z⌉₊:ℝ) ≤ 2*z := by linarith only [hz,Nat.ceil_lt_add_one (by linarith : 0 ≤ z)]
      have h₃ : 2*z < (N ω:ℝ) :=
        (mul_lt_mul_iff_right₀ hm').mp (by linarith only [hω])
      exact Nat.cast_lt (α:=ℝ) |>.mp (h₂.trans_lt h₃)
    · refine mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) hC.le
      exact mul_le_mul_of_nonpos_left
        (rpow_le_rpow (zero_le_one.trans hz) (Nat.le_ceil z) hχ.le) (neg_nonpos.mpr hc.le)

end LPP.Layer
