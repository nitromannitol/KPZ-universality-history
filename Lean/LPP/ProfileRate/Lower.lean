module

public import LPP.ProfileRate.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Uniform lower bounds without logarithmic losses -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ReportRatio
open Profile Stationary Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R ρ C v c A B d : ℝ}

theorem q_lower (hμ : ConditionB μ) (hR : 0 ≤ R) (h : LocalComparison μ R) :
    ∃ c : ℝ, 0 < c ∧ ∀ {v} (r : Realization μ v), |deriv (simplex μ) v| ≤ R →
      ∀ k : ℕ, 1 ≤ k → c ≤ q r k := by
  obtain ⟨ρ,_,A,hρ,_,hA,hq⟩ := compact_rate hμ hR h
  obtain ⟨c,hc,hl⟩ := δ_lower hμ hR h
  obtain ⟨C,hC,hf⟩ := realization_family hμ hR
  obtain ⟨b,hb,hm⟩ := Density.two_site_lower hμ hC hR
  have ht : Tendsto (fun n : ℕ => A*(n:ℝ)^(-ρ)) atTop (𝓝 0) := by
    simpa using ((tendsto_rpow_neg_atTop hρ.1).comp
      (tendsto_natCast_atTop_atTop (R:=ℝ))).const_mul A
  obtain ⟨N,hN⟩ := eventually_atTop.mp (ht.eventually_le_const (half_pos hc))
  have hlog (n : ℕ) : 0 < Real.log (2+(n:ℝ)) :=
    Real.log_pos (by linarith only [Nat.cast_nonneg (α:=ℝ) n])
  refine ⟨min (c/2) (b/Real.log (2+(N:ℝ))^18),lt_min (half_pos hc)
    (div_pos hb (pow_pos (hlog N) 18)),?_⟩
  intro v r hd k hk
  rcases le_total N k with hn|hn
  · refine (min_le_left ..).trans ?_
    linarith only [hN k hn,hl _ hd,(abs_le.mp (((hq _ hd).2 r rfl _ hk).2)).1]
  obtain ⟨w,s,hs,_,hw⟩ := hf _ hd
  rw [q_eq hμ r s hw.symm hk]
  have hl' := Real.log_le_log (by positivity : (0:ℝ)<2+k) (add_le_add_right (Nat.cast_le.mpr hn) 2)
  refine (min_le_right ..).trans ((div_le_div_of_nonneg_left hb.le (pow_pos (hlog k) 18)
    (pow_le_pow_left₀ (hlog k).le hl' 18)).trans ?_)
  simpa only [q,Int.cast_natCast] using hm s hs.le (hw.symm ▸ hd) k (by omega)

theorem variance_lower (hμ : ConditionB μ) (hR : 0 ≤ R) (h : LocalComparison μ R) :
    ∃ c : ℝ, 0 < c ∧ ∀ {v} (r : Realization μ v), |deriv (simplex μ) v| ≤ R →
      ∀ k : ℤ, 0 < k → c*k ≤ V r.ν (deriv (simplex μ) v) k := by
  obtain ⟨c,hc,hl⟩ := q_lower hμ hR h
  refine ⟨2*c,by positivity,?_⟩
  intro v r hd k hk
  have ha : 2*c*(k.toNat:ℝ) ≤ horizontalVariance μ r.B k.toNat := by
    rw [Variance.variance_eq_sum (q:=q r) (d:=deriv (simplex μ) v)
      (r.busemann.horizontalVariance_zero r.interior) fun _ hj => q_recurrence hμ r hj]
    calc
      _ = ∑ _i ∈ Finset.range k.toNat, 2*c := by simp [mul_comm]
      _ ≤ _ := Finset.sum_le_sum fun i _ => le_add_of_nonneg_of_le (sq_nonneg _)
        (mul_le_mul_of_nonneg_left (hl r hd _ (Nat.succ_pos i)) (by norm_num))
  rw [r.variance_eq,Int.toNat_of_nonneg hk.le,
    show (k.toNat:ℝ) = k by exact_mod_cast Int.toNat_of_nonneg hk.le] at ha
  exact ha

theorem first_lower (hμ : ConditionB μ) (hR : 0 ≤ R) (h : LocalComparison μ R) (hC : 0 < C) :
    ∃ c : ℝ, 0 < c ∧ ∀ {v} (r : Realization μ v), |deriv (simplex μ) v| ≤ R → r.C ≤ C →
      ∀ k : ℤ, 0 < k → c*Real.sqrt k ≤
        ∫ s, |Z (deriv (simplex μ) v) k s| ∂(r.ν : Measure State) := by
  obtain ⟨b,hb,hv⟩ := variance_lower hμ hR h
  refine ⟨Real.sqrt b ^ 3 / (4*C)^2,by positivity,?_⟩
  intro v r hd hr k hk
  have hk' : 0 < (k:ℝ) := by exact_mod_cast hk
  have hi := memLp_Z_two r.maximal k
  rw [r.slope_eq] at hi
  obtain ⟨hi₄,h₄⟩ := Density.integral_abs_Z_four r hr hk
  have he : (Real.sqrt b * Real.sqrt k)^2 ≤ V r.ν (deriv (simplex μ) v) k := by
    rw [mul_pow,Real.sq_sqrt hb.le,Real.sq_sqrt hk'.le]
    exact hv r hd k hk
  refine le_trans ?_ (Density.integral_abs_lower_of_moments (by positivity : 0 < Real.sqrt b * Real.sqrt k)
    (by positivity : 0 < 4*C*Real.sqrt k) hi hi₄ he h₄)
  apply le_of_eq
  field_simp

end LPP.ReportRatio
