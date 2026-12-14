module

public import LPP.CentralChecks.Laws
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Five regularity inequalities with one common resampling, p. 129 -/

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

def five {X : Type*} (A : Set X) (B : ℝ → Set X) (R : ℝ) :=
  A ∩ B R ∩ B (-R) ∩ B (2*R) ∩ B (-(2*R))

theorem five_mem {A : Set ArrayEnv} {B : ℝ → Set ArrayEnv} (h : ω ∈ five A B R) :
    ω ∈ A ∧ ∀ x : ℝ, |x| = R ∨ |x| = 2*R → ω ∈ B x := by
  obtain ⟨⟨⟨⟨h,h₁⟩,h₂⟩,h₃⟩,h₄⟩ := h
  refine ⟨h,?_⟩
  intro x hx
  rcases le_total 0 x with hm|hm
  · rw [abs_of_nonneg hm] at hx
    rcases hx with rfl|he
    · exact h₁
    rw [he]
    exact h₃
  rw [abs_of_nonpos hm] at hx
  rcases hx with he|he
  · rw [show x = -R by linarith]
    exact h₂
  rw [show x = -(2*R) by linarith]
  exact h₄

variable {U : Set Site} {A F : Set ArrayEnv} {τ : ℝ}
theorem join (h : ω ∈ tolerable μ U η A) (h' : ω ∈ tolerable μ U τ F) :
    ω ∈ tolerable μ U (η+τ) (A ∩ F) := by
  change (iid μ).real (test U ω (A ∩ F)ᶜ) ≤ _
  rw [compl_inter]
  exact (measureReal_union_le ..).trans (add_le_add h h')

theorem join_five {B : ℝ → Set ArrayEnv}
    (h : ω ∈ five (tolerable μ U (1/1000) A) (fun x => tolerable μ U (1/1000) (B x)) R) :
    ω ∈ tolerable μ U (1/200) (five A B R) := by
  obtain ⟨⟨⟨⟨h,h₁⟩,h₂⟩,h₃⟩,h₄⟩ := h
  rw [show (1:ℝ)/200 = 1/1000+1/1000+1/1000+1/1000+1/1000 by norm_num]
  exact join (join (join (join h h₁) h₂) h₃) h₄

theorem weaken (h : ω ∈ tolerable μ U η A) (hs : A ⊆ F) : ω ∈ tolerable μ U η F :=
  le_trans (measureReal_mono (show test U ω Fᶜ ⊆ test U ω Aᶜ from
    fun _ hm => fun hx => hm (hs hx))) h

open PrefixTests

def lines (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ γ₀ C₀ R C₁ ρ : ℝ)
    (G : ℕ → Grid) (i : ℕ) : Set Report :=
  five (accept μ G (PieceTest.miss μ p b₀ γ₀ C₁ (R+3) ρ G (Finer.shifted G 0)) i)
    (fun x => accept μ G (PieceTest.miss μ p b₀ γ₀ C₀ 3 ρ G (Finer.shifted G x)) i) R

theorem controls (hq : q.Sized) (hf : Finer.Match μ p G i q.f)
    (ht : ρ*2^i ≤ q.f.m) (h₀ : C₀ ≤ q.f.C₀) (h₁ : C₁ ≤ q.f.C₁)
    {y : Report} (hc : y.1.2.1 = q.f.c)
    (h : y ∈ lines μ p q.f.b₀ q.f.γ C₀ q.f.R C₁ ρ G i) :
    y.2.2 ∈ PrefixFrequency.central μ q := by
  let A := (PieceTest.miss μ p q.f.b₀ q.f.γ C₁ (q.f.R+3) ρ G (Finer.shifted G 0) i q.f.c)ᶜ
  let B := fun x => (PieceTest.miss μ p q.f.b₀ q.f.γ C₀ 3 ρ G (Finer.shifted G x) i q.f.c)ᶜ
  have hw : y.2.2 ∈ tolerable μ (box q) (1/200) (five A B q.f.R) := by
    unfold box
    rw [hf.grid]
    apply join_five
    unfold lines five accept at h
    simp only [mem_inter_iff,mem_ofPred_eq,hc] at h
    exact h
  have ho (ω : ArrayEnv) (hω : ω ∈ five A B q.f.R) (o : Option Site) :=
    hf.tests hq.good ht h₁ h₀ le_rfl (five_mem hω).1 (five_mem hω).2 o
  have hC : q.f.C₁ ≤ q.C := by linarith only [hq.good.center,hq.good.side,hq.below]
  have hu : q.f.r ≤ q.f.g.top q.f.c := hq.good.times.2.2.2.2
  have hs := hq.times
  refine ⟨⟨weaken hw ?_,weaken hw ?_⟩,weaken hw ?_⟩
  · intro ω hω
    exact Finer.restrict (ho ω hω none).2 le_rfl (by omega) hC le_rfl
  · intro ω hω
    have hb : q.f.g.bottom q.f.c = q.bottom := rfl
    exact Finer.restrict (ho ω hω none).2 (by omega) (by omega) hC le_rfl
  exact fun _ hω o => (ho _ hω o).1

end LPP.CentralChecks
