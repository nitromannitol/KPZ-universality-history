module

public import LPP.GaussianMax.Residual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Averaging the conditional integration by parts error, p. 138 -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.GaussianMax

open SmoothMax (U F π blend)
open Profile (testPartial)

variable {ι κ : Type*} [Fintype ι] [Fintype κ] {s t : ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {Y : Ω → ι → ℝ}

variable [DecidableEq ι] {E : ℝ}

/-- Only the stationary marginal needs an approximate formula. -/
def Estimate (P : Measure Ω) (Y : Ω → ι → ℝ) (s : ℝ) (u : ι → ℝ)
    (L : ι → κ → ℝ) (E : ℝ) : Prop :=
  ∀ (a : ι) (t : ℝ), t ∈ Ioo (0:ℝ) 1 → ∀ z : ι → ℝ,
    |(∫ ω, Y ω a * F s u a t z (Y ω) ∂P) -
      ∑ b, cov L a b * (∫ ω, testPartial (F s u a t z) b (Y ω) ∂P)| ≤ E

theorem joint_term (hs : 0 < s) (u : ι → ℝ) (L : ι → κ → ℝ)
    (hy : Measurable Y) (hi : ∀ a, Integrable (fun ω => Y ω a) P)
    (h : Estimate P Y s u L E) (a : ι) {θ : ℝ} (hθ : θ ∈ Ioo 0 (Real.pi/2)) :
    |∫ w, term s u θ a (Y w.1) (vector L w.2) ∂P.prod (normal κ)| ≤ Real.cos θ * E := by
  have hsin := Real.sin_pos_of_pos_of_lt_pi hθ.1 (show θ < Real.pi by linarith only [hθ.1,hθ.2])
  have hcos : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo
    ⟨by linarith only [hθ.1,hθ.2],hθ.2⟩
  have hh := Real.sin_sq_add_cos_sq θ
  have h₁ : Real.sin θ ^ 2 ∈ Ioo (0:ℝ) 1 :=
    ⟨sq_pos_of_pos hsin,by linarith only [hh,sq_pos_of_pos hcos]⟩
  have h₂ : Real.cos θ ^ 2 ∈ Icc (0:ℝ) 1 :=
    ⟨sq_nonneg _,by linarith only [hh,sq_nonneg (Real.sin θ)]⟩
  let A := fun w : Ω × (κ → ℝ) => residual s u L (Real.sin θ ^ 2) a (Y w.1) (vector L w.2)
  let B := fun w : Ω × (κ → ℝ) => residual s u L (Real.cos θ ^ 2) a (vector L w.2) (Y w.1)
  have hm : Measurable (fun w : Ω × (κ → ℝ) => Y w.1) := hy.comp measurable_fst
  have hn : Measurable (fun w : Ω × (κ → ℝ) => vector L w.2) :=
    (measurable_vector L).comp measurable_snd
  have ha : Integrable A (P.prod (normal κ)) :=
    integrable_residual hs u L a (Ioo_subset_Icc_self h₁) hm hn ((hi a).comp_fst _)
  have hb : Integrable B (P.prod (normal κ)) :=
    integrable_residual hs u L a h₂ hn hm ((integrable_vector L a).comp_snd _)
  have hA : |∫ w, A w ∂P.prod (normal κ)| ≤ E := by
    rw [integral_prod_symm A ha,← Real.norm_eq_abs]
    refine (norm_integral_le_of_norm_le_const (C:=E) (ae_of_all _ fun x => ?_)).trans (by simp)
    rw [Real.norm_eq_abs]
    change |∫ ω, residual s u L (Real.sin θ ^ 2) a (Y ω) (vector L x) ∂P| ≤ E
    rw [residual_mean hs u L a (Ioo_subset_Icc_self h₁) hy (hi a)]
    exact h a _ h₁ (vector L x)
  have hB : (∫ w, B w ∂P.prod (normal κ)) = 0 := by
    rw [integral_prod B hb]
    unfold B
    simp only [residual_normal hs u L a h₂,integral_zero]
  simp_rw [cancellation s u L a hsin.le hcos.le]
  change |∫ w, Real.cos θ * A w - Real.sin θ * B w ∂P.prod (normal κ)| ≤ _
  rw [integral_sub (ha.const_mul _) (hb.const_mul _),integral_const_mul,integral_const_mul,
    hB,mul_zero,sub_zero,abs_mul,abs_of_pos hcos]
  exact mul_le_mul_of_nonneg_left hA hcos.le

theorem joint_sum (hs : 0 < s) (u : ι → ℝ) (L : ι → κ → ℝ)
    (hy : Measurable Y) (hi : ∀ a, Integrable (fun ω => Y ω a) P)
    (h : Estimate P Y s u L E) {θ : ℝ} (hθ : θ ∈ Ioo 0 (Real.pi/2)) :
    |∑ a, ∫ w, term s u θ a (Y w.1) (vector L w.2) ∂P.prod (normal κ)| ≤
      Real.cos θ * ((Fintype.card ι:ℝ)*E) := by
  refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum
    (fun a _ => joint_term hs u L hy hi h a hθ)).trans_eq ?_)
  rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  ring

end LPP.GaussianMax
