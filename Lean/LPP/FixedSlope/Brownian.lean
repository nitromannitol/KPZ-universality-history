module

public import LPP.BlockMaximum.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Coupling the Brownian maxima at nearby slopes, p. 141 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.FixedSlope
open Stationary Profile RecoveryBox GaussianMax BlockMaximum

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {a k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge)
open Shape (simplex)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v e p r R C n γ K F : ℝ}
    {j T : ℤ}

theorem peak_le (u x y : ι → ℝ) (h : ∀ i, x i - y i ≤ B) :
    peak u x - peak u y ≤ B := by
  rw [sub_le_iff_le_add]
  refine Finset.sup'_le _ _ fun i hi => ?_
  have hh : y i + u i ≤ peak u y := Finset.le_sup' (fun j => y j+u j) hi
  linarith only [h i,hh]

theorem peak_diff (u x y : ι → ℝ) (h : ∀ i, |x i - y i| ≤ B) :
    |peak u x - peak u y| ≤ B :=
  abs_sub_le_iff.mpr ⟨peak_le _ _ _ (fun i => (abs_sub_le_iff.mp (h i)).1),
    peak_le _ _ _ (fun i => (abs_sub_le_iff.mp (h i)).2)⟩

theorem peak_int (u : Index a → ℝ) (D : ℝ) :
    Integrable (fun x => peak u (fun i => brownian a D i.val x)) (normal (Edge a)) := by
  obtain ⟨_,_,h⟩ := gaussian
  exact integrable_peak u (Measurable.of_eval fun i => (h a D).meas i.val)
    (fun i => (h a D).int i.val)

theorem single_path :
    ∃ C : ℝ, 0 < C ∧ ∀ (a : ℕ) (D F : ℝ) (u : Index a → ℝ),
      |expect (normal (Edge a)) (brownian a D) u - expect (normal (Edge a)) (brownian a F) u| ≤
        |Real.sqrt D-Real.sqrt F| * (C*Real.sqrt a) := by
  obtain ⟨C,hC,h⟩ := BrownianGrid.bound
  refine ⟨C,hC,?_⟩
  intro a D F u
  let U := Directional.maximal (fun i => BrownianGrid.W a (0+i)) a
  have hu : eLpNorm U (ENNReal.ofReal 1) (normal (Edge a)) ≤ ENNReal.ofReal (C*Real.sqrt a) :=
    (eLpNorm_le_eLpNorm_of_exponent_le
      (ENNReal.ofReal_le_ofReal (show (1:ℝ) ≤ 8 by norm_num))).trans (h a 0 a)
  have hi := integral_rpow_of_bound (X:=U) le_rfl (by positivity)
    (fun _ => Directional.intervalMax_nonneg ..) hu
  simp only [Real.rpow_one] at hi
  refine (integral_error (peak_int u D) (peak_int u F)
    (hi.1.const_mul |Real.sqrt D-Real.sqrt F|) ?_).trans ?_
  · refine ae_of_all _ fun x => peak_diff _ _ _ fun i => ?_
    rw [brownian,brownian,← sub_mul,abs_mul]
    apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
    have hw := Directional.le_maximal (fun j => BrownianGrid.W a (0+j)) (index_le i) x
    simpa [U] using hw
  rw [integral_const_mul]
  exact mul_le_mul_of_nonneg_left hi.2 (abs_nonneg _)

end LPP.FixedSlope
