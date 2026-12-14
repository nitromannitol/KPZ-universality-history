module

public import LPP.ReportRatio.Power
import Mathlib.Tactic.Positivity

/-! # The change-of-measure estimate (11.2) on all principal levels -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportRatio
open ReportGrid ReportLaw ReportAges Reports Refinements Stationary
open SeparationLaw (Sample)
open Profile (Realization)
open ReportMarks (Data)

open Frequency LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ c L ζ : ℝ}

theorem fine_control (hμ : ConditionB μ) (hp₀ : (∫ t,t ∂μ) < p₀)
    (hL : 0 < L) (hc : 0 < c) (hz : 0 < ζ) :
    ∃ n₀ : ℕ, ∀ (x : Model μ), n₀ ≤ x.n → p₀ ≤ x.r.p →
      ∀ {S : Finset ℕ}, S.Nonempty → (∀ i ∈ S, (i:ℝ) ≤ 9*ζ/5*Nat.log 2 x.n) →
      ∀ (G : ℕ → Grid), (∀ i ∈ S, x.Ready (G i)) →
      (∀ i ∈ S, (G i).T = 2^i ∧ ((G i).W:ℝ) = W μ x.r.p i ∧ ((G i).Λ:ℝ) ≤ L) →
      (∀ i ∈ S, ∀ j ∈ S, i < j → (G i).Nested (G j)) →
      ∀ (E : ℕ → Set Report), (∀ i ∈ S, MeasurableSet (E i)) →
      (∀ i ∈ S, ∀ y ∈ E i, ENNReal.ofReal c * ENNReal.ofReal (x.ℓ / F μ x.r.p i) ≤
        (x.pair (G i) y).1) →
      ∀ {ξ ε : ℝ}, ξ < 1 →
      BoxChecks.cost μ x.r.ν x.root x.n x.k x.K x.ℓ (BoxChecks.adverse G x.t₀ E S ξ) ε →
      ∀ {p : Grid}, p.Valid → (∀ i ∈ S, (G i).Nested p) →
      x.Control p ((x.n:ℝ)^(6*ζ)) ε := by
  obtain ⟨C,_,hc'⟩ := Model.cubic hμ hp₀ hL hc
  obtain ⟨n₀,hn₀⟩ := eventually_atTop.1 (fine_cubic (C:=C) hz)
  refine ⟨n₀,?_⟩
  intro x hn hp S hs hsmall G hg hG hl E hm he ξ ε hξ hf p hv hnest
  refine x.control_of_stops hv hg hnest hl hm (by positivity) ?_ hξ hs hf.2
  intro i hi y hy
  obtain ⟨ht,hw,hΛ⟩ := hG i hi
  have hT := (hg i hi).1.time
  have aux (u : ℤ) (hu : 0 < u) (hu' : u = 2^i) :
      (G i).W = width μ x.r.p hu ∧ costScale μ x.r.p hu = F μ x.r.p i := by
    subst u
    exact ⟨Nat.cast_injective (R:=ℝ) hw,rfl⟩
  obtain ⟨hw',hF⟩ := aux _ hT ht
  have he' := he i hi y hy
  rw [← hF] at he'
  obtain ⟨ha,hb⟩ := hc' x hp (hg i hi).1 hΛ hw' he'
  rw [ht,Int.cast_pow,Int.cast_ofNat] at hb
  exact ⟨ha,hb.trans (hn₀ x.n hn i (hsmall i hi))⟩

end LPP.ReportRatio
