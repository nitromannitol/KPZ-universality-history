module

public import LPP.SeparationLaw.Dij
public import LPP.Profile.AncestorMeasure
public import LPP.Profile.Stationary

/-! # Moving the displaced and ordinary integrals to arbitrary terminals, p. 134 -/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.RecoveryShift
open Profile SeparationLaw
open Stationary (State)

def shift (j : ℤ) (x : Row) : Row := fun i => x (i-j)

def invariant (φ : Row → ℝ) : Prop :=
  ∀ (x : Row) (a : ℝ), φ (fun i => x i + a) = φ x

@[fun_prop] theorem measurable_shift (j : ℤ) : Measurable (shift j) :=
  Measurable.of_eval fun i => measurable_pi_apply (i-j)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}

theorem ordinary_shift (r : Realization μ v) (j : ℤ) {φ : Row → ℝ}
    (hm : Measurable φ) (h : invariant φ) :
    (∫ σ, φ (H 0 σ) ∂(r.ν : Measure State)) =
      ∫ σ, φ (shift j (H 0 σ)) ∂(r.ν : Measure State) := by
  refine ((identDistrib_row r.law (-j) 0).comp hm).integral_eq.symm.trans ?_
  exact integral_congr_ae (ae_of_all _ fun σ => h (shift j (H 0 σ)) (-H 0 σ (-j)))

theorem twoSite_shift (r : Realization μ v) (j l : ℤ) {φ : Row → ℝ}
    (hm : Measurable φ) (h : invariant φ) :
    (∫ t, φ (result t) ∂twoSiteLaw μ r.ν j l) =
      ∫ t, φ (shift j (result t)) ∂twoSiteLaw μ r.ν 0 (l-j) := by
  have hp := twoSiteLaw_shift r.law μ j l (-j)
  rw [add_neg_cancel,← sub_eq_add_neg] at hp
  have hm' : Measurable (fun t => φ (result t)) := hm.comp measurable_result
  rw [← hp.map_eq,integral_map hp.measurable.aemeasurable hm'.aestronglyMeasurable]
  apply integral_congr_ae
  refine ae_of_all _ fun t => ?_
  change φ (result (recordShift (-j) t)) = φ (shift j (result t))
  rw [show result (recordShift (-j) t) = (fun i =>
      shift j (result t) i + -pinned (-(t.1:ℤ)-1) t.2.2.2 (-j)) from
    funext (result_shift (-j) t)]
  exact h _ _

theorem displaced_integral (hμ : ConditionB μ) (r : Realization μ v) (k : ℕ)
    {φ : Row → ℝ} (hm : Measurable φ) :
    (∫ t, φ (result t) ∂twoSiteLaw μ r.ν 0 k) =
      ∫ s, φ (observed μ s) ∂displaced μ r.ν k := by
  have he := congrArg (fun M : Measure (Source × Row) => ∫ y, φ y.2 ∂M)
    (displaced_map hμ r.law r.interior r.limit k).symm
  have hm' : Measurable (fun y : Source × Row => φ y.2) := hm.comp measurable_snd
  rwa [integral_map (measurable_recorded.prodMk measurable_result).aemeasurable
      hm'.aestronglyMeasurable,
    integral_map (measurable_fst.prodMk (measurable_observed μ)).aemeasurable
      hm'.aestronglyMeasurable] at he

theorem displaced_shift (hμ : ConditionB μ) (r : Realization μ v) (j : ℤ) (k : ℕ)
    {φ : Row → ℝ} (hm : Measurable φ) (h : invariant φ) :
    (∫ t, φ (result t) ∂twoSiteLaw μ r.ν j (j+(k:ℤ))) =
      ∫ s, φ (shift j (observed μ s)) ∂displaced μ r.ν k := by
  rw [twoSite_shift r _ _ hm h,add_sub_cancel_left]
  exact displaced_integral hμ r k (hm.comp (measurable_shift j))

theorem displaced_shift_of_le (hμ : ConditionB μ) (r : Realization μ v)
    {j l : ℤ} (hjl : j ≤ l) {φ : Row → ℝ} (hm : Measurable φ) (h : invariant φ) :
    (∫ t, φ (result t) ∂twoSiteLaw μ r.ν j l) =
      ∫ s, φ (shift j (observed μ s)) ∂displaced μ r.ν (l-j).toNat := by
  have he := displaced_shift hμ r j (l-j).toNat hm h
  rwa [Int.toNat_of_nonneg (sub_nonneg.mpr hjl),show j+(l-j) = l by omega] at he

end LPP.RecoveryShift
