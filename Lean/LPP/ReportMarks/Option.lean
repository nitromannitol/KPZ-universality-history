module

public import LPP.ReportMarks.Realize
public import LPP.SeparationLaw.Displaced
import Mathlib.Tactic.Ring

/-! # Agreement with the stationary displaced experiment -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.ReportMarks
open Profile BlockDensity Layer Stationary
open SeparationLaw (Source point layer_point)

private theorem marked_add (h w : Row) (i : ℤ) (u v c : ℝ) :
    marked (fun j => h j+c) w i 0 u v = fun j => marked h w i 0 u v j+c := by
  funext j
  simp only [marked,base,max_add_add_right]
  split_ifs <;> ring

namespace Represents

variable {t₀ : ℤ} {σ : State} {z : Data} {o : Source}

theorem marks_eq (hz : Represents t₀ σ z) (μ : Measure ℝ) (ho : t₀ < -(o.1:ℤ)) :
    marks μ (point o) z = SeparationLaw.marks μ o σ := by
  have h₁ : z.2 (point o) = W (-(o.1:ℤ)) σ o.2 := hz.array o.2 _ ho
  have h₂ : z.2 (right (point o)) = W (-(o.1:ℤ)) σ (o.2+1) := by
    rw [right,layer_point]
    exact hz.array (o.2+1) _ ho
  rw [marks,h₁,h₂]
  rfl

theorem markedRow_eq (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (μ : Measure ℝ) (ho : t₀ < -(o.1:ℤ)) :
    markedRow μ t₀ (point o) z =
      fun i => modified o.1 o.2 0 (SeparationLaw.marks μ o σ).1
      (SeparationLaw.marks μ o σ).2 σ i + (H (-(o.1:ℤ)-1) σ 0 - H t₀ σ 0) := by
  let t := -(o.1:ℤ)-1
  have hr : row t₀ t z = fun i => pinned t σ i + (H t σ 0 - H t₀ σ 0) := by
    rw [hz.row_eq hs (show t₀ ≤ t by unfold t; omega)]
    funext i
    rw [pinned,pin]
    ring
  have hw : (fun i => z.2 (site i (-(o.1:ℤ)))) = W (-(o.1:ℤ)) σ :=
    funext fun i => hz.array i _ ho
  rw [markedRow,layer_point,hr,hz.marks_eq μ ho,hw,marked_add]
  rfl


theorem rows_later (hz : Represents t₀ σ z) (ho : t₀ < -(o.1:ℤ)) :
    rows (layer (point o)) z = later o.1 σ := by
  rw [layer_point]
  exact funext (hz.rows_eq ho.le)

theorem success_iff (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (μ : Measure ℝ) (k : ℕ) (ho : t₀ < -(o.1:ℤ)) :
    success μ t₀ k (point o) z ↔ SeparationLaw.success μ k o σ := by
  rw [success,markedStation,markedStation,hz.rows_later ho]
  simp only [hz.markedRow_eq hs μ ho,
    ancestor_add_const,layer_point,neg_neg,Int.toNat_natCast]
  rfl

theorem output_eq (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (μ : Measure ℝ) (ho : t₀ < -(o.1:ℤ)) :
    output μ t₀ (point o) z = fun i => SeparationLaw.output μ o σ i +
      (H (-(o.1:ℤ)-1) σ 0 - H t₀ σ 0) := by
  rw [output,hz.rows_later ho,hz.markedRow_eq hs μ ho,Qs_add_const,layer_point,
    neg_neg,Int.toNat_natCast]
  rfl

theorem markedDiff_eq (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (μ : Measure ℝ) (k : ℕ) (ho : t₀ < -(o.1:ℤ)) :
    markedDiff μ t₀ k (point o) z =
      SeparationLaw.output μ o σ 0 - SeparationLaw.output μ o σ k := by
  rw [markedDiff,hz.output_eq hs μ ho,add_sub_add_right_eq_sub]

theorem weight_eq (hz : Represents t₀ σ z) (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (ho : t₀ < -(o.1:ℤ)) :
    weight μ (point o) z = SeparationLaw.weight μ o σ := by
  rw [weight,hz.marks_eq μ ho]
  rfl

theorem sourcePayoff_eq (hz : Represents t₀ σ z) (hs : ∀ x, Update x σ)
    (μ : Measure ℝ) [IsProbabilityMeasure μ] (k : ℕ) (ho : t₀ < -(o.1:ℤ)) (E : Set ℝ) :
    sourcePayoff μ t₀ k (point o) E z =
      {s | SeparationLaw.success μ k o s ∧
        SeparationLaw.output μ o s 0 - SeparationLaw.output μ o s k ∈ E}.indicator
          (SeparationLaw.weight μ o) σ := by
  classical
  simp only [sourcePayoff,indicator_apply,mem_ofPred_eq,hz.success_iff hs μ k ho,
    hz.markedDiff_eq hs μ k ho,hz.weight_eq μ ho]

end Represents
end LPP.ReportMarks

