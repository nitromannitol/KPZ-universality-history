module

public import LPP.Alternation.Control
public import LPP.Alternation.Length
public import LPP.Alternation.Restricted
public import LPP.Comparison.Product
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Two alternating paths force simultaneous score comparisons, p. 99 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Alternation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity LocalKernel
open scoped Classical


open Comparison

def alternating (d q A v c W D r ε : ℝ) (T : ℤ) (U : Finset ℤ) (P : ℕ) : Set ArrayEnv :=
  {ω | ∃ i j k l : ℤ, ∃ π : Path (site i 0) (site j T), ∃ τ : Path (site k 0) (site l T),
    |x v c W (site i 0)| ≤ D ∧ |x v c W (site j T)| ≤ D ∧
    |x v c W (site k 0)| ≤ D ∧ |x v c W (site l T)| ≤ D ∧
    Near ω d q A ε π ∧ Near ω d q A ε τ ∧
    ∃ t : ℕ → ℤ, (∀ j, j ≤ P+1 → t j ∈ U) ∧ (∀ j, j ≤ P → t j < t (j+1)) ∧
      Alternates v c W r t P π τ}

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p v c W d q A D r ε b θ ξ X M R : ℝ}
    {T n : ℤ} {hT : 0 < T} {U : Finset ℤ} {G : Finset ℝ} {N P : ℕ}
    {ω : ArrayEnv}

theorem alternating_mono {ε' : ℝ} (hA : 0 ≤ A) (he : ε ≤ ε') :
    alternating d q A v c W D r ε T U P ⊆ alternating d q A v c W D r ε' T U P := by
  rintro ω ⟨i,j,k,l,π,τ,hi,hj,hk,hl,hπ,hτ,ht⟩
  exact ⟨i,j,k,l,π,τ,hi,hj,hk,hl,hπ.mono hA he,hτ.mono hA he,ht⟩

theorem force_comparisons (hA : 0 < costScale μ p hT) (hW : 0 < (width μ p hT:ℝ))
    (hD : 1 ≤ D) (hr : 0 < r) (hε : ε ∈ Icc (0:ℝ) 1)
    (hθ : 0 < θ) (hξ : 0 < ξ) (hX : 0 ≤ X) (hM : 0 ≤ M)
    (hU : Spaced U T b) (hn : 0 ≤ n) (hl : (T:ℝ)/R ≤ n) (hu : (n:ℝ) < b*T)
    (hsize : M*((n:ℝ)/T)^ξ ≤ r/100) (he : X*(4*(D/N))^θ ≤ ε)
    (hgrid : ∀ y : ℝ, |y| ≤ M → ∃ z ∈ G, |y-z| ≤ r/100)
    {Z : Finset Prices}
    (hZ : ∀ i j : ℤ,
      |x (fraction (ρ μ p)) c (width μ p hT) (site i 0)| ≤ D →
      |x (fraction (ρ μ p)) c (width μ p hT) (site j T)| ≤ D →
      ∃ Y ∈ Z, Covers (fraction (ρ μ p)) c (width μ p hT) D (D/N) T i j Y)
    (hreg : Regular ω (Shape.slope μ p) (price μ p) (costScale μ p hT)
      (fraction (ρ μ p)) c (width μ p hT) D M ξ T)
    (hpairs : UniformPairs μ p hT 0 c (D+1) θ X ω)
    (halt : ω ∈ alternating (Shape.slope μ p) (price μ p) (costScale μ p hT)
      (fraction (ρ μ p)) c (width μ p hT) D r ε T U P) :
    ∃ Y ∈ Z, ∃ m ∈ schedules U G n P, Eligible T R r m ∧
      ∀ i, ω ∈ agrees Y 0 T (Shape.slope μ p) (price μ p) (costScale μ p hT)
        ε (fraction (ρ μ p)) c (width μ p hT) r m i := by
  obtain ⟨i,j,k,l,π,τ,hi,hj,hk,hℓ,hπ,hτ,t,ht,hlt,ha⟩ := halt
  have hc (u) (h : u ≤ P+1) := hU.inside _ (ht u h)
  have hg (u) (h : u ≤ P) : t u+n < t (u+1) := by
    have hx := hu.trans_le (hU.gap _ (ht u (by omega)) _ (ht (u+1) (by omega)) (hlt u h))
    have hy : (t u:ℝ)+n < t (u+1) := by linarith only [hx]
    exact_mod_cast hy
  have hd : D ≤ D+1 := le_add_of_nonneg_right zero_le_one
  obtain ⟨m,hm,hw⟩ := witnesses hT hW hA hr hε hξ hM hreg
    (layer_site ..) (layer_site ..) (layer_site ..) (layer_site ..)
    (hi.trans hd) (hj.trans hd) (hk.trans hd) (hℓ.trans hd)
    hc hn hg hsize hgrid hπ hτ ha
  obtain ⟨hs,hf⟩ := hm.eligible hU ht hn hl hg
  obtain ⟨Y,hy,h⟩ := hZ i j hi hj
  exact ⟨Y,hy,m,hs,hf,agrees_of_witnesses hT hA hr hε hξ hM hreg hc hsize hm hw h.left h.right
    (fun _ _ => by rw [h.first]) (fun _ _ => by rw [h.last])
    (fun _ e => (h.lower _ e).trans hd) (fun _ e => (h.upper _ e).trans hd)
    (h.bound hD hθ hX hA hpairs he π.le)⟩

end LPP.Alternation
