module

public import LPP.Ancestors.Estimate
public import LPP.Ancestors.Changes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Bounds on meeting probabilities for two stationary paths, (7.10) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B C : ℝ}

theorem meeting_late (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ K : ℝ, 0 < K ∧ ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
      Profile.MaxBound μ p ν C → ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ (r i : ℤ) (k : ℕ), (ν : Measure State).real (separated r T i k) ≤
        K*k/(width μ p hT:ℝ) := by
  obtain ⟨K,hK,h⟩ := count_mean hμ hp₀ hI hC hα hB (le_refl 1)
  refine ⟨K,hK,?_⟩
  intro p hp ν hν hd hm T hT hr r i k
  let W := width μ p hT
  let v := fraction (ρ μ p)
  let c := (i:ℝ) - v*(r+T)
  have hw : 0 < (W:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  have hi : ∀ j ∈ Finset.Icc i (i+W), |x v c W (site j (r+T))| ≤ 1 := by
    intro j hj
    obtain ⟨ha,hb⟩ := Finset.mem_Icc.mp hj
    have ha' : (i:ℝ) ≤ j := by exact_mod_cast ha
    have hb' : (j:ℝ) ≤ i+W := by exact_mod_cast hb
    rw [x,layer_site,Int.cast_add,abs_div,abs_of_pos hw,div_le_one hw]
    change |(j:ℝ) - v*(r+T) - ((i:ℝ)-v*(r+T))| ≤ W
    exact abs_le.mpr (by constructor <;> linarith only [ha',hb',hw])
  obtain ⟨h₁,h₂⟩ := h p hp hν hd hm hT hr r c hi
  have h₃ := (expected_changes hν r T i hT W h₁).trans h₂
  refine (separated_le hν r T i k).trans ?_
  rw [le_div_iff₀ hw,mul_comm K]
  rw [mul_assoc,mul_comm _ (W:ℝ)]
  exact mul_le_mul_of_nonneg_left h₃ (Nat.cast_nonneg _)

theorem meeting_early (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) :
    ∃ K c χ : ℝ, 0 < K ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {T : ℤ} (hT : 0 < T), ∀ (r i : ℤ) (k : ℕ),
        (ν : Measure State).real (separated r T i k)ᶜ ≤
          K*Real.exp (-c*((k:ℝ)/width μ p hT)^χ) := by
  obtain ⟨D,c,χ,hD,hc,hχ,ht⟩ := track_tail hμ hp₀ hI hC
  have h₃ : 0 < (3:ℝ) := by norm_num
  refine ⟨max (D+D) (Real.exp c),c/3^χ,χ,by positivity,by positivity,hχ,?_⟩
  intro p hp ν hν hd hm T hT r i k
  let W : ℝ := width μ p hT
  let v := fraction (ρ μ p)
  have hw : 0 < W := Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
  let F (z : ℝ) := if z = (k:ℝ)/W then (ν : Measure State).real (separated r T i k)ᶜ else 0
  have hf (z) : F z ≤ 1 := by
    unfold F
    split
    · exact measureReal_le_one
    exact zero_le_one
  have hx (z : ℝ) (hz : 1 ≤ z) : F (3*z) ≤ (D+D) * Real.exp (-c*z^χ) := by
    unfold F
    split
    · rename_i he
      have he' := (eq_div_iff hw.ne').mp he
      let G (a : ℤ) := {s | ¬ Tracks s (site a (r+T)) T v (z*W)}
      have hsub : (separated r T i k)ᶜ ⊆ G i ∪ G (i+k) := by
        intro s hs
        have heq : back s (site i (r+T)) r = back s (site (i+k) (r+T)) r :=
          not_not.mp hs
        by_contra hn
        obtain ⟨h₁,h₂⟩ := not_or.mp hn
        have h (j : ℤ) (hj : s ∉ G j) :
            |((back s (site j (r+T)) r).1:ℝ)-((j:ℝ)-v*T)| ≤ z*W := by
          have hj' : Tracks s (site j (r+T)) T v (z*W) := not_not.mp hj
          have hh := hj' r (by rw [layer_site]; omega) (by rw [layer_site]; omega)
          rw [layer_site,Int.cast_add,add_sub_cancel_left] at hh
          exact hh
        have ha := (abs_le.mp (h i h₁)).2
        have hb := (abs_le.mp (h _ h₂)).1
        rw [heq] at ha
        rw [Int.cast_add,Int.cast_natCast] at hb
        linarith only [ha,hb,he',mul_pos (zero_lt_one.trans_le hz) hw]
      rw [add_mul]
      exact (measureReal_mono hsub (measure_ne_top _ _)).trans
        ((measureReal_union_le _ _).trans
          (add_le_add (ht p hp hν hd hm hT _ z hz) (ht p hp hν hd hm hT _ z hz)))
    positivity
  simpa only [F,ite_true] using rescale_stretched_tail h₃ hc hχ F hf hx ((k:ℝ)/W) (by positivity)


theorem meeting_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ K c χ : ℝ, 0 < K ∧ 0 < c ∧ 0 < χ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B → ∀ (r i : ℤ) (k : ℕ),
        (ν : Measure State).real {s | back s (site i (r+T)) r ≠ back s (site (i+k) (r+T)) r}
          ≤ K*k/(width μ p hT:ℝ) ∧
        (ν : Measure State).real {s | back s (site i (r+T)) r = back s (site (i+k) (r+T)) r}
          ≤ K*Real.exp (-c*((k:ℝ)/width μ p hT)^χ) := by
  obtain ⟨L,hL,hl⟩ := meeting_late hμ hp₀ hI hC hα hB
  obtain ⟨K,c,χ,hK,hc,hχ,he⟩ := meeting_early hμ hp₀ hI hC
  refine ⟨max L K,c,χ,hL.trans_le (le_max_left ..),hc,hχ,?_⟩
  intro p hp ν hν hd hm T hT hr r i k
  constructor
  · exact (hl p hp hν hd hm hT hr r i k).trans
      (div_le_div_of_nonneg_right
        (mul_le_mul_of_nonneg_right (le_max_left ..) (Nat.cast_nonneg _)) (Nat.cast_nonneg _))
  have h := he p hp hν hd hm hT r i k
  have hh : (separated r T i k)ᶜ =
      {s | back s (site i (r+T)) r = back s (site (i+k) (r+T)) r} := by
    ext s
    simp [separated]
  rw [hh] at h
  exact h.trans (mul_le_mul_of_nonneg_right (le_max_right ..) (Real.exp_pos _).le)

end LPP.Ancestors
