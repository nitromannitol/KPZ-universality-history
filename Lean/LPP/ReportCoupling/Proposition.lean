module

public import LPP.ReportCoupling.Mean
public import LPP.ReportCoupling.Backward

import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Comparison of initial density ratios by adaptive coupling -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Classical ENNReal MeasureTheory ProbabilityTheory

namespace LPP.ReportCoupling
open ReportGrid Reports ReportRatio ReportLaw ReportAges Refinements
open BlockDensity (ArrayEnv)
open ReportMarks (Data)
open OrderedTests (many)


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {x x' : Model μ} {G : ℕ → Grid}
    {V V' : ℕ → Set Report} {m l i j : ℕ} {U ε δ c τ : ℝ}

open scoped Topology

theorem exists_rate (hc : 0 < c) (l : ℕ) :
    ∃ τ : ℝ, 0 < τ ∧ Real.exp (τ*l)*(1-c) ≤ 1 := by
  have ht : Continuous (fun t : ℝ => Real.exp (t*l)*(1-c)) := by fun_prop
  have he : ∀ᶠ t : ℝ in 𝓝[>] 0, Real.exp (t*l)*(1-c) < 1 := by
    apply (ht.continuousWithinAt.tendsto.eventually (gt_mem_nhds _))
    simpa using hc
  obtain ⟨t,hh,ht⟩ := (he.and self_mem_nhdsWithin).exists
  exact ⟨t,ht,hh.le⟩

private theorem initial {P Q : Measure Report} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    {f g d e : Report → ℝ} {B : ℝ} (hf : Integrable f P) (hg : Integrable g Q)
    (hd : Integrable d P) (he : Integrable e Q)
    (h : ∀ᵐ z ∂P.prod Q, d z.1 + e z.2 ≤ 2*min (f z.1) (g z.2) + B) :
    ∫ z, |f z.1 - g z.2| ∂P.prod Q ≤
      ((∫ y, f y ∂P) - (∫ y, d y ∂P)) + ((∫ y, g y ∂Q) - (∫ y, e y ∂Q)) + B := by
  have h₁ := hf.comp_fst Q
  have h₂ := hg.comp_snd P
  have h₃ := hd.comp_fst Q
  have h₄ := he.comp_snd P
  trans ∫ z, (f z.1 - d z.1) + (g z.2 - e z.2) + B ∂P.prod Q
  · refine integral_mono_ae (h₁.sub h₂).abs
      (((h₁.sub h₃).add (h₂.sub h₄)).add (integrable_const B)) ?_
    filter_upwards [h] with z hz
    exact abs_le.mpr ⟨by linarith only [hz,min_le_left (f z.1) (g z.2)],
      by linarith only [hz,min_le_right (f z.1) (g z.2)]⟩
  erw [integral_add ((h₁.sub h₃).add (h₂.sub h₄)) (integrable_const B),
    integral_add (h₁.sub h₃) (h₂.sub h₄),integral_sub h₁ h₃,integral_sub h₂ h₄]
  simp only [integral_fun_fst,integral_fun_snd,probReal_univ,
    integral_const,smul_eq_mul,one_mul,le_refl]

/-- The adaptive comparison uses simultaneous eligibility at either end.
The last lag-many levels and both exceptional histories are included in
the allowance. No conditioning on the eventual number of trials is used. -/
theorem comparison (b : Band x G V m U ε δ) (b' : Band x' G V' m U ε δ)
    (hc : Common x x' G V V' m l c) (hl : 0 < l) (hm : 4*l ≤ m)
    (hU : 0 ≤ U) (hτ : 0 < τ) (hr : Real.exp (τ*l)*(1-c) ≤ 1) :
    (∫ z, |x.Y (G 0) z.1 - x'.Y (G 0) z.2| ∂(x.P (G 0)).prod (x'.P (G 0))) ≤
      4*ε + 2*U*(δ + Real.exp (-τ*m/4)) := by
  have hi : 0 < m := by omega
  have h := backward b b' hc hl hm hU hτ hr 0 hi
  refine le_trans (initial (B:=2*U*Real.exp (-τ*m/4))
    (x.integrable_Y (b.ready 0 hi)) (x'.integrable_Y (b'.ready 0 hi))
    (b.integrable_value hi) (b'.integrable_value hi) ?_) ?_
  swap
  · linarith only [b.mean_shortfall hi hU,b'.mean_shortfall hi hU]
  filter_upwards [h] with z hz
  have he : allowance x x' G V V' m l τ U 0 z = 2*U*Real.exp (-τ*m/4) := by
    simp [allowance,past]
    ring_nf
    exact Or.inl trivial
  rwa [Paid,he] at hz

end LPP.ReportCoupling
