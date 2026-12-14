module

public import LPP.PrefixFrequency.Read

/-! # Joint frequency bound under the ordinary and displaced laws -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.PrefixFrequency
open BlockDensity ReportGrid Priced RewardTubes InnerBox CommonPrefix
open RewardTrial PrefixTests TestLayers
open TerminalRoute (top fresh)
open LastRectangle (firstAdd last)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : Plan} {r : Targets.Frame}
    {ρ m L σ Δ a : ℝ} {U G₀ G₁ G₂ E : Set ArrayEnv}
    {i : ℕ} {s t t₀ : ℤ} {z : Site} {ω : ArrayEnv}

open ReportAges Reports ReportLaw LowerTail Stationary
open SeparationLaw (Source Sample point)

variable {S : Finset ℕ} {G : ℕ → Grid} {P : ℕ → Cell → Plan}
    {F : ℕ → Cell → Set ArrayEnv} {K D ξ u ℓ v : ℝ} {g : Grid}
    {n k : ℕ} {s' : State} {o : Source} {w : Raw}

theorem Family.cost (h : Family μ S G P L ρ m a Δ F)
    (hμ : ConditionB μ) (r : Profile.Realization μ v)
    (hn : 2 ≤ n) (hK : 1 ≤ K) (hg : g.Valid) (ht : 16*g.T ≤ (n:ℤ))
    (hs : ∀ i ∈ S, 128*(G i).T ≤ (n:ℤ))
    (hf : Rare μ r.ν g n k K D (failures μ G F S ξ)) :
    BoxChecks.cost μ r.ν g n k K ℓ (BoxChecks.adverse G (-startAge n K) (readout F) S ξ)
      (4*(n:ℝ)^(-D)) := by
  let := truncated_finite hμ r g n k K
  constructor
  · refine le_trans (measureReal_mono ?_) hf.1
    rintro s ⟨hflag,hbad⟩
    obtain ⟨o,hm,ho⟩ := not_not.mp hflag
    refine ⟨o,hm,ho,?_⟩
    by_contra ha
    exact h.most hn hK hg ht ho hs
      (by intro i _ c; rw [observe_kept hm ho]; exact ⟨rfl,rfl⟩) ha hbad
  refine le_trans ?_ hf.2
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [ae_truncated μ r.ν g n k K] with x hx hbad
  by_contra ha
  exact h.most (s' := x.2) hn hK hg ht hx.1 hs (fun _ _ => ⟨rfl,rfl⟩) ha hbad

/-- Uniformly in the selected levels, plan and reward witnesses, both laws
assign at most 4 n^(-D) mass to excessive failures of the six tests. -/
theorem separated_cost (hμ : ConditionB μ) (hK : 1 ≤ K) (hΔ : 0 < Δ)
    (hξ : 0 < ξ) (hu : 0 < u) (hD : 0 < D) :
    ∃ ρ₀ ∈ Ioc (0:ℝ) (1/200), ∀ᶠ n : ℕ in atTop,
      ∀ {S : Finset ℕ}, (∀ i ∈ S, i ≤ Nat.log 2 n) → u*Nat.log 2 n ≤ (S.card:ℝ) →
      ∀ {G P L ρ m a F}, ρ ≤ ρ₀ → Family μ S G P L ρ m a Δ F →
      (∀ i ∈ S, 128*(G i).T ≤ (n:ℤ)) →
      ∀ {g : Grid}, g.Valid → 16*g.T ≤ (n:ℤ) →
      ∀ {v : ℝ} (r : Profile.Realization μ v) (k : ℕ) (ℓ : ℝ),
        BoxChecks.cost μ r.ν g n k K ℓ (BoxChecks.adverse G (-startAge n K) (readout F) S ξ)
          (4*(n:ℝ)^(-D)) := by
  obtain ⟨ρ₀,hρ₀,hr⟩ := separated hμ hK hΔ hξ hu hD
  refine ⟨ρ₀,hρ₀,?_⟩
  filter_upwards [hr,eventually_ge_atTop 2] with n hh hn
  intro S hS hs G P L ρ m a F hρ hf hT g hg ht v r k ℓ
  exact hf.cost hμ r hn hK hg ht hT (hh hS hs hρ hf hg ht r k)

end LPP.PrefixFrequency
