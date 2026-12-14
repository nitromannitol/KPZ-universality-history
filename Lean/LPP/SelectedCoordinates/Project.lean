module

public import LPP.SelectedCoordinates.Interfaces
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Selected ordinates as a finite translation-invariant cylinder -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}
variable [Fintype ι] [DecidableEq ι] {F G : (ι → ℝ) → ℝ}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C K B : ℝ}

/-- Keep a separate copy of the origin for each selected point, even when
two stations are equal. This allows the translation rule to count each
endpoint derivative separately. -/
def locations (r : ι → ℤ) (b : ι × Bool) : ℤ := if b.2 then r b.1 else 0

def project (n : ℕ) (d : ℝ) (r : ι → ℤ) (x : ι × Bool → ℝ) (b : ι) : ℝ :=
  (x (b,true) - x (b,false) - d * r b) / Real.sqrt n

omit [Fintype ι] [DecidableEq ι] in
theorem project_row (n : ℕ) (d : ℝ) (r : ι → ℤ) (h : Row) :
    project n d r (fun b => h (locations r b)) = Y n d r h := rfl

omit [Fintype ι] [DecidableEq ι] in
theorem project_shift (n : ℕ) (d : ℝ) (r : ι → ℤ) (x : ι × Bool → ℝ) (u : ℝ) :
    project n d r (fun b => x b + u) = project n d r x := by
  funext b
  simp [project]

omit [DecidableEq ι] in
theorem smooth_project (n : ℕ) (d : ℝ) (r : ι → ℤ) : ContDiff ℝ 1 (project n d r) := by
  apply contDiff_pi.mpr
  intro i
  unfold project
  fun_prop

def polarity (t : Bool) : ℝ := if t then 1 else -1

def projection (n : ℕ) : (ι × Bool → ℝ) →L[ℝ] (ι → ℝ) :=
  ContinuousLinearMap.pi fun b => (Real.sqrt n)⁻¹ •
    ((ContinuousLinearMap.proj (b,true) : (ι × Bool → ℝ) →L[ℝ] ℝ) -
      (ContinuousLinearMap.proj (b,false) : (ι × Bool → ℝ) →L[ℝ] ℝ))

omit [DecidableEq ι] in
theorem hasFDerivAt_project (n : ℕ) (d : ℝ) (r : ι → ℤ) (x : ι × Bool → ℝ) :
    HasFDerivAt (project n d r) (projection n) x := by
  unfold project projection
  simp only [div_eq_inv_mul]
  refine (hasFDerivAt_pi (𝕜:=ℝ) (φ:= fun b (z : ι × Bool → ℝ) =>
    (Real.sqrt n)⁻¹ * (z (b,true) - z (b,false) - d * r b))).mpr ?_
  intro b
  exact (((hasFDerivAt_apply (𝕜:=ℝ) (b,true) x).sub
    (hasFDerivAt_apply (𝕜:=ℝ) (b,false) x)).sub_const _).const_smul (Real.sqrt n)⁻¹

omit [Fintype ι] in
theorem projection_single (n : ℕ) (b : ι) (t : Bool) :
    projection n (Pi.single (b,t) 1) = (polarity t / Real.sqrt n) • Pi.single b 1 := by
  funext a
  by_cases he : a = b
  · subst a
    cases t <;> simp [projection,polarity,div_eq_mul_inv]
  simp [projection,he]

theorem partial_project (hg : ContDiff ℝ 1 G) (n : ℕ) (d : ℝ) (r : ι → ℤ)
    (x : ι × Bool → ℝ) (b : ι) (t : Bool) :
    testPartial (G ∘ project n d r) (b,t) x =
      (polarity t / Real.sqrt n) * testPartial G b (project n d r x) := by
  have he := (((hg.differentiable one_ne_zero) (project n d r x)).hasFDerivAt.comp x
    (hasFDerivAt_project n d r x)).fderiv
  rw [testPartial,he,ContinuousLinearMap.comp_apply,projection_single,map_smul,smul_eq_mul]
  rfl

end LPP.SelectedCoordinates
