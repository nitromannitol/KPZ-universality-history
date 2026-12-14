module

public import LPP.PrefixFrequency.Checks
public import LPP.BoxChecks.Laws
public import LPP.PieceTest.Regularity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Reading a conditional regularity test along a single line -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.CentralChecks
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

open Frequency TestLayers Priced RewardTubes ReportGrid
open ReportAges Reports ReportLaw BoundaryData
open BoundaryTest (grid)
open Profile (Realization)
open SeparationLaw (Source Sample point)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p b₀ γ₀ C B η ε L ℓ K : ℝ}
    {J l : ℕ → ℕ} {D : ℕ → ℝ} {i k n : ℕ} {g u : Grid} {c : Cell} {σ : State}

open InnerBox CommonPrefix RewardTrial BoxChecks

variable {G : ℕ → Grid} {S : Finset ℕ} {E : ℕ → Cell → Set ArrayEnv}
    {v ρ R C₀ C₁ α : ℝ} {o : Source} {w : Raw} {q : Plan} {ω : ArrayEnv}

def Local (G : ℕ → Grid) (E : ℕ → Cell → Set ArrayEnv) :=
  ∀ i c, Reads (layers ((G i).tc c-8*(G i).T) ((G i).tc c+8*(G i).T)) (E i c)

def accept (μ : Measure ℝ) [IsProbabilityMeasure μ] (G : ℕ → Grid)
    (E : ℕ → Cell → Set ArrayEnv) (i : ℕ) : Set Report :=
  {y | y.2.2 ∈ tolerable μ ((G i).box y.1.2.1) (1/1000) (E i y.1.2.1)ᶜ}

theorem Local.reads (h : Local G E) (μ : Measure ℝ) [IsProbabilityMeasure μ] (i : ℕ) (c : Cell) :
    Reads (layers ((G i).tc c-8*(G i).T) ((G i).tc c+8*(G i).T) \ (G i).box c)
      (tolerable μ ((G i).box c) (1/1000) (E i c)ᶜ) := by
  have hh := h i c
  exact reads_tolerable μ _ _ ⟨hh.1.compl,fun x y he => not_congr (hh.2 x y he)⟩

theorem Local.measurable (h : Local G E) (μ : Measure ℝ) [IsProbabilityMeasure μ] (i : ℕ) :
    MeasurableSet (accept μ G E i) := by
  rw [accept,measurableSet_setOfPred]
  apply measurable_from_prod_countable_right
  rintro ⟨_,c,_⟩
  apply measurableSet_setOfPred.mp
  exact (h.reads μ i c).1.preimage measurable_snd

theorem Local.most (h : Local G E) (hn : 2 ≤ n) (hK : 1 ≤ K)
    (hu : u.Valid) (ht : 16*u.T ≤ (n:ℤ)) (ho : kept u n K o)
    (hg : ∀ i ∈ S, (G i).Valid ∧ 128*(G i).T ≤ (n:ℤ))
    (he : ∀ i ∈ S, let c := (G i).locate (point o)
      (observe (-startAge n K) (G i) w).2 = report (-startAge n K) (G i) c σ ∧
      (observe (-startAge n K) (G i) w).1.2.1 = c)
    (hf : halfTurn 0 (weights σ) ∉ levelFailure μ G S (1/1000) ε E (point o)) :
    w ∉ adverse G (-startAge n K) (accept μ G E) S ε := by
  let A := fun i => TestLayers.fail μ (boxAt G (point o) i) (1/1000) (E i ((G i).locate (point o)))
  let Q := TestLayers.bad S A (halfTurn 0 (weights σ))
  have hQ : (Q.card:ℝ) ≤ ε*S.card := le_of_not_gt hf
  let V := S.filter fun i => observe (-startAge n K) (G i) w ∉ accept μ G E i
  have hv : V ⊆ Q := by
    intro i hi
    obtain ⟨hi,hv⟩ := Finset.mem_filter.mp hi
    refine Finset.mem_filter.mpr ⟨hi,Or.inr ?_⟩
    intro hω
    obtain ⟨h₁,h₂⟩ := he i hi
    apply hv
    change (observe _ (G i) w).2.2 ∈ tolerable μ ((G i).box (observe _ (G i) w).1.2.1)
      (1/1000) (E i (observe _ (G i) w).1.2.1)ᶜ
    rw [h₁,h₂]
    refine ((h.reads μ i _).2 _ (halfTurn 0 (weights σ)) ?_).mpr hω
    intro x hx
    have hm : x ∈ layers (-startAge n K) 0 \ (G i).box ((G i).locate (point o)) :=
      ⟨visible hn hK hu ht ho (hg i hi).1 (hg i hi).2 hx.1,hx.2⟩
    simp only [report,expose,splice,hm,ite_true,actual]
  change ¬ε*S.card < (V.card:ℝ)
  exact not_lt.mpr ((Nat.cast_le.mpr (Finset.card_le_card hv)).trans hQ)

end LPP.CentralChecks
