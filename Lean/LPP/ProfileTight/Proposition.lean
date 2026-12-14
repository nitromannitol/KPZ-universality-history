module

public import LPP.ProfileTight.Tight
public import LPP.Profile.LawUnique
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Tightness of centered profiles at arbitrary grid scales, p. 150 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ProfileTight

open Landscape Directional

open Profile
open Stationary (State)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p R C : ℝ} {ν : ProbabilityMeasure State}

/-- The same eighth-moment estimate applies at every center of the reversed row. -/
theorem profile_blocks (h : MaxBound μ p ν C) :
    Blocks (ν : Measure State) (Z (Shape.slope μ p)) (C*8) := by
  intro a k
  have hm : Measurable (maximal (fun i => Z (Shape.slope μ p) (a+i)) k) := by
    unfold maximal intervalMax
    exact Measurable.iSup fun _ => by fun_prop
  refine (eLpNorm_mono_real hm.aestronglyMeasurable ?_).trans
    (h (-(site a 0)) (1,-1) (Or.inr (Or.inr rfl)) 8 (by norm_num) k)
  intro s
  rw [Real.norm_eq_abs,maximal,abs_of_nonneg (intervalMax_nonneg ..)]
  refine Real.iSup_le (fun i => ?_) (centeredMax_nonneg ..)
  have hi : |a+i.val - a| ≤ (k : ℤ) := by
    rw [add_sub_cancel_left]
    exact abs_le.mpr i.property
  simp only [add_zero,Z,Shape.slope]
  rw [show ∀ u v d x y : ℝ, u - d*x - (v - d*y) = u - v - d*(x-y) by
    intros; ring]
  exact pinned_sub_le_centeredMax _ _ 0 a hi s

theorem tight_of_maxBound {ν : ℕ → ProbabilityMeasure State} {p L : ℕ → ℝ}
    (hL : ∀ n, 0 < L n) (hC : 0 < C) (hb : ∀ n, MaxBound μ (p n) (ν n) C) :
    IsTightMeasureSet (range fun n =>
      (law (L n) (Shape.slope μ (p n)) (ν n) : Measure C(ℝ,ℝ))) := by
  exact tight (fun n => (ν n : Measure State)) (fun n => Z (Shape.slope μ (p n)))
    hL (fun _ _ => measurable_Z ..) (fun _ _ => Z_zero ..) (show 0 < C*8 by positivity)
    (fun n => profile_blocks (hb n))

theorem profile_tight (hμ : ConditionB μ) (hR : 0 ≤ R) {v : ℕ → ℝ}
    (r : ∀ n, Realization μ (v n)) {L e : ℕ → ℝ} (hL : ∀ n, 0 < L n)
    (he : ∀ n, Shape.slope μ (r n).p = e n) (h : ∀ n, |e n| ≤ R) :
    IsTightMeasureSet (range fun n => (law (L n) (e n) (r n).ν : Measure C(ℝ,ℝ))) := by
  obtain ⟨V,hV,hv⟩ := uniform_realizations hμ hR
  have hm (n : ℕ) : MaxBound μ (r n).p (r n).ν V := by
    obtain ⟨s,hs,hp,hc⟩ := hv (r n) (by rw [he]; exact h n)
    rw [← hs,← hp,← hc]
    exact s.maximal
  rw [← funext he]
  exact tight_of_maxBound hL hV hm

end LPP.ProfileTight
