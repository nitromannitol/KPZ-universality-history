module

public import LPP.SeparationPosition.CoarseRate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Simultaneous whole-segment estimates for Lemma 9.1, pp. 110–111 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter

namespace LPP.SeparationPosition
open Layer Stationary Shape Directional Contact LowerTail SeparationLaw

def CoarsePair (v γ L : ℝ) (n : ℕ) (a b : Site) (s : State) : Prop :=
  Aligned s a b (L*(1+Real.log n)) →
  ∀ π : Path a b, π.IsGeodesic (halfTurn 0 (weights s)) →
  ∀ e t i : ℤ, |e| = 1 → station π t = i →
  ∀ l : ℕ, Covers π e t 0 l →
    |X v e t i π l| ≤ ((layer b-layer a : ℤ):ℝ) * (n:ℝ)^(-γ)

def Coarse (v γ L : ℝ) (n H : ℕ) (s : State) : Prop :=
  ∀ {a b : Site}, SegmentRange n H a b → CoarsePair v γ L n a b s

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C K ω B γ L D : ℝ}

theorem coarse_pair_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hω : 0 < ω) (_hB : 0 < B)
    (hw : ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), (width μ p hT:ℝ) ≤ B*(T:ℝ)^(1-ω))
    (hγ : γ < ω) (hL : 0 < L) (D : ℝ) :
    ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
      Profile.MaxBound μ p ν C → ∀ a b : Site, (n:ℤ) ≤ 4*(layer b-layer a) →
      (ν : Measure State).real {s | ¬ CoarsePair (fraction (ρ μ p)) γ L n a b s} ≤
        (n:ℝ)^(-D) := by
  obtain ⟨R,P,d,c,χ,hR,hP,hd,hc,hχ,h⟩ := pair_tail hμ hp₀ hI hC
  let ε := (ω-γ)/2/P
  have hε : 0 < ε := div_pos (half_pos (sub_pos.mpr hγ)) hP
  have hε' : ε*P+γ < ω := by
    rw [show ε*P = (ω-γ)/2 from div_mul_cancel₀ _ hP.ne']
    linarith only [hγ]
  have hn := tendsto_natCast_atTop_atTop (R := ℝ)
  filter_upwards [eventually_ge_atTop (1:ℕ),hn.eventually (score_threshold hε hL),
    hn.eventually (failure_threshold (d := d) hε hc hχ D),
    hn.eventually (width_threshold (R := R) (B := B) hω hε')] with n hn₁ ht hd' hscale
  intro p hp ν hν hs hm a b hab
  let T := layer b-layer a
  have hT : 0 < T := by unfold T; omega
  have hW : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast hn₁
  have hv : 1 ≤ (n:ℝ)^ε := Real.one_le_rpow hn' hε.le
  apply le_trans _ ((h p hp hν hs hm hT a b rfl _ hv).trans hd')
  refine measureReal_mono ?_
  intro s hh
  by_contra he
  apply hh
  intro hσ π hπ e t i he' hi l hcov
  have hcl : Close p (price μ p) ((n:ℝ)^ε) π s :=
    (hσ.centered hπ p _).trans ht
  have hdiam := le_of_not_gt (fun hx => he ⟨π,hcl,hx⟩)
  apply (X_le_diam _ hW he' hi hcov le_rfl).trans
  exact (mul_le_mul hdiam (hw p hp hT) hW.le (by positivity)).trans
    (hscale T (by exact_mod_cast hab))

end LPP.SeparationPosition
