module

public import LPP.PrefixFrequency.Checks
import Mathlib.Tactic.Linarith

/-! # Separated checks at the selected record heights -/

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


structure Family (μ : Measure ℝ) [IsProbabilityMeasure μ] (S : Finset ℕ) (G : ℕ → Grid)
    (P : ℕ → Cell → Plan) (L ρ m a Δ : ℝ) (E : ℕ → Cell → Set ArrayEnv) : Prop where
  grid : ∀ i ∈ S, ∀ c, (P i c).f.g = G i
  cell : ∀ i ∈ S, ∀ c, (P i c).f.c = c
  time : ∀ i ∈ S, (G i).T = 2^i
  margin : ∀ i ∈ S, ∀ c, Δ*(G i).T ≤ 2*(P i c).f.a
  ok : ∀ i ∈ S, ∀ c, Offer μ (P i c) L ρ m a (E i c)

def failures (μ : Measure ℝ) [IsProbabilityMeasure μ] (G : ℕ → Grid)
    (E : ℕ → Cell → Set ArrayEnv) (S : Finset ℕ) (ξ : ℝ) : Site → Set ArrayEnv :=
  levelFailure μ G S 1 ξ (fun i c => (E i c)ᶜ)

variable {S : Finset ℕ} {G : ℕ → Grid} {P : ℕ → Cell → Plan}
    {F : ℕ → Cell → Set ArrayEnv} {K D ξ u : ℝ}

theorem family_of_chosen (hm : 0 < m) (hρ : 0 < ρ) (hρ' : ρ ≤ 1/200)
    (hg : ∀ i ∈ S, ∀ c, (P i c).f.g = G i) (hc : ∀ i ∈ S, ∀ c, (P i c).f.c = c)
    (ht : ∀ i ∈ S, (G i).T = 2^i)
    (ha : ∀ i ∈ S, ∀ c, Δ*(G i).T ≤ 2*(P i c).f.a)
    (hp : ∀ i ∈ S, ∀ c, PlanChoice.Chosen μ (P i c) σ (L+1) (ρ^2) m a) :
    ∃ F, Family μ S G P L ρ m a Δ F := by
  have aux (i : ℕ) (c : Cell) : ∃ E, i ∈ S → Offer μ (P i c) L ρ m a E := by
    by_cases hi : i ∈ S
    · obtain ⟨E,hE⟩ := offer (hp i hi c) hm hρ hρ'
      exact ⟨E,fun _ => hE⟩
    exact ⟨univ,fun hh => (hi hh).elim⟩
  choose F hh using aux
  exact ⟨F,hg,hc,ht,ha,fun i hi c => hh i c hi⟩

theorem Family.reads (h : Family μ S G P L ρ m a Δ F) (z : Site) (i : ℕ) (hi : i ∈ S) :
    Reads (away (layer z) Δ 3 i) (F i ((G i).locate z))ᶜ := by
  have hh := h.ok i hi ((G i).locate z)
  refine reads_compl (hh.reads.mono (strips_subset hh.size ?_ ?_ ?_))
  · rw [h.grid i hi]
    exact h.time i hi
  · rw [h.grid i hi,h.cell i hi]
    exact (G i).mem_locate z
  rw [h.grid i hi]
  exact h.margin i hi _

theorem separated (hμ : ConditionB μ) (hK : 1 ≤ K) (hΔ : 0 < Δ)
    (hξ : 0 < ξ) (hu : 0 < u) (hD : 0 < D) :
    ∃ ρ₀ ∈ Ioc (0:ℝ) (1/200), ∀ᶠ n : ℕ in atTop,
      ∀ {S : Finset ℕ}, (∀ i ∈ S, i ≤ Nat.log 2 n) → u*Nat.log 2 n ≤ (S.card:ℝ) →
      ∀ {G P L ρ m a F}, ρ ≤ ρ₀ → Family μ S G P L ρ m a Δ F →
      ∀ {g : Grid}, g.Valid → 16*g.T ≤ (n:ℤ) → ∀ {v : ℝ} (r : Profile.Realization μ v) (k : ℕ),
        Rare μ r.ν g n k K D (failures μ G F S ξ) := by
  obtain ⟨δ,hδ,hr⟩ := separated_rare hμ hK hΔ 3 zero_lt_one hξ hu hD
  refine ⟨min (1/200) (δ/6),⟨lt_min (by norm_num) (by linarith),min_le_left _ _⟩,?_⟩
  filter_upwards [hr] with n hn
  intro S hS hs G P L ρ m a F hρ hf g hg ht v r k
  refine hn hS hs G (fun i c => (F i c)ᶜ) hf.reads ?_ hg ht r k
  intro i hi c
  exact (hf.ok i hi c).failure.trans (by linarith only [(le_min_iff.mp hρ).2])

end LPP.PrefixFrequency
