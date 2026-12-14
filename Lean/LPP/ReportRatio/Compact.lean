module

public import LPP.ReportRatio.Tests
public import LPP.ReportRatio.Rate
public import LPP.Profile.Proposition
import Mathlib.Tactic.Linarith

/-! # Comparison with the common limit and boundedness on compact slope intervals -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

open Profile Shape Landscape ProbabilityTheory
open scoped Topology
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v w d C ρ : ℝ}

variable {x : Model μ} {g : Grid} {η ε M D B : ℝ} {f : Report → ℝ}

theorem Bounds.deviation (h : Bounds x g M ε)
    (hη : ∫ y, |x.Y g y-q x.r x.k| ∂x.P g ≤ η)
    (hd : |q x.r x.k-δ μ (deriv (simplex μ) x.v)| ≤ D) :
    ∫ y, |x.Y g y-δ μ (deriv (simplex μ) x.v)| ∂x.P g ≤ η+D := by
  let a := δ μ (deriv (simplex μ) x.v)
  have hi := x.integrable_Y h.ready
  have hj : Integrable (fun y => |x.Y g y-q x.r x.k|) (x.P g) :=
    (hi.sub (integrable_const _)).abs
  refine le_trans (integral_mono (hi.sub (integrable_const _)).abs
    (hj.add (integrable_const |q x.r x.k-a|)) (fun _ => abs_sub_le _ _ _)) ?_
  simp only [Pi.add_apply]
  rw [integral_add hj (integrable_const _),integral_const,probReal_univ,one_smul]
  exact add_le_add hη hd

theorem Bounds.test_δ (h : Bounds x g M ε)
    (hη : ∫ y, |x.Y g y-q x.r x.k| ∂x.P g ≤ η)
    (hd : |q x.r x.k-δ μ (deriv (simplex μ) x.v)| ≤ D)
    (hf : Measurable f) (hC : 0 ≤ C) (hb : ∀ y, |f y| ≤ C) :
    |(∫ z, f (x.alt g z) ∂truncated μ x.r.ν x.root x.n x.k x.K) -
      δ μ (deriv (simplex μ) x.v)*(∫ s, f (x.obs g s) ∂(x.r.ν : Measure State))| ≤
      (η+D+ε)*C :=
  h.test_actual (h.deviation hη hd) hf hC hb

/-- Uniformity over all slopes follows by choosing realizations with a
common maximal constant. The conclusion for q then transfers to every
other realization, irrespective of its own maximal constant. -/
theorem compact_rate (hμ : ConditionB μ) (hD : 0 ≤ D)
    (h : ∀ V : ℝ, 0 < V → ∃ (ρ C : ℝ) (k₀ : ℕ), ρ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < C ∧
      ∀ {v} (r : Realization μ v), r.p ∈ Icc (label μ (-D)) (label μ D) → r.C ≤ V →
      ∀ k : ℕ, k₀ ≤ k → ∀ j ∈ Icc k (k^2), |q r k-q r j| ≤ C*(k:ℝ)^(-ρ)) :
    ∃ ρ B A : ℝ, ρ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < B ∧ 0 < A ∧
      ∀ d : ℝ, |d| ≤ D → δ μ d ≤ B ∧
      ∀ {v} (r : Realization μ v), deriv (simplex μ) v = d →
      ∀ k : ℕ, 1 ≤ k → q r k ≤ B ∧ |q r k-δ μ d| ≤ A*(k:ℝ)^(-ρ) := by
  obtain ⟨V,hV,hf⟩ := realization_family hμ hD
  obtain ⟨ρ,C,k₀,hρ,hC,hq⟩ := h V hV
  obtain ⟨B,A,hB,hA,hu⟩ := uniform_rate hμ hρ.1 hC V k₀
  refine ⟨ρ,B,A,hρ,hB,hA,?_⟩
  intro d hd
  obtain ⟨v,r,hr,hp,he⟩ := hf d hd
  have hl := (strictMono_label hμ).monotone
  have hlabel : r.p ∈ Icc (label μ (-D)) (label μ D) := by
    rw [hp]
    exact ⟨hl (abs_le.mp hd).1,hl (abs_le.mp hd).2⟩
  obtain ⟨_,hδ,hm⟩ := hu r hr.le (hq r hlabel hr.le)
  rw [he] at hδ hm
  refine ⟨hδ,?_⟩
  intro w s hs k hk
  rw [q_eq hμ s r (hs.trans he.symm) hk]
  exact hm k hk

end LPP.ReportRatio
