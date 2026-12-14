module

public import LPP.Ancestors.Reduction
public import LPP.LowerTail.ScalesWidth
public import LPP.Rectangles.Moment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The ancestor count has a stretched-exponential tail, Lemma 7.4(iii) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Ancestors
open Stationary Directional Layer LowerTail HighPaths Slab Shape Contact

private theorem combine_tail {M P D d χ γ C c : ℝ} (hM : 0 < M) (hP : 0 < P)
    (hd : 0 < d) (hχ : 0 < χ) (hγ : 0 < γ) (hC : 0 < C) (hc : 0 < c) :
    ∃ L a b : ℝ, 0 < L ∧ 0 < a ∧ 0 < b ∧ ∀ k : ℝ, 1 ≤ k → ∀ x : ℝ, x ≤ 1 →
    ∀ f : ℝ → ℝ, (∀ u, 0 ≤ f u) → (∀ z : ℝ, 1 ≤ z → x ≤ D*Real.exp (-d*z^χ)+f (M*z^P)) →
      f (k^γ) ≤ C*Real.exp (-c*Real.sqrt k) → x ≤ L*Real.exp (-a*k^b) := by
  let t := P⁻¹*χ
  have ht : 0 < t := by unfold t; positivity
  let a := min (d/M^t) c
  let b := min (γ*t) (1/2)
  have ha : 0 < a := lt_min (by positivity) hc
  have hb : 0 < b := lt_min (by positivity) (by norm_num)
  have hD := (Real.exp_pos d).trans_le (le_max_right D _)
  refine ⟨max D (Real.exp d)+C,a,b,by positivity,ha,hb,?_⟩
  intro k hk x hx f hf hh h₁
  have h₂ (z : ℝ) (hz : 1 ≤ z) :
      x - f (M*z) ≤ D*Real.exp (-d*z^t) := by
    have h := hh (z^(P⁻¹)) (Real.one_le_rpow hz (by positivity))
    rw [Real.rpow_inv_rpow (zero_le_one.trans hz) hP.ne',
      ← Real.rpow_mul (zero_le_one.trans hz)] at h
    exact sub_le_iff_le_add.mpr h
  have hk' := zero_le_one.trans hk
  have h₃ := rescale_stretched_tail hM hd ht (fun z => x-f z)
    (fun z => (sub_le_self _ (hf z)).trans hx) h₂ (k^γ) (Real.rpow_nonneg hk' _)
  rw [← Real.rpow_mul hk'] at h₃
  rw [Real.sqrt_eq_rpow] at h₁
  rw [add_mul]
  exact sub_le_iff_le_add.mp h₃ |>.trans (add_le_add
    (mul_le_mul_of_nonneg_left (exp_power_mono ha.le (min_le_left ..)
      (min_le_left _ (1/2:ℝ)) hk) hD.le)
    (h₁.trans (mul_le_mul_of_nonneg_left (exp_power_mono ha.le (min_le_right ..)
      (min_le_right ..) hk) hC.le)))

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B C R : ℝ}

/-- The independent path estimate needed for (iii). -/
def ManyBound (μ : Measure ℝ) [IsProbabilityMeasure μ] (p₀ p₁ α B : ℝ) : Prop :=
  ∀ L : ℝ, ∃ γ C c : ℝ, 0 < γ ∧ 0 < C ∧ 0 < c ∧
    ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
    ∀ k : ℕ, (k:ℝ) ≤ L*T → ∀ (r : ℤ) (c₀ : ℝ),
    (iid μ).real (Many (Shape.slope μ p) (price μ p) (fraction (ρ μ p)) c₀
      (width μ p hT) (costScale μ p hT) ((k:ℝ)^γ) r T k) ≤ C*Real.exp (-c*Real.sqrt k)

theorem count_tail_of_many (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 1 ≤ R)
    (h : ManyBound μ p₀ p₁ α B) :
    ∃ L a b : ℝ, 0 < L ∧ 0 < a ∧ 0 < b ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B → ∀ (r : ℤ) (c : ℝ)
      {I : Finset ℤ}, (∀ i ∈ I, |x (fraction (ρ μ p)) c (width μ p hT) (site i (r+T))| ≤ R) →
      ∀ k : ℕ, 1 ≤ k →
        (ν : Measure State).real {s | k ≤ count I r T s} ≤ L*Real.exp (-a*(k:ℝ)^b) := by
  obtain ⟨M,P,D,d,χ,hM,hP,_,hd,hχ,hr⟩ := count_reduction hμ hp₀ hI hC hα hB hR
  obtain ⟨F,hF,hs⟩ := scales_linear hμ hp₀
  obtain ⟨γ,G,g,hγ,hG,hg,hm⟩ := h (2*R*F+1)
  obtain ⟨L,a,b,hL,ha,hb,hc⟩ := combine_tail (D := D) hM hP hd hχ hγ hG hg
  refine ⟨L,a,b,hL,ha,hb,?_⟩
  intro p hp ν hν hdir hmax T hT hrec r c I hw k hk
  by_cases hi : k ≤ I.card
  · have h₁ := Finset.card_pos.mp ((show 0 < k from hk).trans_le hi)
    have hW : 0 < (width μ p hT:ℝ) :=
      Nat.cast_pos.mpr (widthAt_pos hμ (hp₀.trans_le hp.1) le_rfl)
    have h₂ : (k:ℝ) ≤ (2*R*F+1)*T := by
      have ht' : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T from hT)
      have hr' := zero_lt_one.trans_le hR
      have h₃ := mul_le_mul_of_nonneg_left (hs p hp.1 hT).2 (show 0 ≤ 2*R by positivity)
      linarith only [((Nat.cast_le.mpr hi).trans (card_le h₁ hW hw)),h₃,ht']
    let f (u : ℝ) := (iid μ).real (Many (Shape.slope μ p) (price μ p)
      (fraction (ρ μ p)) c (width μ p hT) (costScale μ p hT) u r T k)
    exact hc k (by exact_mod_cast hk) _ measureReal_le_one f (fun _ => measureReal_nonneg)
      (fun z hz => hr p hp hν hdir hmax hT hrec r c h₁ hw k z hz le_rfl)
      (hm p hp hT hrec k h₂ r c)
  have he : {s | k ≤ count I r T s} = ∅ :=
    Set.eq_empty_iff_forall_notMem.mpr fun s h' => hi (h'.trans (count_le I r T s))
  rw [he,measureReal_empty]
  positivity

theorem count_mean_of_many (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hR : 1 ≤ R)
    (h : ManyBound μ p₀ p₁ α B) :
    ∃ K : ℝ, 0 < K ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) → Profile.MaxBound μ p ν C →
      ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B → ∀ (r : ℤ) (c : ℝ)
      {I : Finset ℤ}, (∀ i ∈ I, |x (fraction (ρ μ p)) c (width μ p hT) (site i (r+T))| ≤ R) →
      Integrable (fun s => (count I r T s:ℝ)) (ν : Measure State) ∧
        (∫ s, (count I r T s:ℝ) ∂(ν : Measure State)) ≤ K := by
  obtain ⟨L,a,b,hL,ha,hb,ht⟩ := count_tail_of_many hμ hp₀ hI hC hα hB hR h
  obtain ⟨K,hK,hm⟩ := Rectangles.mean_of_stretched hL ha hb
  refine ⟨K,hK,?_⟩
  intro p hp ν hν hdir hmax T hT hrec r c I hw
  exact hm _ (measurable_count ..) (ht p hp hν hdir hmax hT hrec r c hw)

end LPP.Ancestors
