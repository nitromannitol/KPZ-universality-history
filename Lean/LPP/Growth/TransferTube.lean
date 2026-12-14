module

public import LPP.Growth.TransferTubeBasic
public import LPP.Growth.EmptySide
import Mathlib.Tactic.Linarith

/-! # Suppression of high scores in a tube at the original label, pp. 69–70 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped Topology

namespace LPP.Growth
open Shape

/-- The tube event restricted to endpoints on a specified side. -/
def sideTube (l : ℤ) (ρ R p q Z σ : ℝ) : Set (Site → ℝ) :=
  {ω | ∃ y : ℤ, ∃ a : Path 0 (y,l-1),
    (∀ v, a.Visits v → |Tube.position ρ v| ≤ R) ∧
    0 ≤ σ * ((y:ℝ) - ρ*l) ∧ Z < a.rowScore ω p q}

namespace FlatSeq

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ σ u M : ℝ} {l : ℕ → ℤ}
  (f : FlatSeq μ p₀ p₁) (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
  (hl : ∀ n, 0 < l n) (hml : ∀ᶠ n in atTop, f.m n ≤ l n ∧ l n ≤ 2*f.m n)

include hμ hp₀ hl hml

/-- For a side of positive limiting length shift toward the endpoint.
On a vanishing side, exclude distant endpoints and shift the remaining
ones toward the other side. -/
theorem side_tube (hσ : |σ| = 1) (hu : 0 < u) (hM : 0 < M) :
    Tendsto (fun n => iid μ (sideTube (l n) (f.ρ n) (M*f.W n) (f.p n)
      (price μ (f.p n)) (u*f.A n) σ)) atTop (𝓝 0) := by
  rcases (f.side_nonneg σ).eq_or_lt with hz | ha
  · have hσ' : |-σ| = 1 := by rw [abs_neg, hσ]
    have ha' : 0 < f.side (-σ) := by
      have he : f.side σ + f.side (-σ) = 1 := by
        rcases side_sign hσ with rfl | rfl
        · exact f.side_add
        rw [neg_neg, add_comm]
        exact f.side_add
      linarith only [hz,he]
    obtain ⟨δ,hδ,htr⟩ := f.transfer_near hμ hp₀ hl hml hσ' ha' hu
    have hh := (f.empty_side hμ hp₀ hl hml hσ hz.symm hδ hu).add
      (f.shift_tube hμ hp₀ hl hml hσ' ha' hu hM)
    rw [add_zero] at hh
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hh
      (Eventually.of_forall fun _ => bot_le) ?_
    filter_upwards [htr] with n hn
    refine le_trans (measure_mono ?_) (measure_union_le _ _)
    rintro ω ⟨y,a,ht,_,hscore⟩
    by_cases h : δ * f.W n < σ * ((y:ℝ) - f.ρ n * l n)
    · exact Or.inl ⟨y,a,h,hscore⟩
    exact Or.inr ⟨y,a,ht,hn ω y a (by rw [neg_mul]; exact neg_le_neg (not_lt.mp h)) hscore⟩
  · obtain ⟨δ,hδ,htr⟩ := f.transfer_near hμ hp₀ hl hml hσ ha hu
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      (f.shift_tube hμ hp₀ hl hml hσ ha hu hM) (Eventually.of_forall fun _ => bot_le) ?_
    filter_upwards [htr] with n hn
    apply measure_mono
    rintro ω ⟨y,a,ht,hy,hscore⟩
    exact ⟨y,a,ht,hn ω y a
      ((neg_nonpos.mpr (mul_pos hδ (f.Wpos hμ hp₀ n)).le).trans hy) hscore⟩

/-- Uniformly over heights between the central height and twice that
height, no path confined to a fixed multiple of the width achieves a
fixed positive multiple of the central scale with nonvanishing probability. -/
theorem original_tube (hu : 0 < u) (hM : 0 < M) :
    Tendsto (fun n => iid μ (originTube (l n) (f.ρ n) (M*f.W n) (f.p n)
      (price μ (f.p n)) (u*f.A n))) atTop (𝓝 0) := by
  have hh := (f.side_tube hμ hp₀ hl hml (σ := 1) (by norm_num) hu hM).add
    (f.side_tube hμ hp₀ hl hml (σ := -1) (by norm_num) hu hM)
  rw [add_zero] at hh
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hh
    (fun _ => bot_le) fun n => le_trans (measure_mono ?_) (measure_union_le _ _)
  rintro ω ⟨y,a,ht,hscore⟩
  rcases le_total 0 ((y:ℝ) - f.ρ n * l n) with hy | hy
  · exact Or.inl ⟨y,a,ht,by rw [one_mul]; exact hy,hscore⟩
  exact Or.inr ⟨y,a,ht,by rw [neg_one_mul]; exact neg_nonneg.mpr hy,hscore⟩

end FlatSeq
end LPP.Growth
