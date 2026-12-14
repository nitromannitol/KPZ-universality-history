module

public import LPP.Annulus.Mesh
public import LPP.Nearby.Lemma
public import LPP.SeparationPosition.Tests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Slope intervals and width bounds for every comparison record, p. 111 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Frequency Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ a b α c C ε M R σ : ℝ}

/-- Keep the tilted label at each lag, so that the width estimate and
the tests are for exactly the same sequence of lines. -/
def Calibrated (μ : Measure ℝ) [IsProbabilityMeasure μ] (p a b σ ε M : ℝ)
    (j : ℕ) {c C : ℝ} (g : Tilt c C (rate (W μ p) j)) : Prop :=
  ∀ l : ℕ, g.d l = (c/2)*(2:ℝ)^(-ε*l)*rate (W μ p) j ∧
    ∃ x ∈ Icc a b, fraction (ρ μ p)+σ*g.q l = fraction (ρ μ x) ∧
      W μ x (j+l) ≤ M*(2:ℝ)^(-4*ε*l)*rate (W μ p) j*2^(j+l)

theorem tilt_exists {q : ℕ → ℝ} (hr : 0 < R) (hc : 0 < c) (he : 0 < ε)
    (hq : ∀ l : ℕ, c*R ≤ q l ∧ q l ≤ C*R ∧ c*(2:ℝ)^(-ε*l)*R ≤ q l-q (l+1)) :
    ∃ g : Tilt (c/2) (C+c) R, (∀ l, g.q l = q l) ∧
      ∀ l, g.d l = (c/2/2)*(2:ℝ)^(-ε*l)*R := by
  let d (l : ℕ) := (c/2/2)*(2:ℝ)^(-ε*l)*R
  have hpos (l) : 0 < d l := by unfold d; positivity
  have hm : Antitone d := by
    intro l k hl
    refine mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le (by norm_num) ?_) (by positivity)) hr.le
    exact mul_le_mul_of_nonpos_left (Nat.cast_le.mpr hl) (by linarith)
  have hu (l) : d l ≤ c*R/4 := (hm (Nat.zero_le l)).trans_eq (by simp [d]; ring)
  refine ⟨⟨q,d,fun l _ => hpos l,?_,?_,?_⟩,fun _ => rfl,fun _ => rfl⟩
  · intro l _
    linarith only [(hq l).1,hu l,mul_pos hc hr]
  · intro l _
    linarith only [(hq l).2.1,hu l,mul_pos hc hr]
  intro l _
  have hl : 4*d l ≤ q l-q (l+1) := by unfold d; linarith only [(hq l).2.2]
  linarith only [hl,hm (Nat.le_succ l),hpos l]

theorem calibrate (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) :
    ∃ a b ε M c C : ℝ, (∫ x,x ∂μ) < a ∧ a ≤ b ∧ ε ∈ Ioo (0:ℝ) (1/10) ∧
      0 < M ∧ 0 < c ∧ 0 < C ∧
      ∀ p ∈ Icc p₀ p₁, ∀ j ∈ records μ p α, ∀ σ : ℝ, |σ| = 1 →
        ∃ g : Tilt c C (rate (W μ p) j), Calibrated μ p a b σ ε M j g := by
  obtain ⟨B,hB,hrec⟩ := record_of_mem hμ hp₀ hI
  obtain ⟨a,b,ε,_,_,_,c,C,M,ha,hab,he,_,_,_,hc,hC,hM,ht⟩ :=
    Nearby.lemma_6_12 hμ hp₀ hI hα hB
  refine ⟨a,b,ε,M,c/2,C+c,ha,hab,he,hM,by positivity,by positivity,?_⟩
  intro p hp j hj σ hσ
  obtain ⟨x,hx⟩ := ht p hp (dyadic_pos j) (hrec p hp ⟨hα.1.le,hα.2.le⟩ hj) σ hσ
  let q (l : ℕ) := σ*(fraction (ρ μ (x l))-fraction (ρ μ p))
  have hr : 0 < rate (W μ p) j :=
    div_pos (W_pos hμ (hp₀.trans_le hp.1) _) (by positivity)
  have ht' (l : ℕ) : c*rate (W μ p) j ≤ q l ∧ q l ≤ C*rate (W μ p) j ∧
      c*(2:ℝ)^(-ε*l)*rate (W μ p) j ≤ q l-q (l+1) := by
    obtain ⟨_,_,_,_,_,_,_,hl,hu,hs,_⟩ := hx l
    simpa only [q,rate,W,Int.cast_pow,Int.cast_ofNat] using And.intro hl (And.intro hu hs)
  obtain ⟨g,hq,hd⟩ := tilt_exists hr hc he.1 ht'
  refine ⟨g,?_⟩
  intro l
  obtain ⟨hl,_,_,_,_,_,_,_,_,_,hw⟩ := hx l
  refine ⟨hd l,x l,hl,?_,?_⟩
  · rw [hq]
    unfold q
    rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hσ with rfl | rfl <;> ring
  have heq : (2:ℤ)^(j+l) = 2^l*2^j := by rw [pow_add,mul_comm]
  have ht'' : W μ (x l) (j+l) =
      (width μ (x l) (mul_pos (dyadic_pos l) (dyadic_pos j)):ℝ) := by
    unfold W
    congr 2
  rw [ht'',pow_add,mul_comm ((2:ℝ)^j)]
  simpa only [rate,W,Int.cast_pow,Int.cast_ofNat,mul_assoc] using hw

end LPP.Annulus
