module

public import LPP.Directional.LocationMoment
public import LPP.Slab.Localization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Fourth moments from the localization estimate, pp. 79–80 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Real

variable {c C χ : ℝ}

/-- Choose shells with endpoints n^k where kχ is at least one. -/
theorem tail_levels (hc : 0 < c) (C : ℝ) (hχ : 0 < χ) :
    ∃ k : ℕ, 0 < k ∧ 1 ≤ (k:ℝ)*χ ∧
      Summable (fun n : ℕ => ((n:ℝ)+1)^(4*k) * (max 1 C * exp (-c*n))) := by
  obtain ⟨k,hk⟩ := exists_nat_gt (1/χ)
  have hk' := (div_lt_iff₀ hχ).mp hk
  refine ⟨k,(Nat.cast_pos (α := ℝ)).mp ((by positivity : 0 < 1/χ).trans hk),hk'.le,?_⟩
  have h := (summable_nat_add_iff 1).mpr (Real.summable_pow_mul_exp_neg_nat_mul (4*k) hc)
  refine (h.mul_right (max 1 C * exp c)).congr fun n => ?_
  rw [Nat.cast_add, Nat.cast_one, show -c * ((n : ℝ) + 1) = -c * n + -c by ring, exp_add]
  calc
    _ = ((n : ℝ) + 1)^(4*k) * (max 1 C * exp (-c*n)) * (exp (-c) * exp c) := by ring
    _ = _ := by rw [← exp_add,neg_add_cancel,exp_zero,mul_one]

private theorem power_level {k : ℕ} (hk : 0 < k) {x : ℝ} (hx : 0 < x) :
    ∃ n : ℕ, (n:ℝ)^k < x ∧ x ≤ ((n:ℝ)+1)^k := by
  have he : ∃ n : ℕ, x ≤ (n:ℝ)^k := by
    obtain ⟨n,hn⟩ := exists_nat_gt (max x 1)
    exact ⟨n,((le_max_left ..).trans hn.le).trans
      (le_self_pow₀ ((le_max_right ..).trans hn.le) hk.ne')⟩
  let N := Nat.find he
  have hu : x ≤ (N:ℝ)^k := Nat.find_spec he
  have hn : N ≠ 0 := by
    intro hz
    rw [hz,Nat.cast_zero,zero_pow hk.ne'] at hu
    exact hx.not_ge hu
  obtain ⟨n,hN⟩ := Nat.exists_eq_succ_of_ne_zero hn
  have hl : n < Nat.find he := show n < N by omega
  rw [hN,Nat.cast_succ] at hu
  exact ⟨n,lt_of_not_ge (Nat.find_min he hl),hu⟩

/-- Uniform integrability of the fourth power follows by grouping the
values between consecutive k-th powers. The variable is normalized. -/
theorem fourth_of_stretched (hc : 0 < c) (C : ℝ) (hχ : 0 < χ) :
    ∃ M : ℝ, 0 < M ∧ ∀ {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
      [IsProbabilityMeasure P] (X : Ω → ℝ), Measurable X →
      (∀ z : ℝ, 1 ≤ z → P.real {ω | z < |X ω|} ≤ C * exp (-c * z^χ)) →
      Integrable (fun ω => X ω ^ 4) P ∧ (∫ ω, X ω ^ 4 ∂P) ≤ M := by
  obtain ⟨k,hk,hkχ,hs⟩ := tail_levels hc C hχ
  let b (n : ℕ) := ((n:ℝ)+1)^(4*k)
  let M := ∑' n : ℕ, b n * (max 1 C * exp (-c*n))
  have hb (n) : 0 ≤ b n := by unfold b; positivity
  have hM : 0 ≤ M := tsum_nonneg fun n => mul_nonneg (hb n) (by positivity)
  refine ⟨M+1,by positivity,?_⟩
  intro Ω inst P hP X hX ht
  let E (n : ℕ) := {ω | (n:ℝ)^k < |X ω|}
  let g (n : ℕ) := (E n).indicator fun _ => ENNReal.ofReal (b n)
  have hE (n : ℕ) : MeasurableSet (E n) :=
    measurableSet_lt measurable_const (continuous_abs.measurable.comp hX)
  have hg (n : ℕ) : Measurable (g n) := measurable_const.indicator (hE n)
  have hp (n : ℕ) : P.real (E n) ≤ max 1 C * exp (-c*n) := by
    rcases n.eq_zero_or_pos with rfl | hn
    · simp
    have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast hn
    have hu : (n:ℝ) ≤ ((n:ℝ)^k)^χ := by
      rw [← Real.rpow_natCast_mul (Nat.cast_nonneg _)]
      exact Real.self_le_rpow_of_one_le hn' hkχ
    refine (ht _ (one_le_pow₀ hn')).trans ?_
    exact mul_le_mul (le_max_right ..) (exp_le_exp.mpr (by nlinarith only [hc,hu]))
      (exp_pos _).le (zero_le_one.trans (le_max_left ..))
  have hl : (∫⁻ ω, ENNReal.ofReal (X ω ^ 4) ∂P) ≤ ENNReal.ofReal M := by
    have h (ω : Ω) : ENNReal.ofReal (X ω ^ 4) ≤ ∑' n, g n ω := by
      by_cases hz : X ω = 0
      · simp [hz]
      obtain ⟨n,hn,hu⟩ := power_level hk (abs_pos.mpr hz)
      refine le_trans ?_ (le_tsum (fun n => g n ω) n)
      dsimp only [g]
      rw [indicator_of_mem (show ω ∈ E n from hn)]
      apply ENNReal.ofReal_le_ofReal
      rw [show X ω ^ 4 = |X ω| ^ 4 by rw [Even.pow_abs (by decide : Even 4)]]
      unfold b
      rw [Nat.mul_comm, pow_mul]
      exact pow_le_pow_left₀ (abs_nonneg _) hu _
    refine (lintegral_mono h).trans ?_
    unfold M b
    rw [lintegral_tsum fun n => (hg n).aemeasurable,
        ENNReal.ofReal_tsum_of_nonneg (fun _ => by positivity) hs]
    refine tsum_le_tsum fun n => ?_
    dsimp only [g]
    rw [lintegral_indicator_const (hE n), ← ofReal_measureReal (measure_ne_top _ _),
      ← ENNReal.ofReal_mul (hb n)]
    exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left (hp n) (hb n))
  have hpos : 0 ≤ᵐ[P] fun ω => X ω ^ 4 := ae_of_all _ (fun ω => by
    change 0 ≤ X ω ^ 4
    positivity)
  have hme : AEStronglyMeasurable (fun ω => X ω ^ 4) P := (hX.pow_const 4).aestronglyMeasurable
  refine ⟨⟨hme,(hasFiniteIntegral_iff_ofReal hpos).mpr (hl.trans_lt ENNReal.ofReal_lt_top)⟩,?_⟩
  rw [integral_eq_lintegral_of_nonneg_ae hpos hme]
  exact (ENNReal.toReal_le_of_le_ofReal hM hl).trans (le_add_of_nonneg_right zero_le_one)

end LPP.Record
