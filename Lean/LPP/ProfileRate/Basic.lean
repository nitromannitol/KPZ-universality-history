module

public import LPP.ReportRatio.Compact
public import LPP.Density.Consequences
public import LPP.Variance.Rate
import Mathlib.Tactic.Linarith

/-! # From initial report estimates to the variance rate, p. 134 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal

namespace LPP.ReportRatio
open Profile Stationary Shape Landscape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {R ρ C v c A B d : ℝ}

def D (μ : Measure ℝ) [IsProbabilityMeasure μ] (d : ℝ) : ℝ := d^2+2*δ μ d

def LocalComparison (μ : Measure ℝ) [IsProbabilityMeasure μ] (R : ℝ) : Prop :=
  ∀ V : ℝ, 0 < V → ∃ (ρ C : ℝ) (k₀ : ℕ), ρ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < C ∧
    ∀ {v} (r : Realization μ v), r.p ∈ Icc (label μ (-R)) (label μ R) → r.C ≤ V →
    ∀ k : ℕ, k₀ ≤ k → ∀ j ∈ Icc k (k^2), |q r k-q r j| ≤ C*(k:ℝ)^(-ρ)

theorem directional_rate (hμ : ConditionB μ) (hR : 0 ≤ R) (h : LocalComparison μ R)
    (hv : v ∈ Ioo (0:ℝ) 1) (hd : |deriv (simplex μ) v| ≤ R) :
    DirectionalRate μ v (D μ (deriv (simplex μ) v)) := by
  obtain ⟨ρ,_,A,hρ,_,hA,hq⟩ := compact_rate hμ hR h
  obtain ⟨r⟩ := realization_exists hμ hv
  exact r.rate_of_mass_convergence hμ hA hρ.1 (fun _ hk => ((hq _ hd).2 r rfl _ hk).2)

theorem variance_approx (hμ : ConditionB μ) (hR : 0 ≤ R) (h : LocalComparison μ R) :
    ∃ ρ C : ℝ, ρ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < C ∧
    ∀ {v} (r : Realization μ v), |deriv (simplex μ) v| ≤ R →
      ∀ k : ℕ, 1 ≤ k → |horizontalVariance μ r.B k / (k:ℝ) - D μ (deriv (simplex μ) v)| ≤
        C * (k:ℝ)^(-ρ) := by
  obtain ⟨ρ,_,A,hρ,_,hA,hq⟩ := compact_rate hμ hR h
  have hρ' : ρ < 1 := by linarith only [hρ.2]
  refine ⟨ρ,2*A/(1-ρ),hρ,div_pos (mul_pos zero_lt_two hA) (sub_pos.mpr hρ'),?_⟩
  intro v r hd k hk
  exact Variance.variance_rate_error (V:=horizontalVariance μ r.B) (q:=q r)
    hA hρ.1 hρ' (r.busemann.horizontalVariance_zero r.interior)
    (fun _ hu => q_recurrence hμ r hu) (fun _ hu => ((hq _ hd).2 r rfl _ hu).2) k hk

theorem δ_lower (hμ : ConditionB μ) (hR : 0 ≤ R) (h : LocalComparison μ R) :
    ∃ c : ℝ, 0 < c ∧ ∀ d : ℝ, |d| ≤ R → c ≤ δ μ d := by
  obtain ⟨ρ,_,A,hρ,_,hA,hq⟩ := compact_rate hμ hR h
  obtain ⟨C,hC,hf⟩ := realization_family hμ hR
  obtain ⟨b,hb,hl⟩ := Density.two_site_lower hμ hC hR
  obtain ⟨ε,hε,he⟩ := Variance.exists_uniform_delta_lower hb hA hρ.1
  refine ⟨ε,hε,?_⟩
  intro d hd
  obtain ⟨v,r,hr,_,hd'⟩ := hf d hd
  refine he (q r) _ ?_ (fun _ hk => ((hq _ hd).2 r hd' _ hk).2)
  intro k hk
  simpa only [q,Int.cast_natCast] using hl r hr.le (hd'.symm ▸ hd) k (by omega)

theorem D_bounds (hμ : ConditionB μ) (hR : 0 ≤ R) (h : LocalComparison μ R) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ d : ℝ, |d| ≤ R → d^2+c ≤ D μ d ∧ D μ d ≤ C := by
  obtain ⟨_,B,_,_,hB,_,hb⟩ := compact_rate hμ hR h
  obtain ⟨c,hc,hc'⟩ := δ_lower hμ hR h
  refine ⟨2*c,R^2+2*B,by positivity,by positivity,?_⟩
  intro d hd
  have hl := pow_le_pow_left₀ (abs_nonneg _) hd 2
  rw [sq_abs] at hl
  unfold D
  constructor <;> linarith only [hl,(hb d hd).1,hc' d hd]

end LPP.ReportRatio
