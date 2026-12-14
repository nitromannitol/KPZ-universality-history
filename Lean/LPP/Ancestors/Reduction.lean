module

public import LPP.Ancestors.Multiplier
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Reduction of the stationary ancestor count to high disjoint paths -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail HighPaths Slab Shape Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B C R : ℝ}

/-- The constants do not depend on the placement of the moving frame, the
specific output sites in the window, or the choice of stationary law. -/
theorem count_reduction (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 1 ≤ R) :
    ∃ M P D d χ : ℝ, 0 < M ∧ 0 < P ∧ 0 < D ∧ 0 < d ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B → ∀ (r : ℤ) (c : ℝ)
      {I : Finset ℤ}, I.Nonempty →
        (∀ i ∈ I, |x (fraction (ρ μ p)) c (width μ p hT) (site i (r+T))| ≤ R) →
        ∀ (k : ℕ) (z : ℝ), 1 ≤ z → ∀ {X : ℝ}, M*z^P ≤ X →
        (ν : Measure State).real {s | k ≤ count I r T s} ≤ D*Real.exp (-d*z^χ) +
          (iid μ).real (Many (Shape.slope μ p) (price μ p) (fraction (ρ μ p)) c
            (width μ p hT) (costScale μ p hT) X r T k) := by
  obtain ⟨θ,K,D,d,χ,hθ,hK,hD,hd,hχ,hw⟩ := stationary_window hμ hp₀ hI hC hα hB
  obtain ⟨F,f,τ,hF,hf,hτ,ht⟩ := track_tail hμ hp₀ hI hC
  obtain ⟨M,P,hM,hP,hp⟩ := path_multiplier hK hR hθ
  let a := min d f
  let b := min χ τ
  have ha : 0 < a := lt_min hd hf
  have hb : 0 < b := lt_min hχ hτ
  refine ⟨M,P,D+(F+F),a,b,hM,hP,by positivity,ha,hb,?_⟩
  intro p hpi ν hν hs hm T hT hrec r c I hi hwin k z hz X hX
  obtain ⟨h₁,h₂⟩ := hp z hz
  let v := fraction (ρ μ p)
  let W : ℝ := width μ p hT
  let A := costScale μ p hT
  let G (i : ℤ) := {s | ¬ Tracks s (site i (r+T)) T v (z*W)}
  let E := {s | ∃ u, inWindow v c W (R+z) r T u ∧
    ∃ t, inWindow v c W (R+z) r T t ∧ K*(R+z)^(2+θ)*z*(delta v c W T u t)^θ <
      |Z μ p A t s - Z μ p A u s|}
  let H := Many (Shape.slope μ p) (price μ p) v c W A X r T k
  have hp' := hp₀.trans_le hpi.1
  have hW : 0 < W := Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  have hA : 0 < A := costScale_pos hμ hp' hT
  have hL : ComparableScales μ p p hT hT 1 := by
    refine ⟨le_rfl,?_,?_,?_,?_⟩
    · exact (div_self (Int.cast_pos.mpr hT : 0 < (T:ℝ)).ne').le
    · exact (div_self hW.ne').le
    · exact (div_self hA.ne').le
    simp
  have hu : 1 ≤ R+z := by linarith only [hR,hz]
  have hG (i : ℤ) : (ν : Measure State).real (G i) ≤ F*Real.exp (-a*z^b) :=
    (ht p hpi hν hs hm hT (site i (r+T)) z hz).trans
      (mul_le_mul_of_nonneg_left
        (exp_power_mono ha.le (min_le_right ..) (min_le_right χ τ) hz) hF.le)
  have hE : (ν : Measure State).real E ≤ D*Real.exp (-a*z^b) := by
    have hh := hw p hpi p hpi hν hs hm hT hT hL hrec c r hu z hz
    simp only [one_pow,mul_one] at hh
    exact hh.trans (mul_le_mul_of_nonneg_left
      (exp_power_mono ha.le (min_le_left ..) (min_le_left χ τ) hz) hD.le)
  let U := E ∪ (G (I.min' hi) ∪ G (I.max' hi))
  have hU : (ν : Measure State).real U ≤ (D+(F+F))*Real.exp (-a*z^b) := by
    rw [add_mul,add_mul]
    exact (measureReal_union_le _ _).trans
      (add_le_add hE ((measureReal_union_le _ _).trans (add_le_add (hG _) (hG _))))
  have hprod : MeasurePreserving (fun s => halfTurn 0 (weights s))
      (ν : Measure State) (iid μ) := (iid_halfTurn μ 0).comp (hν.weights_preserving rfl)
  have hH : MeasurableSet H := measurableSet_many ..
  change _ ≤ _ + (iid μ).real H
  rw [← hprod.measureReal_preimage hH.nullMeasurableSet]
  refine le_trans ?_ ((measureReal_union_le _ _).trans (add_le_add hU le_rfl))
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  refine measure_mono_ae ?_
  filter_upwards [hν.localRule] with s hu'
  intro hk
  by_cases hbad : s ∈ U
  · exact .inl hbad
  obtain ⟨h₃,h₄⟩ := not_or.mp hbad
  obtain ⟨h₅,h₆⟩ := not_or.mp h₄
  exact .inr (many_of_count hu' hT hA (h₁.trans hX)
    (track_extremes hi hW hwin (not_not.mp h₅) (not_not.mp h₆))
    (fun u hu'' t ht' => (increment_bound hT hu hK hz hθ h₃ u hu'' t ht').trans
      (h₂.trans hX)) hk)

end LPP.Ancestors
