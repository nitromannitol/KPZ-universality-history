module

public import LPP.Growth.ShiftTube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Transferring a high score to a nearby label, p. 69 -/

@[expose] public section
noncomputable section
open MeasureTheory Filter
open scoped Topology

namespace LPP.Growth
open Shape

private theorem transfer_bound {σ p p' ρ u A L m l y δ ψ : ℝ}
    (hσ : |σ| = 1) (hs : 0 < σ * (p-p')) (hu : 0 < u) (hA : 0 < A) (hm : 0 < m)
    (hl : 0 ≤ l) (hlm : l ≤ 2*m)
    (hd : δ * (σ * ((p-p') * L)) ≤ u/4)
    (hp : ψ / (A/m) ≤ u/8) (hy : -(δ * (A*L)) ≤ σ * (y - ρ*l)) :
    -(u*A/2) ≤ (p-p')*(y - ρ*l) - l*ψ := by
  have he : σ * σ = 1 := by rw [← sq, ← sq_abs, hσ, one_pow]
  have hb := mul_le_mul_of_nonneg_left hy hs.le
  rw [show σ*(p-p') * (σ*(y-ρ*l)) = (p-p')*(y-ρ*l) by
    rw [mul_mul_mul_comm, he, one_mul]] at hb
  have h₁ : -(u*A/4) ≤ (p-p')*(y - ρ*l) := by
    linarith only [hb, mul_le_mul_of_nonneg_right hd hA.le]
  have hψ := (div_le_iff₀ (div_pos hA hm)).mp hp
  have h₂ : l * ψ ≤ u*A/4 := by
    refine (mul_le_mul_of_nonneg_left hψ hl).trans
      ((mul_le_mul_of_nonneg_right hlm (by positivity)).trans_eq ?_)
    field_simp
    ring
  linarith only [h₁,h₂]

namespace FlatSeq

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ σ u : ℝ} {l : ℕ → ℤ}
  (f : FlatSeq μ p₀ p₁) (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
  (hl : ∀ n, 0 < l n) (hml : ∀ᶠ n in atTop, f.m n ≤ l n ∧ l n ≤ 2*f.m n)

include hμ hp₀ hl hml

/-- The same path retains at least half the threshold under the shift.
Its endpoint may lie a small distance into the opposite side. -/
theorem transfer_near (hσ : |σ| = 1) (ha : 0 < f.side σ) (hu : 0 < u) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ᶠ n in atTop,
      ∀ (ω : Site → ℝ) (y : ℤ) (a : Path 0 (y,l n-1)),
        -(δ*f.W n) ≤ σ*((y:ℝ)-f.ρ n*l n) →
        u*f.A n < a.rowScore ω (f.p n) (price μ (f.p n)) →
        u*f.A n/2 < a.rowScore ω (f.shift σ n) (price μ (f.shift σ n)) := by
  let δ := u * f.side σ / 8
  obtain ⟨h₁,h₂⟩ := f.shift_limit hμ hp₀ hσ ha
  have hlim := (h₁.const_mul σ).const_mul δ
  have he : δ * (σ * (σ / f.side σ)) = u / 8 := by
    have he' : σ * σ = 1 := by rw [← sq, ← sq_abs, hσ, one_pow]
    rw [← mul_div_assoc, he']
    unfold δ
    field_simp
  rw [he] at hlim
  refine ⟨δ, by unfold δ; positivity, ?_⟩
  filter_upwards [f.shift_sign hμ hp₀ hσ ha, hml,
    hlim.eventually (gt_mem_nhds (by linarith : u/8 < u/4)),
    h₂.eventually (gt_mem_nhds (by positivity : 0 < u/8))] with n hn hmln hd hp
  intro ω y a hy hscore
  have h := transfer_bound (y := (y:ℝ)) (ρ := f.ρ n) (δ := δ) (L := f.L n) hσ hn hu
    (f.Apos hμ hp₀ n) (Int.cast_pos.mpr (f.mpos n)) (Int.cast_pos.mpr (hl n)).le
    (by exact_mod_cast hmln.2) hd.le hp.le hy
  have heq := rowScore_label_change (f.hρ n) (f.shift σ n) ω a
  simp at heq
  linarith only [h, heq, hscore]

end FlatSeq
end LPP.Growth
