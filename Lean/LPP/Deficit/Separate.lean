module

public import LPP.Deficit.SeparateTube
public import LPP.Deficit.SeparateMargins
import Mathlib.Tactic.Linarith

/-! # Separating a prescribed pair from a spatial translate, Lemma 7.5 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer LocalKernel Shape Directional LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B R : ℝ}

/-- Each pair is centered at its own starting station. Inside two
disjoint tubes the high and low tests are independent. -/
theorem separate (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 2 ≤ R) :
    ∃ (L c : ℝ) (T₀ : ℤ), 1 ≤ L ∧ 0 < c ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ {a b : Site} (h : a ≤ b), layer b - layer a = T →
      |((b.1:ℝ)-a.1)-fraction (ρ μ p)*T| ≤ R * width μ p hT →
      let z := site ⌈L*(width μ p hT:ℝ)⌉ 0
      c ≤ (iid μ).real {ω | 1 < K ω (Shape.slope μ p) (price μ p) h / costScale μ p hT ∧
        K ω (Shape.slope μ p) (price μ p) (add_le_add_left h z) / costScale μ p hT < -1} := by
  obtain ⟨c,u,T₀,hc,hu,hT₀,hm⟩ := pair_margins hμ hp₀ hI hα hB hR
  let ε := min (c/2) (c*u/4)
  obtain ⟨D,hD,hg⟩ := tube_scores hμ hp₀ hI hα hB (show 0 < ε by unfold ε; positivity)
  refine ⟨3*D,c*u/4,T₀,by linarith only [hD],by positivity,hT₀,?_⟩
  intro p hp T hT ht hr a b h he hx z
  have hz : layer (b+z)-layer (a+z) = T := by
    unfold z
    rwa [shift_station,shift_station]
  have hx' : |((b+z).1:ℝ)-(a+z).1-fraction (ρ μ p)*T| ≤ R*width μ p hT := by
    unfold z
    rwa [shift_disp]
  have h' : a+z ≤ b+z := add_le_add_left h z
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hW : 0 < (width μ p hT:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  let v := fraction (ρ μ p)
  let U := tube v (origin v a) (width μ p hT) D
  let V := tube v (origin v (a+z)) (width μ p hT) D
  let A := costScale μ p hT
  let d := Shape.slope μ p
  let q := price μ p
  let E := reaches U a b d q A 2
  let F := (reaches V (a+z) (b+z) d q A (-1))ᶜ
  obtain ⟨G,hG,h₁⟩ := hg p hp hT hr h he
  obtain ⟨H,hH,h₂⟩ := hg p hp hT hr h' hz
  have hE : c/2 ≤ (iid μ).real E := by
    have hsub : {ω | 2 ≤ K ω d q h/A} ⊆ E ∪ G := by
      intro ω hω
      by_cases hg' : ω ∈ G
      · exact Or.inr hg'
      · exact Or.inl (h₁ ω hg' 2 (by norm_num) hω)
    have hh := (hm p hp hT ht hr h he hx).1.trans
      ((measureReal_mono hsub).trans (measureReal_union_le E G))
    linarith only [hh,hG.trans (min_le_left ..)]
  have hF : u ≤ (iid μ).real F := by
    refine (hm p hp hT ht hr h' hz hx').2.trans (measureReal_mono ?_)
    exact fun ω hω hn => (reaches_le h' hA hn).not_gt hω
  have hi : (iid μ).real (E ∩ F) = (iid μ).real E * (iid μ).real F :=
    Growth.iid_inter_disjoint_sites μ (disjoint_tubes v a hW (zero_lt_one.trans_le hD))
      (measurableSet_reaches ..) (measurableSet_reaches ..).compl
      (reaches_congr a b d q A 2)
      (fun ω η hh => not_congr (reaches_congr (a+z) (b+z) d q A (-1) ω η hh))
  let J := {ω | 1 < K ω d q h/A ∧ K ω d q h'/A < -1}
  have hsub : E ∩ F ⊆ J ∪ H := by
    rintro ω ⟨h₃,h₄⟩
    by_cases hh : ω ∈ H
    · exact Or.inr hh
    · exact Or.inl ⟨one_lt_two.trans_le (reaches_le h hA h₃),
        lt_of_not_ge (fun h₅ => h₄ (h₂ ω hh (-1) le_rfl h₅))⟩
  have h₃ := (mul_le_mul hE hF hu.le measureReal_nonneg).trans (hi.ge.trans
    ((measureReal_mono hsub).trans (measureReal_union_le J H)))
  change c*u/4 ≤ (iid μ).real J
  linarith only [h₃,hH.trans (min_le_right ..)]

end LPP.Deficit
