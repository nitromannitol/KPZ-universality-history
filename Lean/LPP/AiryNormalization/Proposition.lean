module

public import LPP.AiryNormalization.Scaling

/-! # The Airy sheet input, in the normalization of §1.2 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.AiryNormalization
open Landscape

variable {n : ℕ} {a b : ℝ}

/-- The first n lines are independent standard two-sided Brownian motions. -/
def brownian (n : ℕ) : ProbabilityMeasure (Lines n) :=
  ⟨Measure.pi (fun _ : Fin n => (TwoSided.law : Measure C(ℝ,ℝ))),inferInstance⟩

theorem independent (n : ℕ) :
    iIndepFun (fun i (w : Lines n) => w i) (brownian n : Measure (Lines n)) :=
  iIndepFun_pi (X := fun _ => id) (fun _ => aemeasurable_id)

theorem line_law (i : Fin n) :
    HasLaw (fun w : Lines n => w i) (TwoSided.law : Measure C(ℝ,ℝ))
      (brownian n : Measure (Lines n)) :=
  (measurePreserving_eval (fun _ : Fin n => (TwoSided.law : Measure C(ℝ,ℝ))) i).hasLaw

/-- Reversing the order of the lines in the Brownian LPP convention
does not affect their joint law. -/
theorem reverse_preserving (n : ℕ) :
    MeasurePreserving (fun w : Lines n => fun i : Fin n => w i.rev)
      (brownian n : Measure (Lines n)) (brownian n : Measure (Lines n)) := by
  have he : (fun w : Lines n => fun i : Fin n => w i.rev) =
      ⇑(MeasurableEquiv.piCongrLeft (fun _ : Fin n => C(ℝ,ℝ)) Fin.revPerm) := by
    funext w i
    obtain ⟨j,rfl⟩ := Fin.revPerm.surjective i
    rw [MeasurableEquiv.piCongrLeft_apply_apply]
    exact congrArg w (Fin.rev_rev j)
  rw [he]
  exact measurePreserving_piCongrLeft (fun _ : Fin n => (TwoSided.law : Measure C(ℝ,ℝ))) Fin.revPerm

def law (n : ℕ) : ProbabilityMeasure Sheet := (brownian n).map (scaled n)

/-- DOV22 Theorem 1.3, as a proposition for the reference sheet law.
The topology on `Sheet` is uniform convergence on compact sets. -/
def IsAiry (airy : ProbabilityMeasure Sheet) : Prop :=
  Tendsto law atTop (𝓝 airy)

theorem IsAiry.unique {airy airy' : ProbabilityMeasure Sheet}
    (ha : IsAiry airy) (ha' : IsAiry airy') : airy = airy' :=
  tendsto_nhds_unique ha ha'

end LPP.AiryNormalization
