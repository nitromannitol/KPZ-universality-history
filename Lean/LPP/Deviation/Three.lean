module

public import LPP.Annulus.Box
public import LPP.SeparationPosition.Gap
public import LPP.SeparationPosition.CoarsePair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Jointly good records for the three oriented paths in Lemma 9.1 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deviation
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open Frequency Contact SeparationLaw Annulus
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p α γ R ε K L : ℝ} {n k : ℕ}
    {s : State} {x y : Site} {e t i : ℤ}

/-- The orientation, layer and station at which we start reading a finite path. -/
def Position (v w : ℝ) (r : ℕ) (s : State) (x y : Site) (e t i : ℤ) : Prop :=
  ∀ π : Path x y, π.IsGeodesic (halfTurn 0 (weights s)) →
    ∀ a ≤ 8*2^r, |X v e t i π a| ≤ w

def Except (μ : Measure ℝ) [IsProbabilityMeasure μ] (p α γ ε : ℝ)
    (n : ℕ) (P : ℕ → Prop) : Prop :=
  ∃ E : Finset ℕ, (E.card:ℝ) ≤ ε*Nat.log 2 n ∧
    ∀ r ∈ records μ p α, (r:ℝ) ≤ γ*(Nat.log 2 n:ℝ)/2 → r ∉ E → P r

theorem Except.triple {P Q U : ℕ → Prop}
    (hp : Except μ p α γ (ε/3) n P) (hq : Except μ p α γ (ε/3) n Q)
    (hu : Except μ p α γ (ε/3) n U) :
    Except μ p α γ ε n (fun r => P r ∧ Q r ∧ U r) := by
  obtain ⟨E,hE,he⟩ := hp
  obtain ⟨F,hF,hf⟩ := hq
  obtain ⟨G,hG,hg⟩ := hu
  refine ⟨E ∪ (F ∪ G),?_,?_⟩
  · have hh := (Finset.card_union_le E (F ∪ G)).trans
      (Nat.add_le_add_left (Finset.card_union_le F G) _)
    have hl := Nat.cast_le (α:=ℝ) |>.mpr hh
    push_cast at hl
    linarith
  intro r hr ht h
  simp only [Finset.mem_union,not_or] at h
  exact ⟨he r hr ht h.1,hf r hr ht h.2.1,hg r hr ht h.2.2⟩

def ControlledPath (μ : Measure ℝ) [IsProbabilityMeasure μ] (p α γ R ε : ℝ)
    (n : ℕ) (s : State) (x y : Site) (e t i : ℤ) :=
  Except μ p α γ ε n fun r => Position (fraction (ρ μ p)) (R*W μ p r) r s x y e t i

/-- A simultaneous conclusion before selecting any separation point. -/
def Uniform (μ : Measure ℝ) [IsProbabilityMeasure μ] (p α γ R ε K L : ℝ)
    (n : ℕ) (s : State) : Prop :=
  ∀ {x y : Site}, SegmentRange n ⌊(n:ℝ)^K⌋₊ x y →
    Aligned s x y (L*(1+Real.log n)) →
    ControlledPath μ p α γ R ε n s x y 1 (layer x) x.1 ∧
    ControlledPath μ p α γ R ε n s x y (-1) (layer y) y.1

/-- The same exceptional indices work for all three segments at one separation. -/
def Three (μ : Measure ℝ) [IsProbabilityMeasure μ] (p α γ R ε : ℝ)
    (n k : ℕ) (s : State) (x y u : Site) :=
  Except μ p α γ ε n fun r =>
    let w := R*W μ p r
    let v := fraction (ρ μ p)
    Position v w r s x (site 0 0) 1 (layer x) x.1 ∧
    Position v w r s y (site k 0) 1 (layer y) y.1 ∧
    Position v w r s (before s u n) u (-1) (layer u) u.1

def Simultaneous (μ : Measure ℝ) [IsProbabilityMeasure μ] (p α γ R ε K : ℝ)
    (n k : ℕ) (s : State) : Prop :=
  ∀ o : Source, (o.1:ℝ) ≤ (n:ℝ)^K →
    (meeting k o s → Three μ p α γ R ε n k s (point o) (point o) (point o)) ∧
    (success μ k o s → Three μ p α γ R ε n k s (point o) (child o) (parent o s))

theorem Uniform.simultaneous (hu : Uniform μ p α γ R (ε/3) K L n s)
    (hb : SegmentBounds μ k ((n:ℝ)^K) (L*(1+Real.log n)) s)
    (hn : 2 ≤ n) (hk : n ≤ k) (hK : 1 ≤ K) (hL : 0 < L) :
    Simultaneous μ p α γ R ε K n k s := by
  have h₁ : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
  have ht : n ≤ ⌊(n:ℝ)^K⌋₊ := Nat.le_floor (Real.self_le_rpow_of_one_le h₁ hK)
  have hl : 0 ≤ L*(1+Real.log n) :=
    mul_nonneg hL.le (add_nonneg zero_le_one (Real.log_nonneg h₁))
  intro o ho
  have ha := Nat.le_floor ho
  constructor
  · intro hm
    obtain ⟨h₁,h₂,h₃⟩ := hm.ranges hk hn ha
    obtain ⟨a,b,c⟩ := (hb o ho n).1 hm
    exact Except.triple (hu h₁ (a.mono hl)).1 (hu h₂ (b.mono hl)).1 (hu h₃ (c.mono hl)).2
  intro hs
  obtain ⟨h₁,h₂,h₃⟩ := hs.ranges hk hn ht ha
  obtain ⟨a,b,c⟩ := (hb o ho n).2 hs
  exact Except.triple (hu h₁ a).1 (hu h₂ b).1 (hu h₃ (c.mono hl)).2

end LPP.Deviation
