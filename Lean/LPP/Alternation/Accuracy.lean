module

public import LPP.Alternation.Control
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Paying for the two endpoint coordinates, p. 99 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Alternation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity LocalKernel
open scoped Classical


/-- Work with one sufficiently fine grid and then use path monotonicity
for every smaller tolerance. The power of N in the probability bound is 2-θP. -/
theorem choose_accuracy {P : ℕ} {D X θ δ : ℝ} (hD : 0 < D) (hX : 0 < X)
    (hθ : 0 < θ) (hP : 2/θ < P) (K : ℕ) (C : ℝ) (hδ : 0 < δ) :
    ∃ (N : ℕ) (ε : ℝ), 0 < N ∧ ε ∈ Ioc (0:ℝ) 1 ∧
      X*(4*(D/N))^θ ≤ ε ∧ 9*(N:ℝ)^2*K*(C*ε)^P ≤ δ := by
  let E := X*(4*D)^θ
  have hE : 0 < E := by unfold E; positivity
  have hx : 0 < θ*P-2 := by linarith only [(div_lt_iff₀ hθ).mp hP]
  have lim (a : ℝ) (ha : 0 < a) (Q : ℝ) :
      Tendsto (fun n : ℕ => Q*(n:ℝ)^(-a)) atTop (𝓝 0) := by
    simpa only [Function.comp_def,mul_zero] using
      ((tendsto_rpow_neg_atTop ha).comp tendsto_natCast_atTop_atTop).const_mul Q
  obtain ⟨N,hN,h₁,h₂⟩ := ((eventually_gt_atTop (0:ℕ)).and
    (((lim θ hθ E).eventually (Iio_mem_nhds zero_lt_one)).and
      ((lim _ hx (9*K*(C*E)^P)).eventually (Iio_mem_nhds hδ)))).exists
  have hn : 0 < (N:ℝ) := by positivity
  refine ⟨N,E*(N:ℝ)^(-θ),hN,⟨by positivity,h₁.le⟩,?_,?_⟩
  · rw [← mul_div_assoc,Real.div_rpow (by positivity) hn.le,Real.rpow_neg hn.le]
    unfold E
    exact le_of_eq (by ring)
  · refine le_trans (le_of_eq ?_) h₂.le
    rw [← mul_assoc C E,mul_pow (C*E),← Real.rpow_mul_natCast hn.le,
      show -(θ*P-2) = 2+(-θ)*P by ring,Real.rpow_add hn,Real.rpow_two]
    ring

end LPP.Alternation
