module

public import LPP.ReportRadius.Rank
import Mathlib.Tactic.Linarith

/-! # The principal radii as a function of the dyadic exponent -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.ReportRadius
open ReportGrid Frequency

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p α γ ζ : ℝ}
  {P Q : Finset ℕ} {N L J l j : ℕ} {D R : ℝ}

def radii (w : ℕ → ℝ) (P : Finset ℕ) (j : ℕ) (D R : ℝ) (r : ℕ) :=
  if r ∈ P then radius (w ∘ level P) j D (rank P r) else R

theorem radii_level {i : ℕ} (hi : i < P.card) (w : ℕ → ℝ) (j : ℕ) (D R : ℝ) :
    radii w P j D R (level P i) = radius (w ∘ level P) j D i := by
  rw [radii,ite_eq_left (level_mem hi),rank_level hi]

theorem radii_lower {w : ℕ → ℝ} (hw : Band (w ∘ level P) P.card)
    (hD : 8^j ≤ D) {i : ℕ} (hi : i ∈ P) :
    8^j ≤ radii w P j D R i := by
  rw [radii,ite_eq_left hi]
  exact hw.radius_lower (rank_lt hi) hD

theorem radii_mono {w : ℕ → ℝ} (hw : Band (w ∘ level P) P.card)
    (hD : 8^j ≤ D) (R : ℝ) {i k : ℕ} (hi : i ∈ P) (hk : k ∈ P) (hik : i < k) :
    8*(radii w P j D R i*w i) ≤ radii w P j D R k*w k := by
  rw [radii,ite_eq_left hi,radii,ite_eq_left hk]
  have he := hw.radius_decrease (rank_anti hk hik) (rank_lt hi) hD
  simpa only [Function.comp_apply,level_rank hi,level_rank hk] using he

theorem radii_fine (h : Bands μ p α γ ζ N L P Q) (hL : 3 ≤ L)
    (j : ℕ) (D R : ℝ) {i : ℕ} (hi : i ∈ Q) :
    radii (W μ p) P j D R i = R := by
  rw [radii,ite_eq_right]
  exact fun hh => by have := h.cross i hi i hh; omega

def grids (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (P : Finset ℕ)
    (J l j : ℕ) (D R v : ℝ) (r : ℕ) : Grid :=
  Grid.level μ p r J l v (radii (W μ p) P j D R r)

theorem across_mono (h : Bands μ p α γ ζ N L P Q) (hL : 3 ≤ L)
    (hw : Band (W μ p ∘ level P) P.card) (hD : 8^j ≤ D) (hR : 0 < R)
    (hc : ∀ i ∈ Q, ∀ k ∈ P, ∀ {u : ℝ}, 1 ≤ u → 8*(R*W μ p i) ≤ u*W μ p k)
    {i k : ℕ} (hi : i ∈ P ∪ Q) (hk : k ∈ P ∪ Q) (hik : i < k)
    (hk' : 8*W μ p i ≤ W μ p k) :
    let d := radii (W μ p) P j D R
    8*(d i*W μ p i) ≤ d k*W μ p k := by
  dsimp only
  rcases Finset.mem_union.mp hi with hi|hi <;> rcases Finset.mem_union.mp hk with hk|hk
  · exact radii_mono hw hD R hi hk hik
  · have := h.cross _ hk _ hi
    omega
  · rw [radii_fine h hL j D R hi]
    exact hc _ hi _ hk ((one_le_pow₀ (by norm_num : (1:ℝ) ≤ 8)).trans (radii_lower hw hD hk))
  rw [radii_fine h hL j D R hi,radii_fine h hL j D R hk,mul_left_comm]
  exact mul_le_mul_of_nonneg_left hk' hR.le

/-- Hierarchy indexed by dyadic exponents, with the natural rank counting
from the coarsest report and the start of the fine band specified separately. -/
structure Hierarchy (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (P Q : Finset ℕ) (J l j : ℕ) (D R ξ : ℝ) : Prop where
  width : Band (W μ p ∘ level P) P.card
  time : Band (fun i => (2:ℝ)^(level P i)) P.card
  loss : ((discarded (W μ p ∘ level P) j D P.card).card:ℝ) ≤ ξ*P.card
  valid : ∀ v : ℝ, ∀ i ∈ P ∪ Q, (grids μ p P J l j D R v i).Valid
  principal : ∀ v : ℝ, ∀ i ∈ P, (grids μ p P J l j D R v i).Principal
  nested : ∀ v : ℝ, ∀ i ∈ P ∪ Q, ∀ k ∈ P ∪ Q, i < k →
    (grids μ p P J l j D R v i).Nested (grids μ p P J l j D R v k)

end LPP.ReportRadius
