module

public import LPP.Growth.EmptySideCost
import Mathlib.Tactic.Linarith

/-! # Excluding high scores on a side of vanishing relative length, p. 69

We take the first lattice column beyond the prescribed threshold on the
chosen side. If the high-score event has positive mass, such a column
exists. Exchanging tails at this intervening column via `reach_to_cost`
then contradicts the uniform cost bound on the side.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal

namespace LPP.Growth
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p σ δ u : ℝ}

private theorem separating_column {x b : ℝ} {i : ℕ} {S : Set ℕ} (hσ : |σ| = 1)
    (hS : S = {j : ℕ | b < σ * ((j:ℝ) - x)}) (h : S.Nonempty) (hi : i ∉ S) :
    ∃ y ∈ S, ∀ j ∈ S, (i ≤ y ∧ y ≤ j) ∨ (j ≤ y ∧ y ≤ i) := by
  have hsep : ∀ j ∈ S, σ * ((i:ℝ) - x) < σ * ((j:ℝ) - x) := by
    rw [hS] at hi ⊢
    exact fun _ hj => (not_lt.mp hi).trans_lt hj
  rcases side_sign hσ with rfl | rfl
  · have hy := Nat.sInf_mem h
    have he := hsep _ hy
    rw [one_mul, one_mul] at he
    have hi' : (i:ℝ) ≤ (sInf S:ℕ) := by linarith
    exact ⟨_,hy,fun _ hj => .inl ⟨by exact_mod_cast hi', Nat.sInf_le hj⟩⟩
  · have hu : ∀ j ∈ S, j ≤ i := by
      intro j hj
      have he := hsep j hj
      have hj' : (j:ℝ) ≤ i := by linarith only [he]
      exact_mod_cast hj'
    have hb : BddAbove S := ⟨i, fun _ hj => hu _ hj⟩
    have hy := Nat.sSup_mem h hb
    exact ⟨_,hy,fun _ hj => .inr ⟨le_csSup hb hj,hu _ hy⟩⟩

private theorem far_event_lt (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    {l : ℤ} (hl : 0 < l) (hσ : |σ| = 1) {x b a V η : ℝ}
    (ha : 0 ≤ a) (hV : costScale μ p hl ≤ V) (hη : 0 < η)
    (hc : ∀ j : ℕ, b < σ * ((j:ℝ) - x) →
      max V ((48*1*η+128) * V / η^2) < endpointCost μ p hl j) :
    (iid μ).real {ω | ∃ y : ℤ, ∃ r : Path 0 (y,l-1),
      b < σ * ((y:ℝ) - x) ∧ a < r.rowScore ω p (price μ p)} < η := by
  let S := {j : ℕ | b < σ * ((j:ℝ) - x)}
  have hV' := (costScale_pos hμ hp hl).trans_le hV
  have hi : firstMin μ p hl ∉ S := by
    intro hi
    have h := (le_max_left ..).trans_lt (hc _ hi)
    rw [firstMin_spec hμ hp] at h
    exact h.not_ge ((minCost_le_scale hμ hp hl).trans hV)
  by_contra! hprob
  have hreach : η ≤ (iid μ).real (reachesScore p (price μ p) hl S (-(1 * V))) := by
    refine hprob.trans (measureReal_mono ?_)
    rintro ω ⟨y,r,hy,hr⟩
    have hy' : 0 ≤ y := r.le.1
    obtain ⟨j,rfl⟩ := Int.eq_ofNat_of_zero_le hy'
    rw [Int.cast_natCast] at hy
    exact ⟨j,hy,(show -(1 * V) ≤ a by linarith).trans
      (hr.le.trans (r.rowScore_le ..))⟩
  obtain ⟨_,j,hj,_⟩ := nonempty_of_measureReal_ne_zero (hη.trans_le hreach).ne'
  obtain ⟨y,hy,hsep⟩ := separating_column hσ (x := x) (b := b) (S := S) rfl ⟨j,hj⟩ hi
  have hbound := reach_to_cost hμ hp hV (le_refl 1) S hsep hη hreach
  have hlarge := (le_max_right ..).trans_lt (hc y hy)
  rw [div_lt_iff₀ (sq_pos_of_pos hη), mul_comm _ (η^2)] at hlarge
  exact hlarge.not_ge hbound

namespace FlatSeq

variable {p₀ p₁ : ℝ} (f : FlatSeq μ p₀ p₁)

/-- A high score cannot occur at a macroscopic distance into a side
whose relative length tends to zero. -/
theorem empty_side (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    {l : ℕ → ℤ} (hl : ∀ n, 0 < l n)
    (hml : ∀ᶠ n in atTop, f.m n ≤ l n ∧ l n ≤ 2 * f.m n)
    (hσ : |σ| = 1) (hzero : f.side σ = 0) (hδ : 0 < δ) (hu : 0 < u) :
    Tendsto (fun n => iid μ {ω | ∃ y : ℤ, ∃ a : Path 0 (y,l n - 1),
      δ * f.W n < σ * ((y:ℝ) - f.ρ n * l n) ∧
      u * f.A n < a.rowScore ω (f.p n) (price μ (f.p n))}) atTop (𝓝 0) := by
  let E (n : ℕ) := {ω | ∃ y : ℤ, ∃ a : Path 0 (y,l n - 1),
    δ * f.W n < σ * ((y:ℝ) - f.ρ n * l n) ∧
    u * f.A n < a.rowScore ω (f.p n) (price μ (f.p n))}
  suffices Tendsto (fun n => (iid μ).real (E n)) atTop (𝓝 0) by
    have he (n : ℕ) : ENNReal.ofReal ((iid μ).real (E n)) = iid μ (E n) := ofReal_measureReal
    simpa only [he, ENNReal.ofReal_zero] using ENNReal.tendsto_ofReal this
  refine tendsto_order.mpr ⟨fun b hb => Eventually.of_forall fun _ =>
    hb.trans_le measureReal_nonneg, ?_⟩
  intro η hη
  let C := (shortCost + 2) * 4
  have hC : 0 < C := by unfold C; linarith [shortCost_nonneg]
  let T := max C ((48*1*η+128) * C / η^2)
  have hT : 0 < T := hC.trans_le (le_max_left ..)
  filter_upwards [hml, f.empty_side_cost hμ hp₀ hσ hzero hδ hT] with n hn hc
  have hp := f.label hp₀ n
  have hA := f.Apos hμ hp₀ n
  have hv : costScale μ (f.p n) (hl n) ≤ C * f.A n := by
    have hm := f.mpos n
    refine (short_scale_le hμ hp (add_pos hm hm) (hl n) (by omega)).trans ?_
    rw [show C = (shortCost + 2) * 4 from rfl, mul_assoc]
    exact mul_le_mul_of_nonneg_left (costScale_double hμ hp hm) (by linarith [shortCost_nonneg])
  refine far_event_lt hμ hp (hl n) hσ (x := f.ρ n * l n) (b := δ * f.W n)
    (mul_pos hu hA).le hv hη ?_
  intro j hj
  have h := hc (hl n) hn.1 hn.2 j hj
  unfold T at h
  rw [max_mul_of_nonneg _ _ hA.le, div_mul_eq_mul_div, mul_assoc (48*1*η+128)] at h
  exact h

end FlatSeq
end LPP.Growth
