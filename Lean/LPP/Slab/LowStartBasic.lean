module

public import LPP.Growth.Connect
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A low score at one height and a short connection, Lemma 6.4 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {l u h : ℤ} {N : ℕ} {p c A γ τ : ℝ}

/-- The quantitative one-point lower bound from (3.5), with γ = c/8
and τ = 1/68. The reference scale need not be the scale of height l. -/
theorem low_origin (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (hl : 0 < l)
    (hd : c*A ≤ freeAbsMean μ p hl) :
    2 * (1/68) ≤ (iid μ).real {ω | freeScore p (price μ p) hl ω ≤ -2*(c/8)*A} := by
  refine (show (2:ℝ)*(1/68) = 1/34 by norm_num).trans_le
    ((free_estimates hμ hp hl).2.2.2.trans (measureReal_mono ?_))
  intro ω hω
  simp only [mem_ofPred_eq] at hω ⊢
  linarith only [hd,hω]

/-- A selected start is connected at cost at most γA outside an event of
probability at most τ. The choice only sees rows at nonnegative heights. -/
theorem connection_failure (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hu : 0 < u) (hA : 0 < A) (hγ : 0 < γ)
    (hsmall : 3 * costScale μ p hu ≤ γ * τ * A)
    {J : (Site → ℝ) → ℤ} (hJ : Measurable J) (hf : FutureChoice J)
    (hm : ∀ ω, J ω ∈ Ico 0 (0 + width μ p hu : ℤ)) :
    let a := connectionOrigin μ p hu (costScale μ p hu) 0
    (iid μ).real {ω | connection p (price μ p) hu a (J ω) ω < -(γ*A)} ≤ τ := by
  intro a
  let Y := fun ω => connection p (price μ p) hu a (J ω) ω
  have hi : Integrable Y (iid μ) := integrable_connection_choice hμ p _ hu a hJ hm
  have h := mul_meas_ge_le_integral_of_nonneg
    (ae_of_all _ fun _ => abs_nonneg _) hi.abs (γ*A)
  have he := (connection_choice_bounds hμ hp le_rfl hJ hf hm MeasurableSet.univ
    (fun _ _ _ => Iff.rfl)).2
  rw [setIntegral_univ,probReal_univ,one_mul] at he
  refine le_trans (measureReal_mono ?_)
    (show (iid μ).real {ω | γ*A ≤ |Y ω|} ≤ τ from ?_)
  · intro ω hω
    exact le_trans (lt_neg.mp hω).le (neg_le_abs _)
  apply le_of_mul_le_mul_left _ (mul_pos hγ hA)
  exact h.trans (he.trans (hsmall.trans_eq (by ring)))

/-- Transfer a one-point lower tail to a block of starts. The last
index N is inclusive, so the block has N+1 points. -/
theorem low_start_connection (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hu : 0 < u) (hh : 0 < h) (hA : 0 < A) (hγ : 0 < γ)
    (hsmall : 3 * costScale μ p hu ≤ γ * τ * A)
    (hlo : 2 * τ ≤ (iid μ).real {ω | freeScore p (price μ p) (add_pos hu hh) ω ≤ -2*γ*A})
    (hN : N < width μ p hu) :
    τ ≤ (iid μ).real {ω | freeStartMax p (price μ p) hh N ω ≤ -γ*A} := by
  let q := price μ p
  let J := fun ω => (bestStart p q hh N ω : ℤ)
  let a := connectionOrigin μ p hu (costScale μ p hu) 0
  let E := {ω | freeScore p q (add_pos hu hh) ω ≤ -2*γ*A}
  let F := {ω | connection p q hu a (J ω) ω < -(γ*A)}
  let G := {ω | freeStartMax p q hh N ω ≤ -γ*A}
  have hJ : ∀ ω, J ω ∈ Ico 0 (0 + width μ p hu : ℤ) := by
    intro ω
    simp only [J,mem_Ico,zero_add]
    exact ⟨Int.natCast_nonneg _,Int.ofNat_lt.mpr ((bestStart_spec p q hh N ω).1.trans_lt hN)⟩
  have he : MeasurableSet E := measurableSet_le (measurable_freeScore ..) measurable_const
  have hf : (iid μ).real F ≤ τ := connection_failure hμ hp hu hA hγ hsmall
    (measurable_bestStart ..) (bestStart_future ..).1 hJ
  have hb : (iid μ).real E ≤ (iid μ).real F + (iid μ).real G := by
    rw [← (iid_translate μ (a,-u)).measureReal_preimage he.nullMeasurableSet]
    refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans
      (measureReal_union_le _ _)
    filter_upwards [freeScore_connection_le hμ hp hu hh a] with ω hc
    intro hω
    by_cases h : ω ∈ F
    · exact Or.inl h
    right
    have hj : a ≤ J ω := (connection_displacement hμ hp le_rfl (hJ ω)).1
    have hcon := hc _ hj
    change freeScore p q (add_pos hu hh) (translate (a,-u) ω) ≤ -2*γ*A at hω
    change ¬ connection p q hu a (J ω) ω < -(γ*A) at h
    change freeStartMax p q hh N ω ≤ -γ*A
    rw [(bestStart_spec p q hh N ω).2]
    change connection p q hu a (J ω) ω + freeScore p q hh (translate (J ω,0) ω) ≤
      freeScore p q (add_pos hu hh) (translate (a,-u) ω) at hcon
    change freeScore p q hh (translate (J ω,0) ω) ≤ -γ*A
    linarith only [hω,h,hcon]
  change 2 * τ ≤ (iid μ).real E at hlo
  change τ ≤ (iid μ).real G
  linarith only [hlo,hb,hf]

end LPP.Slab
