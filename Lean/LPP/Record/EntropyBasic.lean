module

public import LPP.Tube.JensenSum
public import Mathlib.Probability.Independence.Integration

/-! # Index variation and the fixed-index exponential moment, pp. 80–81 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace LPP.Record

variable {q : ℕ}

/-- Total variation of the slab indices, including the final entrance. -/
def variation (k : Fin (q+1) → ℤ) : ℝ :=
  ∑ i : Fin q, |(k i.succ:ℝ) - k i.castSucc|

theorem variation_nonneg (k : Fin (q+1) → ℤ) : 0 ≤ variation k :=
  Finset.sum_nonneg fun _ _ => abs_nonneg _

theorem measurable_variation (q : ℕ) : Measurable (variation (q := q)) := by
  unfold variation
  fun_prop

/-- All possible deterministic index lists starting at zero. -/
abbrev IndexList (q : ℕ) := {k : Fin (q+1) → ℤ // k 0 = 0}

/-- Differences between successive stations in a deterministic list. -/
def steps (k : IndexList q) (i : Fin q) : ℤ := k.val i.succ - k.val i.castSucc

theorem steps_injective (q : ℕ) : Function.Injective (steps (q := q)) := by
  intro k l he
  apply Subtype.ext
  funext i
  induction i using Fin.induction with
  | zero => exact k.property.trans l.property.symm
  | succ i hi =>
    have h := congrFun he i
    unfold steps at h
    omega

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {Y : Fin q → ℤ → Ω → ℝ} {θ M : ℝ}

/-- Only the deterministic choices of indices require independence. -/
theorem joint_mgf (hM : 0 ≤ M) (hY : ∀ l i, Measurable (Y l i))
    (hind : ∀ a : Fin q → ℤ, iIndepFun (fun l => Y l (a l)) P)
    (hmgf : ∀ l i, (∫⁻ ω, ENNReal.ofReal (Real.exp (θ * Y l i ω)) ∂P) ≤ ENNReal.ofReal M)
    (a : Fin q → ℤ) :
    (∫⁻ ω, ENNReal.ofReal (Real.exp (θ * ∑ l, Y l (a l) ω)) ∂P) ≤ ENNReal.ofReal (M^q) := by
  let g := fun x : ℝ => ENNReal.ofReal (Real.exp (θ*x))
  have hg : Measurable g := by unfold g; fun_prop
  let X (l : Fin q) := g ∘ Y l (a l)
  have hX : iIndepFun X P := (hind a).comp (fun _ => g) (fun _ => hg)
  have hm (l) : Measurable (X l) := hg.comp (hY _ _)
  have he (ω) : ENNReal.ofReal (Real.exp (θ * ∑ l, Y l (a l) ω)) = ∏ l, X l ω := by
    rw [Finset.mul_sum,Real.exp_sum,ENNReal.ofReal_prod_of_nonneg (fun _ _ => (Real.exp_pos _).le)]
    rfl
  simp_rw [he]
  rw [lintegral_prod_eq_prod_lintegral_of_indepFun Finset.univ X hX hm]
  refine (Finset.prod_le_prod (fun i _ => hmgf i (a i))).trans_eq ?_
  rw [Finset.prod_const,Finset.card_univ,Fintype.card_fin,ENNReal.ofReal_pow hM]

end LPP.Record
