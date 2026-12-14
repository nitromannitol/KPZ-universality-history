module

public import LPP.Nearby.Zone
public import LPP.Nearby.Centers
public import LPP.Nearby.Separation
public import LPP.Nearby.Width
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Nearby directions with controlled widths, Lemma 6.12, pp. 85–87 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Nearby
open Directional Shape Contact LowerTail Slab Growth Frequency
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

/-- The same sequence works at every dyadic multiple of H. -/
theorem lemma_6_12 (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ a b ε L S D d C M : ℝ, (∫ x, x ∂μ) < a ∧ a ≤ b ∧ ε ∈ Ioo (0:ℝ) (1/10) ∧
      0 < L ∧ 1 ≤ S ∧ 1 ≤ D ∧ 0 < d ∧ 0 < C ∧ 0 < M ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), IsRecord μ p hH α B →
      ∀ σ : ℝ, |σ| = 1 → ∃ z : ℕ → ℝ, ∀ l : ℕ,
        let R := (width μ p hH:ℝ)/H
        let q := fun i => σ * (fraction (ρ μ (z i)) - fraction (ρ μ p))
        z l ∈ Icc a b ∧ |z l - p| ≤ L*costPerWidth μ p hH ∧
        IsRecord μ (z l) hH α D ∧
        costScale μ (z l) hH ≤ S*costScale μ p hH ∧
        costScale μ p hH ≤ S*costScale μ (z l) hH ∧
        (width μ (z l) hH:ℝ) ≤ S*width μ p hH ∧
        (width μ p hH:ℝ) ≤ S*width μ (z l) hH ∧
        d*R ≤ q l ∧ q l ≤ C*R ∧ d*(2:ℝ)^(-ε*l)*R ≤ q l-q (l+1) ∧
        (width μ (z l) (mul_pos (dyadic_pos l) hH):ℝ) ≤
          M*(2:ℝ)^(-4*ε*l)*R*((2:ℝ)^l*H) := by
  obtain ⟨a,b,γ,S,D,c,C,P,ha,hab,hγ,hS,hD,hc,hC,hP,hz⟩ := zone hμ hp₀ hI hα hB
  obtain ⟨ε,hε,hw⟩ := nearby_width hμ ha hab hS hγ
  let θ := min ε (ε/P)
  have hθ : 0 < θ := lt_min hε.1 (div_pos hε.1 hP)
  have he : P * θ ≤ ε := (le_div_iff₀' hP).mp (min_le_right ..)
  obtain ⟨k,hk,hkγ,hi⟩ := exists_intervals hγ hθ
  obtain ⟨d,hd,hs⟩ := separation (P:=P) (C:=C) hμ ha hc hγ hθ hk hkγ
  obtain ⟨M,hM,hwidth⟩ := hw θ ⟨hθ,min_le_left ..⟩ (20*C/k) (by positivity)
  refine ⟨a,b,ε,4*γ,S,D,d,C,M,ha,hab,hε,by positivity,hS,hD,hd,hC,hM,?_⟩
  intro p hp H hH hr σ hσ
  have h := hz p hp hH hr
  have hp' := hp₀.trans_le hp.1
  have hW : 0 < (width μ p hH:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hΔ : 0 < costPerWidth μ p hH := div_pos (costScale_pos hμ hp' hH) hW
  have hR := div_pos hW (Int.cast_pos (R:=ℝ) |>.mpr hH)
  obtain ⟨I⟩ := hi p σ _ hσ hΔ
  obtain ⟨z,hm,hu⟩ := centers hμ hγ hΔ hR hk hC (ha.trans_le h.left) h.upper I
  refine ⟨z,?_⟩
  intro l
  have hnear := I.near l _ (hm l)
  obtain ⟨hl,hleft,hrec,h₁,h₂,h₃,h₄⟩ := h.nearby _ hnear
  obtain ⟨h₅,h₆,h₇⟩ := hs hσ hΔ hR h.left h.upper h.lower I z hm l
  refine ⟨hl,hnear,hrec,h₁,h₂,h₃,h₄,h₅,h₆,?_,
    hwidth p h.mem _ hl hH h₁ (ha.trans_le hleft) l (hu l)⟩
  refine le_trans ?_ h₇
  gcongr
  · norm_num

end LPP.Nearby
