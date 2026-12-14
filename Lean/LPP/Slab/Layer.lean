module

public import LPP.Slab.LayerScale
public import LPP.Slab.Displacement
public import LPP.Slab.Localization
public import LPP.Density.Split
import Mathlib.Tactic.Linarith

/-! # A stationary increment on a single layer, (6.7) on p. 74

Split the increment at the first minimizing column. The first-entrance
estimate controls the increment to that column, and the row estimate
controls the remaining horizontal increment.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Real

namespace LPP.Slab
open LowerTail Stationary Directional Shape Profile

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C : ℝ}

private theorem layer_split {p q B A L L' ρ z : ℝ} {l : ℤ} {j w : ℕ} {s : State}
    (hA : 0 < A) (hz : 0 ≤ z) (h₁ : A ≤ B * L) (h₂ : L' ≤ B * L)
    (hl : Localized p q ρ l j A w z s)
    (hr : |centered p q (-l,l) (j,l) s| ≤ z * L') :
    |Z (p-q) l s| ≤ 2*B*z*L := by
  rw [Density.split_Z_point p q l j]
  refine (abs_sub _ _).trans ?_
  have ht := (div_le_iff₀ hA).mp hl.1
  linarith only [hr.trans (mul_le_mul_of_nonneg_left h₂ hz),
    ht.trans (mul_le_mul_of_nonneg_left h₁ hz)]

variable (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁) (hC : 0 < C)
include hμ hp₀ hI hC

/-- A uniform tail bound for the centered increment at distance `l` on
a layer, stated using the unnormalized variable. -/
theorem layer_tail :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → MaxBound μ p ν C →
      ∀ l : ℤ, 0 < l → ∀ z : ℝ, 0 ≤ z →
        (ν:Measure State).real {s | z * Λ μ p l < |Z (slope μ p) l s|} ≤
          D * exp (-c * z^χ) := by
  obtain ⟨B,hB,hsc⟩ := layer_scales hμ hp₀ hI
  obtain ⟨D,c,χ,hD,hc,hχ,hlo⟩ := localization_firstMin hμ hp₀ hI hC
  obtain ⟨E,b,γ,hE,hb,hγ,hrow⟩ := row_abs hμ hp₀ hI hC
  let d := min c b
  let ξ := min χ γ
  have hd : 0 < d := lt_min hc hb
  have hξ : 0 < ξ := lt_min hχ hγ
  have hK : 0 < 2*B := by positivity
  refine ⟨max (D+E) (exp d),d/(2*B)^ξ,ξ,by positivity,by positivity,hξ,?_⟩
  intro p hp ν hν hs hmax l hl
  let P := fun u : ℝ => (ν:Measure State).real {s | u * Λ μ p l < |Z (slope μ p) l s|}
  refine rescale_stretched_tail hK hd hξ P (fun _ => measureReal_le_one) ?_
  intro z hz
  have hp' := hp₀.trans_le hp.1
  obtain ⟨ρ,hρ⟩ := contacts_nonempty hμ hp'
  let j := firstMin μ p hl
  let n := l.toNat + j
  have ht := hlo p hp hν hs hmax hl ρ hρ z hz
  have hr := hrow p hp hν hs hmax n (by unfold n; omega) (-l) j l
    (by rw [abs_le]; unfold n; omega) z hz
  have ht' := ht.trans (mul_le_mul_of_nonneg_left
    (exp_power_mono hd.le (min_le_left ..) (min_le_left χ γ) hz) hD.le)
  have hr' := hr.trans (mul_le_mul_of_nonneg_left
    (exp_power_mono hd.le (min_le_right ..) (min_le_right χ γ) hz) hE.le)
  rw [add_mul]
  refine le_trans (measureReal_mono ?_) ((measureReal_union_le _ _).trans (add_le_add ht' hr'))
  intro s he
  by_contra hbad
  simp only [mem_union,mem_ofPred_eq,not_or,not_not,not_lt] at hbad
  obtain ⟨h₁,h₂⟩ := hsc p hp hl
  exact (not_lt_of_ge (layer_split (costScale_pos hμ hp' hl) (zero_le_one.trans hz)
    h₁ h₂ hbad.1 hbad.2)) he

/-- The normalized version of (6.7). -/
theorem layer_ratio_tail :
    ∃ D c χ : ℝ, 0 < D ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → MaxBound μ p ν C →
      ∀ l : ℤ, 0 < l → ∀ z : ℝ, 0 ≤ z →
        (ν:Measure State).real {s | z < |Z (slope μ p) l s / Λ μ p l|} ≤
          D * exp (-c * z^χ) := by
  obtain ⟨D,c,χ,hD,hc,hχ,h⟩ := layer_tail hμ hp₀ hI hC
  refine ⟨D,c,χ,hD,hc,hχ,?_⟩
  intro p hp ν hν hs hmax l hl z hz
  have ht := Λ_pos hμ (hp₀.trans_le hp.1) l
  simp only [abs_div,abs_of_pos ht,lt_div_iff₀ ht]
  exact h p hp hν hs hmax l hl z hz

end LPP.Slab
