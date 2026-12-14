module

public import LPP.ReportMartingale.Six
import Mathlib.Tactic.Linarith

/-! # The fixed-radius earlier boundary and its relative cost -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity Walk

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p D R θ K ℓ L γ₀ C B A β : ℝ}
  {P Q : Finset ℕ} {n k J l j i r : ℕ} {σ : State}

def previous (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (J l : ℕ)
    (B : ℝ) (r : ℕ) :=
  Grid.level μ p r J l (velocity μ p) B

def oldRadius (l : ℕ) (L : ℝ) := ((2:ℝ)^l)/2 + 4 + L

def oldTest (μ : Measure ℝ) [IsProbabilityMeasure μ] (p K ℓ L γ₀ C : ℝ)
    (J l : ℕ) (B : ℝ) (n k : ℕ) :=
  original μ p K ℓ L γ₀ C (fun _ => J) (fun _ => l) (fun _ => B) n k

theorem previous_radius : BoundaryData.radius (previous μ p J l B r) L = oldRadius l L := by
  change (((2:ℕ)^l:ℕ):ℝ)/2+4+L = _
  simp only [oldRadius,Nat.cast_pow,Nat.cast_ofNat]

theorem previous_valid (hh : Hierarchy μ p P Q J l j D R θ) (hr : r ∈ P)
    (hB : 4*(2:ℝ)^l+10 ≤ B) : (previous μ p J l B r).Valid := by
  obtain ⟨h₁,h₂,h₃,h₄,h₅,h₆,_⟩ := hh.valid (velocity μ p) r (Finset.mem_union_left _ hr)
  refine ⟨h₁,h₂,h₃,h₄,h₅,h₆,?_⟩
  change 4*(((2:ℕ)^l:ℕ):ℝ)+10 ≤ B
  simpa only [Nat.cast_pow,Nat.cast_ofNat] using hB

theorem previous_nested (hh : Hierarchy μ p P Q J l j D R θ)
    (hi : i < P.card) (hj : 0 < j)
    (hr : i ∉ discarded (W μ p ∘ level P) j D P.card)
    (hB : 4*(2:ℝ)^l+10 ≤ B) :
    (ordered μ p P J l j D R (velocity μ p) i).Nested
      (previous μ p J l B (level P (i-j))) := by
  obtain ⟨hji,hw⟩ := hh.retained_at (velocity μ p) hi hr
  have hn := hh.nested_at (velocity μ p) hi (show i-j < i by omega)
  have h := hn.toRefines
  exact Finer.nested_of_width (previous_valid hh (level_mem (by omega)) hB)
    ⟨h.velocity,h.rounded,h.time,h.space⟩ hn.short hw.le

theorem seen_cell {g g₀ : Grid} (hf : σ ∉ flag g₀ n k K) :
    (seen g₀ g n k K ℓ σ).1.2.1 = g.locate (chosen k σ) := by
  simp [seen,observe,usual,hf]

theorem source_previous {f : Frame} (hμ : ConditionB μ) (hp : (∫ x,x ∂μ) < p)
    (hf : f.Good) (hg : (previous μ p J l B r).Valid)
    (hn : f.g.Nested (previous μ p J l B r))
    (hc : f.g.locate (chosen k σ) = f.c)
    (hd : f.d = Shape.slope μ p) (hb : f.b = Shape.price μ p)
    (hs : σ ∈ oldTest μ p K ℓ L γ₀ C J l B n k r)
    (hA : 0 < f.A) (hB : 0 ≤ BoundaryData.bound C γ₀ (oldRadius l L))
    (hcost : F μ p r / f.A ≤ A*f.g.D^β)
    (hinner : f.Completion μ none (actual 0 σ).2)
    (hreg : Regular μ none (actual 0 σ).2 f.X f.d f.b f.A f.b₀ f.γ f.C₁ 2 f.m
      (f.g.bottom f.c) (f.g.top f.c)) :
    Finer.Source μ (actual (-startAge n K) σ) (-startAge n K) k f
      ((BoundaryData.bound C γ₀ (oldRadius l L)*A)*f.g.D^β) := by
  let g := previous μ p J l B r
  let t₀ := -startAge n K
  let z := actual t₀ σ
  let y := index ℓ (ordinaryDiff t₀ k z) * ℓ
  have ho : BoundaryData.Good μ none z t₀ k g (f.g.ancestor g f.c)
      f.d f.b (F μ p r) (oldRadius l L) (BoundaryData.bound C γ₀ (oldRadius l L)) y ℓ := by
    rw [← hc,hn.toRefines.locate hf.grid hg,hd,hb,← previous_radius
      (μ := μ) (p := p) (r := r) (J := J) (B := B)]
    exact hs
  exact Finer.source_of_good hf hg hn ho (F_pos hμ hp r) hA hB hcost hinner hreg

end LPP.ReportMartingale
