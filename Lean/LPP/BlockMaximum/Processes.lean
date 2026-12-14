module

public import LPP.BlockMaximum.Reduction
public import LPP.BrownianGrid.Proposition
public import LPP.SelectedCoordinates.Covariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Block oscillations of both processes in (11.4) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.BlockMaximum
open Stationary RecoveryBox GaussianMax
open Profile hiding W

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {n k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge W)
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v : ℝ}

theorem stationary (r : Realization μ v) :
    Control (r.ν : Measure State) (Z (deriv (Shape.simplex μ) v)) (r.C * 8) := by
  rw [← r.slope_eq]
  refine ⟨mul_nonneg r.constant_pos.le (by norm_num),measurable_Z _,
    integrable_Z r.integrable _,?_⟩
  intro a k
  let S := Finset.Icc (a-k) (a+k)
  have hS (i : ℤ) : i ∈ S ↔ |i-a| ≤ (k:ℤ) := by
    unfold S
    rw [abs_le,Finset.mem_Icc]
    omega
  refine ⟨blockMax (Shape.slope μ r.p) a S ∘ pinned 0,?_,
    eLpNorm_blockMax r.maximal 0 a (fun i => (hS i).mp) (by norm_num)⟩
  intro σ i hi
  have h := le_blockMax (Shape.slope μ r.p) a ((hS i).mpr hi) (pinned 0 σ)
  rw [Z,Z,show pinned 0 σ i - Shape.slope μ r.p * i -
      (pinned 0 σ a - Shape.slope μ r.p * a) = pinned 0 σ i - pinned 0 σ a -
        Shape.slope μ r.p * ((i:ℝ)-a) by ring]
  exact h

def brownian (n : ℕ) (D : ℝ) (i : ℤ) (x : Edge n → ℝ) := Real.sqrt D * W n i x

theorem gaussian :
    ∃ C : ℝ, 0 < C ∧ ∀ n D, Control (normal (Edge n)) (brownian n D) (Real.sqrt D*C) := by
  obtain ⟨C,hC,h⟩ := BrownianGrid.bound
  refine ⟨C,hC,fun n D => ⟨by positivity,
    fun i => (BrownianGrid.measurable_W n i).const_mul _,
    fun i => (BrownianGrid.integrable_W n i).const_mul _,?_⟩⟩
  intro a k
  let U := Directional.maximal (fun i => W n (a+i)) k
  refine ⟨Real.sqrt D • U,?_,?_⟩
  · intro ω i hi
    have hx := Directional.le_maximal (fun j => W n (a+j)) hi ω
    rw [add_sub_cancel,add_zero] at hx
    rw [brownian,brownian,← mul_sub,abs_mul,abs_of_nonneg (Real.sqrt_nonneg _)]
    exact mul_le_mul_of_nonneg_left hx (Real.sqrt_nonneg _)
  rw [eLpNorm_const_smul,Real.eNorm_eq_ofReal_abs,abs_of_nonneg (Real.sqrt_nonneg _),
    mul_assoc,ENNReal.ofReal_mul (Real.sqrt_nonneg _)]
  exact mul_le_mul_right (h n a k) _

omit [Fintype β] [Nonempty β] in
theorem scaled_vector (n : ℕ) (D : ℝ) (r : β → Index n) (x : Edge n → ℝ) :
    vector (SelectedCoordinates.coeff n D (fun a => (r a).val)) x =
      fun a => brownian n D (r a).val x / Real.sqrt n := by
  funext a
  simp only [vector,SelectedCoordinates.coeff,brownian,W,Real.sqrt_div' D (by positivity : 0 ≤ (n:ℝ)),
    Finset.mul_sum,Finset.sum_div]
  exact Finset.sum_congr rfl fun j _ => by ring

end LPP.BlockMaximum
