module

public import LPP.Finer.Proposition
public import LPP.TestLayers.Selected
import Mathlib.Tactic.Linarith

/-! # The strip test is separated from the selected cell in time, p. 123 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter

namespace LPP.Finer
open ReportGrid ReportMarks InnerBox Priced BlockDensity RewardTubes TestLayers

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {g : Grid} {i : ℕ} {H : Set ArrayEnv}
    {z : Site} {c : Cell} {K ξ a D : ℝ}

/-- In units of the dyadic time scale, the counted layers of the test
are between one half and twice that scale after the selected site. -/
theorem reads_strip (hg : g.Valid) (ht : g.T = 2^i) (hz : z ∈ g.cell c)
    (h : OnLayers (g.tc c+g.T) (g.tc c+g.T+g.T/2) H) :
    Reads (away (layer z) (1/2) 2 i) H := by
  obtain ⟨hm,hr⟩ := onLayers_iff.mp h
  refine ⟨hm,fun ω η he => hr ω η fun x hx => he x ?_⟩
  obtain ⟨hl,hu⟩ := hx
  have hs := abs_le.mp (hg.s_le hz)
  unfold Grid.s at hs
  have heq := hg.T_eq
  have h₀ := hg.time
  have h₁ : g.T ≤ 2*(layer x-layer z) := by omega
  have h₂ : layer x-layer z ≤ 2*g.T := by omega
  have h₃ : (0:ℝ) ≤ (layer x:ℝ)-layer z := by exact_mod_cast (show 0 ≤ layer x-layer z by omega)
  have h₄ : (g.T:ℝ) ≤ 2*((layer x:ℝ)-layer z) := by exact_mod_cast h₁
  have h₅ : (layer x:ℝ)-layer z ≤ 2*g.T := by exact_mod_cast h₂
  have hcast : (g.T:ℝ) = 2^i := by exact_mod_cast ht
  change |(layer x:ℝ)-layer z| ∈ Icc _ _
  rw [abs_of_nonneg h₃,← hcast]
  exact ⟨by linarith only [h₄],h₅⟩

def missed (H : ℕ → Cell → Set ArrayEnv) (i : ℕ) (c : Cell) := (H i c)ᶜ

theorem upper_rare (hμ : ConditionB μ) (hK : 1 ≤ K) (hξ : 0 < ξ)
    (ha : 0 < a) (hD : 0 < D) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ᶠ n : ℕ in atTop,
      ∀ {S : Finset ℕ}, (∀ i ∈ S, i ≤ Nat.log 2 n) → a*Nat.log 2 n ≤ (S.card:ℝ) →
      ∀ (G : ℕ → Grid) (H : ℕ → Cell → Set ArrayEnv),
      (∀ i ∈ S, (G i).Valid ∧ (G i).T = 2^i) →
      (∀ i ∈ S, ∀ c, OnLayers ((G i).tc c+(G i).T)
        ((G i).tc c+(G i).T+(G i).T/2) (H i c) ∧ (iid μ).real (H i c)ᶜ ≤ ε) →
      ∀ {g : Grid}, g.Valid → 16*g.T ≤ (n:ℤ) → ∀ {v : ℝ} (r : Profile.Realization μ v) (k : ℕ),
      Rare μ r.ν g n k K D (levelFailure μ G S 1 ξ (missed H)) := by
  obtain ⟨ε,hε,he⟩ := separated_rare hμ hK (by norm_num : (0:ℝ) < 1/2) 2
    zero_lt_one hξ ha hD
  refine ⟨ε,hε,?_⟩
  filter_upwards [he] with n hn S hS hs G H hg hh g hu ht v r k
  exact hn hS hs G (missed H)
    (fun z i hi => reads_compl (reads_strip (hg i hi).1 (hg i hi).2
      ((G i).mem_locate z) (hh i hi _).1)) (fun i hi c => (hh i hi c).2) hu ht r k


/-- Cells outside the finite time horizon are not tested. This lets us
apply concentration without conditioning on the reported cell. -/
theorem output_rare (hμ : ConditionB μ) (hK : 1 ≤ K) (hξ : 0 < ξ)
    (ha : 0 < a) (hD : 0 < D) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ᶠ n : ℕ in atTop,
      ∀ {S : Finset ℕ}, (∀ i ∈ S, i ≤ Nat.log 2 n) → a*Nat.log 2 n ≤ (S.card:ℝ) →
      ∀ (G : ℕ → Grid), (∀ i ∈ S, (G i).Valid ∧ (G i).T = 2^i) →
      ∀ {g : Grid}, g.Valid → 16*g.T ≤ (n:ℤ) → ∀ {v : ℝ} (r : Profile.Realization μ v)
      (k : ℕ) (f : ℕ → Cell → Frame) (B C : ℕ → ℝ) (I : ℕ → Cell → Prop),
      (∀ i ∈ S, ∀ c, I i c → (f i c).g = G i ∧ (f i c).c = c ∧
        ∃ H E, Output μ (-ReportAges.startAge n K) k (f i c) (B i) ε (C i) H E) →
      ∃ H : ℕ → Cell → Set ArrayEnv,
        Rare μ r.ν g n k K D (levelFailure μ G S 1 ξ (missed H)) ∧
        (∀ i c, MeasurableSet (H i c)) ∧
        ∀ i ∈ S, ∀ c, I i c →
          ∃ E, Output μ (-ReportAges.startAge n K) k (f i c) (B i) ε (C i) (H i c) E := by
  obtain ⟨ε,hε,he⟩ := upper_rare hμ hK hξ ha hD
  refine ⟨ε,hε,?_⟩
  filter_upwards [he] with n hn S hS hs G hg g hu ht v r k f B C I h
  have hh (i : ℕ) (c : Cell) : ∃ H : Set ArrayEnv,
      OnLayers ((G i).tc c+(G i).T) ((G i).tc c+(G i).T+(G i).T/2) H ∧
      (iid μ).real Hᶜ ≤ ε ∧ (i ∈ S → I i c →
        ∃ E, Output μ (-ReportAges.startAge n K) k (f i c) (B i) ε (C i) H E) := by
    by_cases hi : i ∈ S ∧ I i c
    · obtain ⟨h₁,h₂,H,E,ho⟩ := h i hi.1 c hi.2
      refine ⟨H,?_,ho.failure,fun _ _ => ⟨E,ho⟩⟩
      simpa only [start,h₁,h₂] using ho.layers
    exact ⟨Set.univ,onLayers_iff.mpr ⟨MeasurableSet.univ,fun _ _ _ => Iff.rfl⟩,
      by simpa using hε.le,fun h₁ h₂ => (hi ⟨h₁,h₂⟩).elim⟩
  choose H hH using hh
  exact ⟨H,hn hS hs G H hg (fun i _ c => ⟨(hH i c).1,(hH i c).2.1⟩) hu ht r k,
    fun i c => (hH i c).1.1,fun i hi c => (hH i c).2.2 hi⟩

end LPP.Finer
