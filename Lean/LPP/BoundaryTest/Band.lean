module

public import LPP.BoundaryTest.Transfer

/-! # Both bands share one set of exceptional indices -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Classical
namespace LPP.BoundaryTest
open Profile Stationary ReportGrid ReportLaw ReportAges Reports BoundaryData
open SeparationLaw (Source Sample point)
open ReportMarks (Data)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ j : ℤ} {k : ℕ} {v d b A L D ℓ : ℝ}
open Frequency Directional LowerTail Layer
variable {p α γ ζ K L₀ ε B γ₀ b₀ C : ℝ} {n h : ℕ} {X Y : Finset ℕ}
    {O : Source} {σ : State} {x : Experiment} {w : Raw}

def grid (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (J l : ℕ → ℕ) (D : ℕ → ℝ) (r : ℕ) :=
  Grid.level μ p r (J r) (l r) (fraction (LPP.Contact.ρ μ p)) (D r)

/-- On most levels the remaining hypothesis is the interior estimate
(10.1). The observed test itself has no access to the true filling. -/
def Most (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (n k : ℕ)
    (K ε L ℓ d b b₀ γ₀ C : ℝ) (J l : ℕ → ℕ) (D : ℕ → ℝ)
    (S : Finset ℕ) (O : Source) (σ : State) (w : Raw) : Prop :=
  ∃ E : Finset ℕ, (E.card:ℝ) ≤ ε*Nat.log 2 n ∧
    ∀ r ∈ S, r ∉ E →
      let g := grid μ p J l D r
      let c := g.locate (point O)
      let t₀ := -startAge n K
      g.Valid → radius g L ≤ g.D+2 →
      Tested μ (actual t₀ σ) g c d b (F μ p r) b₀ γ₀ C →
      observe t₀ g w ∈ test μ t₀ k g d b (F μ p r) (radius g L) (bound C γ₀ (radius g L)) ℓ

variable {J l : ℕ → ℕ} {R : ℕ → ℝ}

def Reads (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (n k : ℕ)
    (K L ℓ d b γ₀ C : ℝ) (J l : ℕ → ℕ) (D : ℕ → ℝ)
    (x : Experiment) (O : Source) (σ : State) (w : Raw) : Prop :=
  ∀ r : ℕ,
    let g := grid μ p J l D r
    let c := g.locate (point O)
    let t₀ := -startAge n K
    g.Valid → t₀ < g.bottom c → g.top c < 0 →
    actualGood μ t₀ k g d b (F μ p r) (radius g L) (bound C γ₀ (radius g L)) ℓ x O σ →
    observe t₀ g w ∈ test μ t₀ k g d b (F μ p r) (radius g L) (bound C γ₀ (radius g L)) ℓ

theorem most (hn : 2^8 ≤ n) (hK : 1 ≤ K) (hγ : γ ∈ Ioc (0:ℝ) 1)
    (hζ : ζ ∈ Ioo (0:ℝ) (γ/16)) (hb : Bands μ p α γ ζ (Nat.log 2 n) h X Y)
    (hl : n ≤ O.1+1) (hu : (O.1:ℝ) ≤ (n:ℝ)^(K+1))
    (hs : SeparationLaw.Regular μ σ)
    (hc : SeparationLaw.Controlled k ((n:ℝ)^(K+2)) B σ) (hB : 0 ≤ B)
    (hA : ∀ r ∈ X ∪ Y, 2*(1+B) ≤ F μ p r)
    (hp : Deviation.Except μ p α γ ε n (Pass μ p L ℓ n k O (selected x (point O)) σ))
    (hv : |fraction (LPP.Contact.ρ μ p)| ≤ 1)
    (hC : 0 ≤ C) (hγ₀ : 0 ≤ γ₀) (hℓ : 0 < ℓ)
    (ha : Reads μ p n k K L ℓ d b γ₀ C J l R x O σ w) :
    Most μ p n k K ε L ℓ d b b₀ γ₀ C J l R (X ∪ Y) O σ w := by
  obtain ⟨E,hE,he⟩ := pass_band hγ.1 hζ hb hp
  refine ⟨E,hE,?_⟩
  intro r hr hr' g c t₀ hg hL ht
  have hT : 16*g.T ≤ n := level_small hn hγ.2 hb hr _ _ _ _
  have hs' := (span_age (by omega : 2 ≤ n) hK hg hT (g.mem_locate _) hl hu).1
  have h₁ := hs'.first
  have h₂ := hs'.last
  have h₃ := hg.time
  unfold lower at h₁
  unfold upper at h₂
  have h₄ : t₀ < g.bottom c := by unfold t₀ c Grid.bottom; omega
  have h₅ : g.top c < 0 := by unfold c Grid.top; omega
  apply ha r hg h₄ h₅
  exact apply_level hn hK hγ.2 hb hr hl hu hs.rule hs.unit hc hB (hA r hr)
    (he r hr hr') (ReportMarks.represents_actual ..) hv hC hγ₀
    ((mem_bin hℓ _).mpr rfl) hg hL ht

end LPP.BoundaryTest
