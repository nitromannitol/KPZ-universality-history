module

public import LPP.Rectangles.Separation
public import LPP.Rectangles.Count
public import LPP.Layer.UniformCommunication
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A rectangle fails to be additive with probability O(m / W), (7.12) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Rectangles
open Layer Shape LowerTail Directional Contact Slab
open scoped Classical

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B R : ℝ}
    {s T : ℤ} {hT : 0 < T} {c : ℝ}

/-- Count failed translates in expectation by translation invariance. -/
theorem translated_probability {E : Set (Site → ℝ)} (hE : MeasurableSet E)
    {W m : ℕ} (hW : 0 < W) (hm : 0 < m) {X : (Site → ℝ) → ℝ} {C : ℝ}
    (hi : Integrable X (iid μ)) (hx : (∫ ω, X ω ∂iid μ) ≤ C)
    (h : ∀ ω, ∀ S : Finset ℕ, (∀ n ∈ S, n*m ≤ W) →
      (∀ n ∈ S, translate (↑(n*m),-↑(n*m)) ω ∈ E) → (S.card:ℝ) ≤ X ω) :
    (iid μ).real E ≤ C*m/W := by
  let F (n : ℕ) := translate (↑(n*m),-↑(n*m)) ⁻¹' E
  have hf (n : ℕ) : MeasurableSet (F n) := hE.preimage (iid_translate μ _).measurable
  let Y (n : ℕ) := (F n).indicator (fun _ => (1:ℝ))
  have hy (n : ℕ) : Integrable (Y n) (iid μ) := (integrable_const _).indicator (hf n)
  have hy' (n : ℕ) : (∫ ω, Y n ω ∂iid μ) = (iid μ).real E := by
    unfold Y
    rw [integral_indicator_const _ (hf n),smul_eq_mul,mul_one]
    exact (iid_translate μ _).measureReal_preimage hE.nullMeasurableSet
  let N := W/m+1
  have hs (ω : Site → ℝ) : (∑ n ∈ Finset.range N, Y n ω) ≤ X ω := by
    let S := (Finset.range N).filter fun n => ω ∈ F n
    have he : (∑ n ∈ Finset.range N, Y n ω) = (S.card:ℝ) := by
      simp only [Y,Set.indicator,← Finset.sum_filter,S,Finset.sum_const,nsmul_eq_mul,mul_one]
    rw [he]
    refine h ω S ?_ (fun n hn => (Finset.mem_filter.mp hn).2)
    intro n hn
    have hn' : n ≤ W/m := Nat.le_of_lt_succ (Finset.mem_range.mp (Finset.mem_filter.mp hn).1)
    exact (Nat.mul_le_mul_right m hn').trans (Nat.div_mul_le_self ..)

  have hsum : (N:ℝ)*(iid μ).real E ≤ C := by
    have h₁ := (integral_mono
      (integrable_finsetSum (Finset.range N) (fun n _ => hy n)) hi hs).trans hx
    rw [integral_finsetSum _ (fun n _ => hy n)] at h₁
    simpa only [hy',Finset.sum_const,Finset.card_range,nsmul_eq_mul] using h₁
  have hn : (W:ℝ) ≤ (N:ℝ)*m := by
    exact_mod_cast (show W ≤ N*m from (Nat.lt_div_mul_add hm (a:=W)).le.trans_eq
      (by unfold N; ring))
  rw [le_div_iff₀ (Nat.cast_pos.mpr hW)]
  refine (mul_le_mul_of_nonneg_left hn measureReal_nonneg).trans ?_
  rw [← mul_assoc,mul_comm _ (N:ℝ)]
  exact mul_le_mul_of_nonneg_right hsum (Nat.cast_nonneg _)

theorem communicate_stations (hR : 1 ≤ R) (hc : WindowCommunicates μ p hT s c R) :
    ∀ i : stations (fraction (ρ μ p)) c (width μ p hT) R s,
      ∀ j : stations (fraction (ρ μ p)) c (width μ p hT) R (s+T), Communicate s (s+T) i j := by
  intro i j
  refine site_le_site_iff.mp (hc _ _ ⟨?_,?_,i.2⟩ ⟨?_,?_,j.2⟩ ?_)
  · rw [layer_site]
  · rw [layer_site]; omega
  · rw [layer_site]; omega
  · rw [layer_site]
  · rw [layer_site,layer_site,Int.cast_add,add_sub_cancel_left]
    exact div_le_self (by positivity) hR

/-- Equation (7.12), uniformly over the compact interval of labels. -/
theorem additive_probability (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 1 ≤ R) :
    ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧ ∀ p ∈ Icc p₀ p₁,
      ∀ {T : ℤ} (hT : 0 < T), T₀ ≤ T → IsRecord μ p hT α B →
      ∀ (s : ℤ) (c : ℝ) {I J : Finset ℤ}, I.Nonempty → J.Nonempty →
      (I : Set ℤ).OrdConnected → (J : Set ℤ).OrdConnected →
      (I : Set ℤ) ⊆ stations (fraction (ρ μ p)) c (width μ p hT) R s →
      (J : Set ℤ) ⊆ stations (fraction (ρ μ p)) c (width μ p hT) R (s+T) →
      (iid μ).real {ω | ¬ AdditiveOn ω (Shape.slope μ p) (price μ p) s (s+T) I J} ≤
        C*(max I.card J.card : ℕ)/width μ p hT := by
  have hR' : 1 ≤ R+1 := hR.trans (le_add_of_nonneg_right zero_le_one)
  obtain ⟨C,hC,hm⟩ := count_mean hμ hp₀ hI hα hB hR'
  obtain ⟨F,Q,hF,_,hcomm⟩ := window_communicates hμ hp₀ hI
  have hr := zero_lt_one.trans_le hR
  refine ⟨C,⌈F*(R+1)^Q⌉,hC,Int.ceil_pos.mpr (by positivity),?_⟩
  intro p hp T hT ht hrec s c I J hIn hJn hIo hJo hIx hJx
  have hc := hcomm p hp hT _ hR' (Int.ceil_le.mp ht) s c
  have hc' := communicate_stations hR (hc.restrict hr (le_add_of_nonneg_right zero_le_one))
  have hc₀ (i : (I : Set ℤ)) (j : (J : Set ℤ)) : Communicate s (s+T) i j :=
    hc' ⟨i,hIx i.2⟩ ⟨j,hJx j.2⟩
  have he : MeasurableSet {ω | ¬ AdditiveOn ω (Shape.slope μ p) (price μ p) s (s+T) I J} :=
    (measurableSet_additiveOn hIn hJn hc₀ _ _).compl
  have hW : 0 < width μ p hT := widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl
  obtain ⟨hi,hx⟩ := hm p hp hT hrec s c
  refine translated_probability he hW (hIn.card_pos.trans_le (le_max_left ..)) hi hx ?_
  intro ω S hS hf
  exact Nat.cast_le.mpr (separated_failures hIn hJn hIo hJo (Nat.cast_pos.mpr hW)
    hr.le hIx hJx (communicate_stations hR' hc) (le_max_left ..) (le_max_right ..)
    S (fun _ hn => Nat.cast_le.mpr (hS _ hn)) hf)

end LPP.Rectangles
