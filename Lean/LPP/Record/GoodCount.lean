module

public import LPP.Record.Entropy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! # Choosing a uniform penalty for exceptional slabs, p. 81 -/

@[expose] public section
noncomputable section
open MeasureTheory
open scoped ENNReal

namespace LPP.Record

/-- A slab that fails the desired condition must pay for either an exceptional
indicator or an atypically large absolute score. The exponential parameter is
fixed before choosing the slab events. -/
theorem entropy_count {C : ℝ} (hC : 0 < C) :
    ∃ b : ℝ, 1 ≤ b ∧ ∀ {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
      [IsProbabilityMeasure P] {q : ℕ} (Z : Fin q → ℤ → Ω → ℝ)
      (k : Ω → Fin (q+1) → ℤ) (G : Fin q → Set Ω) (r : Fin q → Ω → ℝ) (A : ℝ),
      (∀ l i, Measurable (Z l i)) →
      (∀ a : Fin q → ℤ, (∫⁻ ω, ENNReal.ofReal (Real.exp (b * ∑ l, Z l (a l) ω)) ∂P)
        ≤ ENNReal.ofReal ((2:ℝ)^q)) →
      (∀ ω, k ω 0 = 0) → (∀ l, MeasurableSet (G l)) →
      Integrable (fun ω => variation (k ω) + (∑ i, |r i ω|) / A) P →
      (∫ ω, variation (k ω) + (∑ i, |r i ω|) / A ∂P) ≤ C*q →
      (∀ᵐ ω ∂P, ∀ i, b * (1 - (G i).indicator (1 : Ω → ℝ) ω) ≤
        b * Z i (k ω i.castSucc) ω + |r i ω| / A) →
      (q:ℝ)/2 ≤ ∑ i, P.real (G i) := by
  obtain ⟨D,hD,h⟩ := entropy_bound (θ := 1) (M := 2) (u := 1)
    zero_lt_one (by norm_num) zero_lt_one
  let b := 1 + 2*(C+D)
  have hb : 1 ≤ b := le_add_of_nonneg_right (by positivity)
  refine ⟨b,hb,?_⟩
  intro Ω _ P _ q Z k G r A hZ hmgf hk₀ hG hi hl hbad
  obtain ⟨X,_,_,hXi,hXl,hXs⟩ := h P (fun l i ω => b * Z l i ω)
    (fun l i => measurable_const.mul (hZ l i))
    (fun a => by simpa only [one_mul, Finset.mul_sum] using hmgf a)
  let g := fun (i : Fin q) => (G i).indicator (1 : Ω → ℝ)
  have hg (i) : Integrable (g i) P := (integrable_const 1).indicator (hG i)
  have hs := integrable_finsetSum Finset.univ (fun i _ => hg i)
  have hle : ∀ᵐ ω ∂P, b * (q - ∑ i, g i ω) ≤
      (variation (k ω) + (∑ i, |r i ω|) / A) + X ω := by
    filter_upwards [hXs,hbad] with ω hx hm
    have ht := Finset.sum_le_sum (s := Finset.univ) (fun i _ => hm i)
    rw [← Finset.mul_sum,Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,
      Fintype.card_fin,nsmul_eq_mul,mul_one,Finset.sum_add_distrib,← Finset.sum_div] at ht
    have h' := hx (k ω) (hk₀ ω)
    rw [one_mul] at h'
    refine ht.trans ((add_le_add h' le_rfl).trans_eq ?_)
    exact add_right_comm ..
  have hfi : Integrable (fun ω => b * (q - ∑ i, g i ω)) P :=
    ((integrable_const _).sub hs).const_mul b
  have hgi : Integrable (fun ω => (variation (k ω) + (∑ i, |r i ω|) / A) + X ω) P :=
    hi.add hXi
  have he := integral_mono_ae hfi hgi hle
  have hg' (i) : (∫ ω, g i ω ∂P) = P.real (G i) := integral_indicator_one (hG i)
  rw [integral_const_mul,integral_sub (integrable_const _) hs,
    integral_const,probReal_univ,one_smul,integral_finsetSum _ (fun i _ => hg i),
    integral_add hi hXi] at he
  simp_rw [hg'] at he
  apply le_of_mul_le_mul_left _ (zero_lt_one.trans_le hb)
  unfold b at he ⊢
  linarith only [he,hl,hXl,Nat.cast_nonneg (α := ℝ) q]

end LPP.Record
