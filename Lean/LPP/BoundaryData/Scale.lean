module

public import LPP.BoundaryData.Realize
public import LPP.ReportAges.Time
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Time and score margins at the two families of retained indices -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Filter Frequency Slab ReportAges

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ α K γ ζ L : ℝ}
    {j n : ℕ} {g : Grid} {c : Cell} {O : Source}

theorem cost_log (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hζ : 0 < ζ) (hL : 0 < L) :
    ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ r ∈ records μ p α,
      ζ*(Nat.log 2 n:ℝ) ≤ r → 2*(1+L*(1+Real.log n)) ≤ F μ p r := by
  obtain ⟨B,hB,hrec⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨d,C,hd,hC,hdc⟩ := dyadic_record_upper hμ hp₀ hI hα hB
  obtain ⟨c,_,hc,_,h₀⟩ := LowerTail.scale_bounds hμ hp₀ hI
  let a := ζ*d*α/2
  have hα' := hα.1
  have ha : 0 < a := by unfold a; positivity
  have hpow := SeparationPosition.score_threshold ha
    (show 0 < 4*C*(1+L)/c by positivity)
  filter_upwards [eventually_ge_atTop 2,
    tendsto_natCast_atTop_atTop.eventually hpow] with n hn he
  intro p hp r hr hζr
  have hh := hrec p hp ⟨hα.1.le,hα.2.le⟩ hr
  have hm := (hdc p hp hh 0 (Nat.zero_le r)).1
  rw [Nat.cast_zero,sub_zero,neg_mul,Real.rpow_neg (by norm_num : (0:ℝ) ≤ 2),← div_eq_mul_inv,
    div_le_div_iff₀ (F_pos hμ (hp₀.trans_le hp.1) r) (by positivity)] at hm
  have hf : c ≤ F μ p 0 := (h₀ p hp (dyadic_pos 0) (dyadic_pos 0) le_rfl).1
  have hbase : (n:ℝ)^a ≤ (2:ℝ)^(d*α*r) := by
    let N := Nat.log 2 n
    have hN : 1 ≤ N := Nat.le_log_of_pow_le (by decide) (by simpa using hn)
    have hu : n ≤ 2^(2*N) := (Nat.lt_pow_succ_log_self (by decide : 1<2) n).le.trans
      (Nat.pow_le_pow_right (by decide) (by change N+1 ≤ 2*N; omega))
    refine (Real.rpow_le_rpow (by positivity : 0 ≤ (n:ℝ))
      (show (n:ℝ) ≤ (2:ℝ)^(2*N) by exact_mod_cast hu) ha.le).trans ?_
    rw [← Real.rpow_natCast,← Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2)]
    refine Real.rpow_le_rpow_of_exponent_le (by norm_num) ?_
    push_cast
    unfold N a
    linarith only [mul_le_mul_of_nonneg_left hζr (show 0 ≤ d*α by positivity)]
  have hlog := Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ n) : 1 ≤ (n:ℝ))
  apply le_of_mul_le_mul_left _ hC
  refine le_trans ?_ ((mul_le_mul hf hbase (by positivity) (hc.le.trans hf)).trans hm)
  rw [div_mul_eq_mul_div,div_le_iff₀ hc] at he
  nlinarith only [he,mul_nonneg hC.le hlog]

/-- The wider band of ages n^(K+1) leaves room for the auxiliary cuts
and the estimates of the terminal heights. -/
theorem span_age (hn : 2 ≤ n) (hK : 1 ≤ K)
    (hg : g.Valid) (hT : 16*g.T ≤ (n:ℤ)) (hc : point O ∈ g.cell c)
    (hl : n ≤ O.1+1) (hu : (O.1:ℝ) ≤ (n:ℝ)^(K+1)) :
    Span g c (-startAge n K) n ∧ -(g.bottom c:ℝ) ≤ (n:ℝ)^(K+2) := by
  have hn' : (2:ℝ) ≤ n := by exact_mod_cast hn
  have hn₀ : 0 < (n:ℝ) := by positivity
  have hw : (n:ℝ) ≤ (n:ℝ)^(K+1) :=
    Real.self_le_rpow_of_one_le (by linarith) (by linarith)
  have hh : (O.1:ℝ)+n ≤ (n:ℝ)^(K+2) := by
    rw [show K+2 = K+1+1 by ring,Real.rpow_add hn₀,Real.rpow_one]
    nlinarith only [hu,hw,mul_le_mul_of_nonneg_left hn'
      (show 0 ≤ (n:ℝ)^(K+1) by positivity)]
  have h₀ : (O.1:ℤ)+n ≤ startAge n K := by
    have he := hh.trans (Real.rpow_le_rpow_of_exponent_le (by linarith) (by linarith : K+2 ≤ K+4))
    unfold startAge
    exact_mod_cast he.trans (Int.le_ceil _)
  have h₁ := abs_le.mp (hg.s_le_T hc)
  rw [Grid.s,layer_point] at h₁
  have h₂ := hg.time
  refine ⟨⟨by unfold lower; omega,by unfold upper; omega,by omega⟩,le_trans ?_ hh⟩
  exact_mod_cast (by unfold Grid.bottom; omega : -g.bottom c ≤ (O.1:ℤ)+n)

end LPP.BoundaryData
