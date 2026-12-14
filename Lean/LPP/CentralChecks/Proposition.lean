module

public import LPP.CentralChecks.Five
public import LPP.PlanChoice.Frame
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Choosing the barrier radius before the central regularity constant -/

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

theorem local_miss (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ γ₀ C B ρ : ℝ)
    (G : ℕ → Grid) (line : ℕ → Cell → ℝ) :
    Local G (PieceTest.miss μ p b₀ γ₀ C B ρ G line) := PieceTest.reads_miss μ p b₀ γ₀ C B ρ G line

theorem measurable_lines (μ : Measure ℝ) [IsProbabilityMeasure μ] (p b₀ γ₀ C₀ R C₁ ρ : ℝ)
    (G : ℕ → Grid) (i : ℕ) : MeasurableSet (lines μ p b₀ γ₀ C₀ R C₁ ρ G i) := by
  unfold lines five
  repeat' first | apply MeasurableSet.inter | exact (local_miss μ _ _ _ _ _ _ G _).measurable μ i

variable {p₀ p₁ V a : ℝ}

def RegularBand (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (p₀ p₁ V K α a ε b₀ γ₀ C₀ R C₁ ρ : ℝ) (I : ℕ) : Prop :=
  ∀ {n : ℕ}, 2 ≤ n → ∀ {v : ℝ} (r : Realization μ v),
    r.p ∈ Icc p₀ p₁ → r.C ≤ V →
    ∀ {S : Finset ℕ}, (∀ i ∈ S, I ≤ i ∧ i ≤ Nat.log 2 n ∧ i ∈ records μ r.p α) →
    a*Nat.log 2 n ≤ (S.card:ℝ) → ∀ (G : ℕ → Grid),
    (∀ i ∈ S, (G i).Valid ∧ (G i).T = 2^i ∧ 128*(G i).T ≤ n) →
    ∀ {u : Grid}, u.Valid → 16*u.T ≤ n → ∀ (k : ℕ) (ℓ : ℝ),
    cost μ r.ν u n k K ℓ
      (adverse G (-startAge n K) (lines μ r.p b₀ γ₀ C₀ R C₁ ρ G) S ε)
      (20*(n:ℝ)^(-(10:ℝ)))

theorem choice (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hV : 0 < V) (hK : 1 ≤ K) :
    ∃ b₀ ∈ Ioc (0:ℝ) 1, ∀ {ρ γ₀ ε a : ℝ}, 0 < ρ → 0 < γ₀ → 0 < ε → 0 < a →
      ∀ l : ℕ, ∃ (C₀ R C₁ : ℝ) (I : ℕ), 0 < C₀ ∧ PlanChoice.BarrierRadius l b₀ C₀ R ∧
      0 < C₁ ∧ RegularBand μ p₀ p₁ V K α a ε b₀ γ₀ C₀ R C₁ ρ I := by
  obtain ⟨b₀,hb,hr⟩ := PieceTest.regularity hμ hp₀ hI hα hV
  refine ⟨b₀,hb,?_⟩
  intro ρ γ₀ ε a hρ hγ he ha l
  have hε : 0 < ε/5 := by positivity
  obtain ⟨C₀,h₀,I₀,hside⟩ := hr hK hρ hγ (by norm_num : (1:ℝ) ≤ 3)
    (by norm_num : (0:ℝ) < 1/1000) hε ha (by norm_num : (0:ℝ) < 10)
  obtain ⟨R,hR⟩ := PlanChoice.radius_choice l hb.1 C₀
  obtain ⟨C₁,h₁,I₁,hcenter⟩ := hr hK hρ hγ (show 1 ≤ R+3 by linarith only [hR.large])
    (by norm_num : (0:ℝ) < 1/1000) hε ha (by norm_num : (0:ℝ) < 10)
  refine ⟨C₀,R,C₁,max I₀ I₁,h₀,hR,h₁,?_⟩
  intro n hn v r hp hC S hs hcard G hg u hu ht k ℓ
  have hg' := fun i hi => And.intro (hg i hi).1 (hg i hi).2.1
  have hg'' := fun i hi => And.intro (hg i hi).1 (hg i hi).2.2
  have hs₀ := hside hn r hp hC (S:=S)
    (fun i hi => ⟨(le_max_left ..).trans (hs i hi).1,(hs i hi).2⟩) hcard G hg'
  have hs₁ := hcenter hn r hp hC (S:=S)
    (fun i hi => ⟨(le_max_right ..).trans (hs i hi).1,(hs i hi).2⟩) hcard G hg'
  have left := (local_miss μ _ _ _ _ _ _ G _).cost hμ r hn hK hu ht hg'' (hs₁ (Finer.shifted G 0) hu ht k) ℓ
  have right (x : ℝ) :=
    (local_miss μ _ _ _ _ _ _ G _).cost hμ r hn hK hu ht hg'' (hs₀ (Finer.shifted G x) hu ht k) ℓ
  have t₁ := combine hμ r left (right R)
  have t₂ := combine hμ r t₁ (right (-R))
  have t₃ := combine hμ r t₂ (right (2*R))
  have t₄ := combine hμ r t₃ (right (-(2*R)))
  rw [show ε/5+ε/5+ε/5+ε/5+ε/5 = ε by ring,
    show ∀ y : ℝ, 4*y+4*y+4*y+4*y+4*y = 20*y by intro y; ring] at t₄
  exact t₄

end LPP.CentralChecks
