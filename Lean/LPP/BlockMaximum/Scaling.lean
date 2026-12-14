module

public import LPP.BlockMaximum.Processes
public import LPP.GaussianMax.Proposition
public import LPP.ProfileRate.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Undoing the normalization in the selected coordinates -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal NNReal Classical Topology
namespace LPP.BlockMaximum
open Stationary Profile RecoveryBox GaussianMax

variable {ι β Ω : Type*} [Fintype ι] [Fintype β] [Nonempty ι] [Nonempty β]
    [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {n k : ℕ} {s B A D d : ℝ} {X : ℤ → Ω → ℝ}

open BrownianGrid (Edge)
open SelectedCoordinates (Y coeff)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v E : ℝ}

theorem peak_div (u y : β → ℝ) (hs : 0 < s) :
    peak (fun a => u a / s) (fun a => y a / s) = peak u y / s := by
  unfold peak
  apply le_antisymm
  · refine Finset.sup'_le _ _ fun b hb => ?_
    rw [← add_div]
    exact div_le_div_of_nonneg_right
      (Finset.le_sup' (f:=fun i => y i + u i) hb) hs.le
  rw [div_le_iff₀ hs]
  refine Finset.sup'_le _ _ fun b hb => ?_
  rw [← div_le_iff₀ hs,add_div]
  exact Finset.le_sup' (f:=fun i => y i / s + u i / s) hb

theorem select_div (P : Measure Ω) (X : ℤ → Ω → ℝ) (c : Index n → ℝ)
    (r : β → Index n) (hs : 0 < s) :
    (∫ ω, peak (fun a => c (r a) / s) (fun a => X (r a).val ω / s) ∂P) =
      select P X c r / s := by
  rw [select,← integral_div]
  exact integral_congr_ae (ae_of_all _ fun ω =>
    peak_div (c ∘ r) (fun a => X (r a).val ω) hs)

theorem selected [DecidableEq β] (R : Realization μ v) (hn : 1 ≤ n)
    (hs : 0 < s) (c : Index n → ℝ) (r : β → Index n)
    (h : Estimate (R.ν : Measure State)
      (fun σ => Y n d (fun a => (r a).val) (H 0 σ)) s (fun a => c (r a)/Real.sqrt n)
      (coeff n D (fun a => (r a).val)) E) :
    |select (R.ν : Measure State) (Z d) c r -
      select (normal (Edge n)) (brownian n D) c r| ≤
      Real.sqrt n * ((Fintype.card β:ℝ)*E + 2*Real.log (Fintype.card β)/s) := by
  have hn' : 0 < Real.sqrt n := by positivity
  have hx := maximum_comparison hs _ _
    ((SelectedCoordinates.measurable_Y ..).comp (measurable_H 0))
    (fun a => (integrable_Z R.integrable d (r a).val).div_const (Real.sqrt n)) h
  have hy (x : Edge n → ℝ) := scaled_vector n D r x
  have hz (σ : State) :
      (Y n d (fun a => (r a).val) ∘ H 0) σ = (fun a => Z d (r a).val σ / Real.sqrt n) := rfl
  simp only [hy,hz] at hx
  rw [select_div _ (Z d) _ r hn',select_div _ (brownian n D) _ r hn',← sub_div,
    abs_div,abs_of_nonneg hn'.le] at hx
  rw [mul_comm]
  exact (div_le_iff₀ hn').mp hx

end LPP.BlockMaximum
