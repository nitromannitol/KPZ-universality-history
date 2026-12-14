module

public import LPP.SeparationPosition.SegmentTerminal
import Mathlib.Tactic.Linarith

/-! # Retained scales for an aligned segment in either orientation, Lemma 9.1 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter

namespace LPP.SeparationPosition
open Frequency Layer SeparationLaw Stationary LowerTail

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ a₀ K γ : ℝ}

theorem segment_bound (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (ha₀ : a₀ ∈ Ioo (0:ℝ) 1) (hK : 1 ≤ K) (hγ : γ ∈ Ioo (0:ℝ) 1) :
    ∃ κ M₀ : ℝ, κ ∈ Ioc (0:ℝ) 1 ∧ 1 ≤ M₀ ∧ ∀ a ∈ Ioo (0:ℝ) 1,
    ∀ {M ξ J c C : ℝ} {j₀ : ℕ}, M₀ ≤ M → ξ ∈ Ioc (0:ℝ) 1 → 6*ξ ≤ κ →
      4 ≤ J → 2 ≤ J*ξ → 0 < j₀ → 0 < c →
    ∃ R : ℝ, 0 < R ∧ ∀ᶠ n : ℕ in atTop,
    let N := Nat.log 2 n
    let H := ⌊(n:ℝ)^K⌋₊
    ∀ p ∈ Icc p₀ p₁, ∀ Ξ : Tilts μ p a j₀ c C, ∀ r : ℕ,
      (r:ℝ) ≤ γ*N/2 → r ∈ records μ p a₀ →
      (∀ u ≤ r, 2*a*gap μ p a u ≤ ξ*((r:ℝ)-u)) →
    ∀ {v L : ℝ} {x y : Site} {s : State} {π : Path x y},
      v ∈ Icc (0:ℝ) 1 → Unique (halfTurn 0 (weights s)) →
      Coarse v γ L n H s → SegmentRange n H x y →
      Aligned s x y (L*(1+Real.log n)) → π.IsGeodesic (halfTurn 0 (weights s)) →
    ∀ e t i : ℤ, |e| = 1 → station π t = i → Covers π e t 0 (layer y-layer x).toNat →
      AllTests Ξ v e t i (⌈2*K⌉₊*N) r M ξ J (halfTurn 0 (weights s)) →
      ∀ l ≤ 8*2^r, |X v e t i π l| ≤ R * W μ p r := by
  obtain ⟨κ,M₀,hκ,hM₀,hs⟩ := record_bound hμ hp₀ hI ha₀
  refine ⟨κ,M₀,hκ,hM₀,?_⟩
  intro a ha M ξ J c C j₀ hM hξ hξκ hJ hJξ h₀ hc
  obtain ⟨R,hR,h⟩ := hs a ha hM hξ hξκ hJ hJξ h₀ hc (C := C)
  refine ⟨R,hR,?_⟩
  filter_upwards [eventually_ge_atTop (2^12:ℕ),segment_terminal hγ.1 hc] with n hn ht
  intro N H p hp Ξ r hr hm hg v L x y s π hv hu hcoarse hseg ha' hπ e t i he hi hcov htests
  let τ := (layer y-layer x).toNat
  have hlo := hseg.lo
  have hhi := hseg.hi
  have hlo' : n ≤ 4*τ := by unfold τ; omega
  have hhi' : τ ≤ H := by unfold τ; omega
  obtain ⟨k,hk,hk',hτ,hτ'⟩ := segment_cutoff hK hγ hn hlo' hhi' hr
  have hc' (u : ℕ) (hu' : u ≤ 4*2^k) : Covers π e t 0 u :=
    fun j hj => hcov j ⟨hj.1,hj.2.trans (hu'.trans hτ)⟩
  refine h p hp Ξ hk hm hg hv he hi hu hπ (hc' _ le_rfl) ?_ (ht r k τ hr hτ') ?_
  · intro l hl
    have heq : (τ:ℝ) = ((layer y-layer x:ℤ):ℝ) := by
      have hτ₀ : (τ:ℤ) = layer y-layer x := Int.toNat_of_nonneg (by omega)
      exact_mod_cast hτ₀
    rw [heq]
    exact hcoarse hseg ha' π hπ e t i he hi l (hc' l (by omega))
  · exact fun j hj hj' hj₀ σ hσ m hu' => htests j hj hj' hj₀ σ hσ m ⟨hu'.1,hu'.2.trans hk'⟩

end LPP.SeparationPosition
