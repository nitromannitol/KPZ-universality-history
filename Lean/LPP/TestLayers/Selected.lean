module

public import LPP.TestLayers.Laws
public import LPP.TestLayers.Pieces
import Mathlib.Tactic.Linarith

/-! # Concentration at selected report cells in the two experiments, §10.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical

namespace LPP.TestLayers
open BlockDensity RewardTubes RewardTrial Profile ReportGrid ReportAges

def boxAt (G : ℕ → Grid) (z : Site) (i : ℕ) : Set Site := (G i).box ((G i).locate z)

def levelFailure (μ : Measure ℝ) [IsProbabilityMeasure μ] (G : ℕ → Grid)
    (S : Finset ℕ) (η ξ : ℝ) (E : ℕ → Cell → Set ArrayEnv) (z : Site) : Set ArrayEnv :=
  excess μ S (boxAt G z) η ξ (fun i => E i ((G i).locate z))

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {η ξ a θ B c D K v : ℝ}

theorem central_rare (hμ : ConditionB μ) (hK : 1 ≤ K)
    (hθ : 0 < θ) (hc : 0 < c) (hB : 0 < B) (hη : 0 < η)
    (hξ : 0 < ξ) (ha : 0 < a) (hD : 0 < D) :
    ∀ᶠ j₀ : ℕ in atTop, ∃ δ : ℝ, 0 < δ ∧
    ∀ {n : ℕ}, 2 ≤ n → ∀ {S : Finset ℕ}, (∀ i ∈ S, i ≤ Nat.log 2 n) →
      a*Nat.log 2 n ≤ (S.card:ℝ) → ∀ (G : ℕ → Grid) (E : ℕ → Cell → Set ArrayEnv),
      (∀ z : Site, ∃ P : ℕ → ℕ → Fin 3 → Set ArrayEnv,
        (∀ i ∈ S, E i ((G i).locate z) ⊆ ⋃ m ∈ pieces i, ⋃ b, P i m b) ∧
        (∀ i ∈ S, ∀ m ∈ pieces i, ∀ b, Reads (part (layer z) m b) (P i m b)) ∧
        (∀ i ∈ S, ∀ m ∈ pieces i, ∀ b, (iid μ).real (P i m b) ≤ envelope B c θ δ j₀ i m)) →
      ∀ {g : Grid}, g.Valid → 16*g.T ≤ (n:ℤ) → ∀ {v : ℝ} (r : Realization μ v) (k : ℕ),
        Rare μ r.ν g n k K D (levelFailure μ G S η ξ E) := by
  have hd : 0 < D+2*(K+1) := by linarith
  filter_upwards [three_pieces (μ := μ) hθ hc hB hη hξ ha hd] with j₀ hj
  obtain ⟨δ,hδ,hh⟩ := hj
  refine ⟨δ,hδ,?_⟩
  intro n hn S hS hs G E h g hg ht v r k
  refine transfer hμ r hn hK hg ht k ?_
  intro z
  obtain ⟨P,he,hr,hp⟩ := h z
  exact hh hn hS hs (layer z) (boxAt G z) he hr hp

theorem separated_rare (hμ : ConditionB μ) (hK : 1 ≤ K)
    (hc : 0 < c) (C : ℝ) (hη : 0 < η) (hξ : 0 < ξ) (ha : 0 < a) (hD : 0 < D) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ᶠ n : ℕ in atTop,
    ∀ {S : Finset ℕ}, (∀ i ∈ S, i ≤ Nat.log 2 n) → a*Nat.log 2 n ≤ (S.card:ℝ) →
    ∀ (G : ℕ → Grid) (E : ℕ → Cell → Set ArrayEnv),
      (∀ z : Site, ∀ i ∈ S, Reads (away (layer z) c C i) (E i ((G i).locate z))) →
      (∀ i ∈ S, ∀ b, (iid μ).real (E i b) ≤ δ) →
      ∀ {g : Grid}, g.Valid → 16*g.T ≤ (n:ℤ) → ∀ {v : ℝ} (r : Realization μ v) (k : ℕ),
        Rare μ r.ν g n k K D (levelFailure μ G S η ξ E) := by
  have hd : 0 < D+2*(K+1) := by linarith
  obtain ⟨δ,hδ,h⟩ := separated (μ := μ) hc C hη hξ ha hd
  refine ⟨δ,hδ,?_⟩
  filter_upwards [h,eventually_ge_atTop 2] with n hh hn
  intro S hS hs G E hr he g hg ht v r k
  exact transfer hμ r hn hK hg ht k fun z =>
    hh hS hs (layer z) (boxAt G z) (hr z) (fun i hi => he i hi _)

end LPP.TestLayers
