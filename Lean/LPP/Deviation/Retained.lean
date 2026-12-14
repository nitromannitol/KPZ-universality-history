module

public import LPP.Deviation.Three
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Combining the record-gap and random exceptional sets, pp. 112–113 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Deviation
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open Frequency Contact SeparationLaw Annulus
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p α α₀ c C M J ξ γ R ε K L : ℝ}
    {n j₀ : ℕ} {s : State} {Ξ : Tilts μ p α j₀ c C}

def Retained (Ξ : Tilts μ p α j₀ c C) (α₀ M J ξ γ R K L : ℝ) (n : ℕ) (s : State) :=
  ∀ r : ℕ, (r:ℝ) ≤ γ*(Nat.log 2 n:ℝ)/2 → r ∈ records μ p α₀ →
    (∀ u ≤ r, 2*α*gap μ p α u ≤ ξ*((r:ℝ)-u)) →
    ∀ {x y : Site}, SegmentRange n ⌊(n:ℝ)^K⌋₊ x y → Aligned s x y (L*(1+Real.log n)) →
    ∀ π : Path x y, π.IsGeodesic (halfTurn 0 (weights s)) →
    ∀ e t i : ℤ, |e| = 1 → station π t = i → Covers π e t 0 (layer y-layer x).toNat →
    AllTests Ξ (fraction (ρ μ p)) e t i (⌈2*K⌉₊*Nat.log 2 n) r M ξ J
      (halfTurn 0 (weights s)) → ∀ l ≤ 8*2^r, |X (fraction (ρ μ p)) e t i π l| ≤ R * W μ p r

theorem uniform_of_tests (hγ : γ < 1) (hξ : 0 < ξ) (hM : 1 ≤ M)
    (hgap : ((badGap μ p α₀ α ξ (Nat.log 2 n)).card:ℝ) ≤ ε/2*Nat.log 2 n)
    (ha : halfTurn 0 (weights s) ∉ alarms Ξ M J ξ (ε/2) K n)
    (hr : Retained Ξ α₀ M J ξ γ R K L n s) : Uniform μ p α₀ γ R ε K L n s := by
  let N := Nat.log 2 n
  let H := ⌊(n:ℝ)^K⌋₊
  let T := ⌈2*K⌉₊*N
  let ω := halfTurn 0 (weights s)
  have hb (e t i : ℤ) (he : |e| = 1) (hi : (i,t) ∈ box H) :
      ω ∉ high Ξ M J ξ (ε/2) e t i N T := by
    intro h
    apply ha
    refine mem_iUnion₂.mpr ⟨(i,t),hi,?_⟩
    rcases orientation he with rfl | rfl
    · exact Or.inl h
    exact Or.inr h
  intro x y hxy hscore
  have h₀ := hxy.lo
  have hle : ((layer y-layer x).toNat:ℤ) ≤ layer y-layer x := by omega
  have aux (e t i : ℤ) (he : |e| = 1) (hi : (i,t) ∈ box H)
      (hc : ∀ π : Path x y, station π t = i ∧ Covers π e t 0 (layer y-layer x).toNat) :
      ControlledPath μ p α₀ γ R ε n s x y e t i := by
    let E := badGap μ p α₀ α ξ N
    let F := Annulus.lost Ξ M J ξ e t i N T ω
    have hh : (F.card:ℝ) ≤ ε/2*N := small_loss hM hξ (hb e t i he hi)
    refine ⟨E ∪ F,?_,?_⟩
    · have h := (Nat.cast_le (α:=ℝ)).mpr (Finset.card_union_le E F)
      rw [Nat.cast_add] at h
      change (E.card:ℝ) ≤ ε/2*N at hgap
      change ((E ∪ F).card:ℝ) ≤ ε*N
      linarith only [hgap,hh,h]
    intro r hrec ht h π hπ
    have hn : (r:ℝ) ≤ N := by
      change (r:ℝ) ≤ γ*(N:ℝ)/2 at ht
      nlinarith only [ht,hγ,Nat.cast_nonneg (α:=ℝ) N]
    have hn' := Nat.cast_le.mp hn
    obtain ⟨he',hf⟩ := not_or.mp (mt Finset.mem_union.mpr h)
    exact hr r ht hrec (retained_gap hn' hrec he') hxy hscore π hπ e t i he
      (hc π).1 (hc π).2 (all_tests he hn' hf)
  exact ⟨aux 1 _ _ abs_one hxy.start (fun π => covers_first π hle),
    aux (-1) _ _ (by norm_num) hxy.last (fun π => covers_last π hle)⟩

end LPP.Deviation
