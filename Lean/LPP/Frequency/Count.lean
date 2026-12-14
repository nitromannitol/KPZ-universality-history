module

public import LPP.Frequency.CountGrowth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Linear frequency of records in proportional windows, (6.19), p. 83 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Frequency
open LowerTail Slab Real
open scoped Classical

private theorem log_window_error {u v c C : ℝ} (hu : 0 < u) (huv : u < v)
    (hc : 0 < c) (hC : 0 < C) :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      c*(v-u)/2*N ≤ c*((⌊v*N⌋₊:ℝ)-(⌊u*N⌋₊:ℝ)) - C*log (2+(⌊v*N⌋₊:ℝ)) := by
  have hv := hu.trans huv
  have hd := sub_pos.mpr huv
  let ε := c*(v-u)/4
  have he : 0 < ε := by unfold ε; positivity
  have ht := tendsto_atTop_add_const_left _ 2
    ((tendsto_natCast_atTop_atTop (R := ℝ)).const_mul_atTop hv)
  have hl := ht.eventually (isLittleO_log_id_atTop.bound
    (show 0 < ε / (C*(2+v)) by positivity))
  obtain ⟨M,hM⟩ := eventually_atTop.mp hl
  obtain ⟨K,hK⟩ := exists_nat_gt (c/ε)
  refine ⟨max 1 (max M K),?_⟩
  intro N hN
  have hn : (1:ℝ) ≤ N := by exact_mod_cast (show 1 ≤ N by omega)
  have hk : c ≤ ε*N := by
    rw [mul_comm,← div_le_iff₀ he]
    exact hK.le.trans (Nat.cast_le.mpr (by omega))
  have hb := hM N (by omega)
  simp only [id_eq,Real.norm_eq_abs,abs_of_pos (show 0 < 2+v*N by positivity)] at hb
  have hx : C*log (2+(⌊v*N⌋₊:ℝ)) ≤ ε*N := by
    have h₁ := log_le_log (by positivity : 0 < 2+(⌊v*N⌋₊:ℝ))
      (add_le_add le_rfl (Nat.floor_le (show 0 ≤ v*N by positivity)))
    have h₂ : 2+v*N ≤ (2+v)*N := by linarith
    calc
      _ ≤ C * (ε / (C*(2+v)) * ((2+v)*N)) := mul_le_mul_of_nonneg_left
        ((h₁.trans (le_abs_self _)).trans (hb.trans
          (mul_le_mul_of_nonneg_left h₂ (by positivity)))) hC.le
      _ = _ := by field_simp
  have hy := mul_le_mul_of_nonneg_left (Nat.floor_le (show 0 ≤ u*N by positivity)) hc.le
  have hz := mul_le_mul_of_nonneg_left (Nat.lt_floor_add_one (v*N)).le hc.le
  unfold ε at hk hx
  linarith only [hk,hx,hy,hz]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ a u v : ℝ}

theorem count_records (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha : a ∈ Ioo (0:ℝ) (1/3)) (hu : 0 < u) (huv : u < v) :
    ∃ k : ℝ, 0 < k ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → ∀ p ∈ Icc p₀ p₁,
      k*N ≤ ((((Finset.Icc ⌈u*N⌉₊ ⌊v*N⌋₊).filter (· ∈ records μ p a)).card) : ℝ) := by
  obtain ⟨c,C,hc,hC,h⟩ := running_lower hμ hp₀ hI ha
  obtain ⟨N₀,h₀⟩ := log_window_error hu huv hc hC
  have h4 : 0 < log 4 := log_pos (by norm_num)
  have hd := sub_pos.mpr huv
  refine ⟨c*(v-u)/2/log 4,by positivity,N₀,?_⟩
  intro N hN p hp
  have hm : ⌊u*N⌋₊ ≤ ⌊v*N⌋₊ :=
    Nat.floor_mono (mul_le_mul_of_nonneg_right huv.le (Nat.cast_nonneg _))
  have hb := ((h₀ N hN).trans (h p hp _ _ hm)).trans
    (running_upper hμ (hp₀.trans_le hp.1) ha.1.le hm)
  rw [div_mul_eq_mul_div,div_le_iff₀ h4,mul_comm _ (log 4)]
  refine hb.trans (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (Finset.card_le_card ?_)) h4.le)
  intro i hi
  obtain ⟨hmi,hr⟩ := Finset.mem_filter.mp hi
  obtain ⟨hi₁,hi₂⟩ := Finset.mem_Ioc.mp hmi
  exact Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr
    ⟨Nat.ceil_le.mpr ((Nat.floor_lt (by positivity : 0 ≤ u*N)).mp hi₁).le,hi₂⟩,hr⟩

end LPP.Frequency
