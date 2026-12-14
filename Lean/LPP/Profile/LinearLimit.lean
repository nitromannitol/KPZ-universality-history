module

public import LPP.Profile.LinearError
public import LPP.Profile.RemoteRate
public import LPP.Profile.FiniteTranslation
import Mathlib.Tactic.Linarith

/-!
# The linear-test limit, variance recurrence and mass tail, pp. 53 and 59

The constant in the remote bound is uniform in the slope interval,
the stationary law with the given maximal estimate, the sites and the
lift. In particular, the identities below need no limit hypothesis.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal

namespace LPP.Profile
open Stationary Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {C D v : ℝ}

theorem remote_linear (hμ : ConditionB μ) (hC : 0 < C) (hD : 0 ≤ D) :
    ∃ B : ℝ, 0 < B ∧ ∀ {p : ℝ} {ν : ProbabilityMeasure State},
      (∫ t, t ∂μ) < p → |Shape.slope μ p| ≤ D →
      RecoveringLaw (iidLaw μ) ν → MaxBound μ p ν C →
      ∀ {k : ℤ} {n : ℕ} {a : ℝ}, 0 < k → 8*k ≤ (n:ℤ) → |a| ≤ 1/8 →
        |M ν k n a (Tk (Shape.slope μ p) k)| ≤ B*k*(n:ℝ)^(-remoteExponent) := by
  obtain ⟨R,hR,h⟩ := gradient_control hμ hC hD
  obtain ⟨N,hN⟩ := eventually_atTop.mp h
  have hF := oscillationConstant_pos hC.le hD (show 1 ≤ (2:ℝ) by norm_num)
  let A := 4*R*oscillationConstant C D 2 + 2*C*R + 2*C*oscillationConstant C D 2
  have hA : 0 < A := by unfold A; positivity
  obtain ⟨B,hB,hb⟩ := remote_rate_uniform D hC.le hA N
  refine ⟨B,hB,?_⟩
  intro p ν hp hd hν hmax k n a hk hkn ha
  refine hb hν hmax hd hk hkn ha ?_
  intro hn L hL hLn
  exact linear_test_error hμ hν hmax hC.le hd hR.le (hN n hn hp hd hν hmax) hk hkn ha hL hLn

namespace Realization

variable (r : Realization μ v) (hμ : ConditionB μ) {k : ℤ} {a : ℝ}
include hμ

theorem linear_bound :
    ∃ B : ℝ, 0 < B ∧ ∀ {k : ℤ} {n : ℕ} {a : ℝ}, 0 < k → 8*k ≤ (n:ℤ) → |a| ≤ 1/8 →
      |M r.ν k n a (Tk (deriv (simplex μ) v) k)| ≤ B*k*(n:ℝ)^(-remoteExponent) := by
  rw [← r.slope_eq]
  obtain ⟨B,hB,h⟩ := remote_linear hμ r.constant_pos (abs_nonneg (Shape.slope μ r.p))
  exact ⟨B,hB,h r.label_gt le_rfl r.law r.maximal⟩

theorem linear_tendsto (hk : 0 < k) (ha : |a| ≤ 1/8) :
    Tendsto (fun n => M r.ν k n a (Tk (deriv (simplex μ) v) k)) atTop (𝓝 0) := by
  obtain ⟨_,_,h⟩ := r.linear_bound hμ
  exact tendsto_M_Tk_of_rate fun _ hn => h hk hn ha

theorem linear_zero (k : ℤ) (hk : 0 < k) :
    Tendsto (fun n => M r.ν k n 0 (Tk (deriv (simplex μ) v) k)) atTop (𝓝 0) :=
  r.linear_tendsto hμ hk (by norm_num)

theorem mass_finite (i j : ℤ) : Dij μ r.ν i j (fun _ => 1) ≠ ∞ :=
  r.finite_mass hμ (r.linear_zero hμ) i j

/-- (4.7) for arbitrary ordered sites. -/
theorem variance_recurrence {i j : ℤ} (hij : i < j) :
    V r.ν (deriv (simplex μ) v) (j-i) - V r.ν (deriv (simplex μ) v) (j-i-1) =
      deriv (simplex μ) v ^ 2 + 2 * (Dij μ r.ν i j (fun _ => 1)).toReal := by
  rw [Dij_one_zero r.law μ i j]
  have h := sub_pos.mpr hij
  exact (r.variance_step hμ h (r.linear_zero hμ _ h)).2

/-- Quantitative tail of the measure in (4.7) and positive-lift estimate
(4.9), with a single constant over bounded families of realizations. -/
theorem tail_and_lift (hC : 0 < C) (hD : 0 ≤ D) :
    ∃ B : ℝ, 0 < B ∧ ∀ {v : ℝ} (r : Realization μ v),
      r.C ≤ C → |deriv (simplex μ) v| ≤ D →
      (∀ {i j : ℤ} {n : ℕ}, i < j → 8*(j-i) ≤ (n:ℤ) →
        remoteMass μ r.ν i j n ≤ ENNReal.ofReal (B * (j-i : ℤ) * (n:ℝ)^(-remoteExponent))) ∧
      (∀ {k : ℤ} {n : ℕ} {a : ℝ}, 0 < k → 8*k ≤ (n:ℤ) → a ∈ Icc (0:ℝ) (1/8) →
        ((deriv (simplex μ) v + a)^2 - V r.ν (deriv (simplex μ) v) k +
          V r.ν (deriv (simplex μ) v) (k-1)) / 2 ≤
          B*k*(n:ℝ)^(-remoteExponent) +
          ∑ s ∈ Finset.range n, ∑ x ∈ Finset.Icc (-(s:ℤ)) 0,
            ∫ α in (0:ℝ)..a, ∫ β in (0:ℝ)..α, boostProb r.ν s x k α β) := by
  obtain ⟨B,hB,h⟩ := remote_linear hμ hC hD
  refine ⟨B,hB,?_⟩
  intro v s hs hd
  rw [← s.slope_eq] at hd
  have hb := @h s.p s.ν s.label_gt hd s.law (s.maximal.mono hs)
  rw [s.slope_eq] at hb
  constructor
  · intro i j n hij hn
    have hk := sub_pos.mpr hij
    rw [s.tail_eq hμ i j hij (s.linear_zero hμ _ hk)]
    exact ENNReal.ofReal_le_ofReal ((neg_le_abs _).trans (@hb _ _ 0 hk hn (by norm_num)))
  · intro k n a hk hn ha
    have h' : |a| ≤ 1/8 := by rw [abs_of_nonneg ha.1]; exact ha.2
    exact (s.finite_lift hμ hk ha.1 n).trans
      (add_le_add_left ((le_abs_self _).trans (@hb _ _ _ hk hn h')) _)

/-- Only the mass lower bound and the convergence rate from later
sections remain to identify the asymptotic variance. -/
theorem rate {δ c A ρ : ℝ} (hc : 0 < c) (hA : 0 < A) (hρ : 0 < ρ)
    (hlower : ∀ l : ℕ, 1 ≤ l → c / Real.log (2 + (l : ℝ)) ^ 18 ≤
      (Dij μ r.ν 0 l (fun _ => 1)).toReal)
    (herror : ∀ l : ℕ, 1 ≤ l →
      |(Dij μ r.ν 0 l (fun _ => 1)).toReal - δ| ≤ A * (l : ℝ) ^ (-ρ)) :
    Landscape.DirectionalRate μ v (deriv (simplex μ) v ^ 2 + 2 * δ) :=
  r.rate_of_mass_bounds hμ (r.linear_zero hμ) hc hA hρ hlower herror

end Realization
end LPP.Profile
