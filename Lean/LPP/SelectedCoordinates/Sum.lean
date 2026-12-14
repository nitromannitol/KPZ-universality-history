module

public import LPP.SelectedCoordinates.First
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Summing the translation formulas over an oriented interval -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}
variable [Fintype ι] [DecidableEq ι] {F G : (ι → ℝ) → ℝ}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {v C K B : ℝ}
variable {R : Realization μ v} {A S : ℝ}

def correction (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (n : ℕ) (d : ℝ) (r : ι → ℤ) (G : (ι → ℝ) → ℝ) (j l : ℤ) :=
  action μ ν j l (G ∘ Y n d r) - term ν n d r G j l

def drift (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (n : ℕ) (d : ℝ) (r : ι → ℤ) (G : (ι → ℝ) → ℝ) (t l : ℤ) :=
  avg n t (fun j => correction μ ν n d r G j l)

namespace Controls
variable (h : Controls R d A)
include h

omit h [DecidableEq ι] in
theorem sample_int (n : ℕ) (r : ι → ℤ) (hg : Continuous G) (hs : ∀ y, |G y| ≤ S) :
    Integrable (sample n d r G) (R.ν:Measure State) :=
  Integrable.of_bound (measurable_sample n d r hg).aestronglyMeasurable S
    (ae_of_all _ fun σ => by rw [Real.norm_eq_abs]; exact hs _)

omit [DecidableEq ι] in
theorem average_sample (hn : 0 < n) (r : ι → ℤ) (a : ι) (ht : |r a| ≤ (n:ℤ))
    (hg : Continuous G) (hs : ∀ y, |G y| ≤ S) :
    avg n (r a) (fun j => Real.sqrt n *
      (∫ σ, (J j σ - d)*sample n d r G σ ∂(R.ν:Measure State))) =
        (∫ σ, Y n d r (H 0 σ) a * sample n d r G σ ∂(R.ν:Measure State)) := by
  have hi (j : ℤ) (_ : j ∈ stations n) : Integrable (fun σ =>
      ψ (r a) j * (Real.sqrt n * ((J j σ - d) * sample n d r G σ))) (R.ν:Measure State) := by
    simp_rw [sub_mul]
    exact (((h.test_int n r hg hs j).sub
      ((sample_int (R:=R) (d:=d) n r hg hs).const_mul d)).const_mul _).const_mul _
  unfold avg
  simp_rw [← integral_const_mul]
  rw [← integral_finsetSum _ hi,← integral_div]
  refine integral_congr_ae (ae_of_all _ fun σ => ?_)
  dsimp only
  rw [Y_Z,← signed_centered ht,Finset.sum_div,Finset.sum_div,Finset.sum_mul]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [div_mul_eq_mul_div,div_eq_div_iff (by positivity) (by positivity)]
  linear_combination (ψ (r a) j * (J j σ - d) * sample n d r G σ) * Real.sq_sqrt (Nat.cast_nonneg n)

theorem sum_first (hn : 0 < n) (r : ι → ℤ) (a : ι) (ht : |r a| ≤ (n:ℤ))
    (hf : ContDiff ℝ 1 F) (h₀ : ∀ y, |F y| ≤ 1)
    (hg : ∀ b, ContDiff ℝ 1 (testPartial F b)) (hs : ∀ b y, |testPartial F b y| ≤ S)
    (hb : ∀ b c y, |testPartial (testPartial F b) c y| ≤ B) (hB : 0 ≤ B) :
    |(∫ σ, Y n d r (H 0 σ) a * sample n d r F σ ∂(R.ν:Measure State)) -
      ∑ b, (drift μ R.ν n d r (testPartial F b) (r a) (r b) -
        drift μ R.ν n d r (testPartial F b) (r a) 0)| ≤
      8*A^3*(Fintype.card ι:ℝ)^2*B / Real.sqrt n := by
  let X (j : ℤ) := ∫ σ, (J j σ - d) * sample n d r F σ ∂(R.ν:Measure State)
  let L (j : ℤ) (b : ι) := term R.ν n d r (testPartial F b) j (r b) -
    term R.ν n d r (testPartial F b) j 0
  let V (j : ℤ) (b : ι) := correction μ R.ν n d r (testPartial F b) j (r b) -
    correction μ R.ν n d r (testPartial F b) j 0
  have hv (j : ℤ) : ∑ b, V j b = displaced μ R.ν n d r F j - ∑ b, L j b := by
    rw [displaced,← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun b _ => by unfold V correction L gradientRow; ring
  have h₁ := h.pos
  have he (j : ℤ) (_ : j ∈ stations n) :
      |Real.sqrt n * X j - ∑ b, V j b| ≤ 4*A^3*(Fintype.card ι:ℝ)^2*B / Real.sqrt n := by
    have hpos : 0 < Real.sqrt n := by positivity
    have e := h.first n r j hf h₀ hg hs hb hB
    rw [hv,show Real.sqrt n * X j - (displaced μ R.ν n d r F j - ∑ b, L j b) =
      Real.sqrt n * (X j + (∑ b, L j b) / Real.sqrt n -
        displaced μ R.ν n d r F j / Real.sqrt n) from by field_simp; ring,
      abs_mul,abs_of_pos hpos]
    exact (mul_le_mul_of_nonneg_left e hpos.le).trans_eq (by field_simp; ring)
  have hx := avg_bound (t:=r a) (K:=4*A^3*(Fintype.card ι:ℝ)^2*B / Real.sqrt n) (by positivity) hn _ he
  rw [avg_sub,avg_sum n (r a) V,h.average_sample hn r a ht hf.continuous h₀] at hx
  unfold V at hx
  simp_rw [avg_sub] at hx
  exact hx.trans_eq (by ring)

end Controls
end LPP.SelectedCoordinates
