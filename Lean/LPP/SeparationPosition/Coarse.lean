module

public import LPP.SeparationPosition.CoarsePair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Union over all polynomially many segment positions, pp. 110–111 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter

namespace LPP.SeparationPosition
open Layer Stationary Shape Directional Contact LowerTail SeparationLaw

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C K ω B γ L D : ℝ}

theorem coarse_union (ν : ProbabilityMeasure State) {v γ L y : ℝ} {n H : ℕ}
    (hy : 0 ≤ y)
    (h : ∀ a b : Site, (n:ℤ) ≤ 4*(layer b-layer a) →
      (ν : Measure State).real {s | ¬ CoarsePair v γ L n a b s} ≤ y) :
    (ν : Measure State).real {s | ¬ Coarse v γ L n H s} ≤ (6*H+1:ℝ)^4*y := by
  let S := box H ×ˢ box H
  let E (u : (ℤ × ℤ) × (ℤ × ℤ)) :=
    let a := site u.1.1 u.1.2
    let b := site u.2.1 u.2.2
    {s | (n:ℤ) ≤ 4*(layer b-layer a) ∧ ¬ CoarsePair v γ L n a b s}
  have he : {s | ¬ Coarse v γ L n H s} ⊆ ⋃ u ∈ S, E u := by
    intro s hs
    by_contra hx
    apply hs
    intro a b hseg
    by_contra hn
    apply hx
    refine Set.mem_iUnion₂.mpr ⟨((a.1,layer a),(b.1,layer b)),
      Finset.mem_product.mpr ⟨hseg.start,hseg.last⟩,?_⟩
    simpa only [E,site_layer,mem_ofPred_eq] using And.intro hseg.lo hn
  have hb (u) : (ν : Measure State).real (E u) ≤ y := by
    by_cases ht : (n:ℤ) ≤ 4*(layer (site u.2.1 u.2.2)-layer (site u.1.1 u.1.2))
    · apply le_trans _ (h _ _ ht)
      exact measureReal_mono (fun _ hx => hx.2)
    simpa only [E,ht,false_and,ofPred_false,measureReal_empty] using hy
  refine ((measureReal_mono he (measure_ne_top _ _)).trans
    (measureReal_biUnion_finset_le _ _)).trans ((Finset.sum_le_sum (fun u _ => hb u)).trans_eq ?_)
  simp only [S,Finset.sum_const,nsmul_eq_mul,Finset.card_product,box_card,Nat.cast_mul,
    Nat.cast_pow,Nat.cast_add,Nat.cast_one,Nat.cast_ofNat]
  ring

theorem coarse_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hC : 0 < C) (hK : 0 ≤ K) (hω : 0 < ω) (hB : 0 < B)
    (hw : ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), (width μ p hT:ℝ) ≤ B*(T:ℝ)^(1-ω))
    (hγ : γ < ω) (hL : 0 < L) (_hD : 0 < D) :
    ∀ᶠ n : ℕ in atTop, ∀ p ∈ Icc p₀ p₁, ∀ {ν : ProbabilityMeasure State},
      RecoveringLaw (iidLaw μ) ν → (∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) →
      Profile.MaxBound μ p ν C →
      (ν : Measure State).real {s | ¬ Coarse (fraction (ρ μ p)) γ L n ⌊(n:ℝ)^K⌋₊ s} ≤
        (n:ℝ)^(-D) := by
  filter_upwards [eventually_ge_atTop (2401:ℕ),
    coarse_pair_tail hμ hp₀ hI hC hω hB hw hγ hL (D+K*4+1)] with n hn ht
  intro p hp ν hν hs hm
  have hn' : (2401:ℝ) ≤ n := by exact_mod_cast hn
  have hn₁ : (1:ℝ) ≤ n := by linarith only [hn']
  have hn₀ := zero_lt_one.trans_le hn₁
  have hf := Nat.floor_le (by positivity : 0 ≤ (n:ℝ)^K)
  have h₀ := Real.one_le_rpow hn₁ hK
  refine (coarse_union ν (H := ⌊(n:ℝ)^K⌋₊) (by positivity) (ht p hp hν hs hm)).trans ?_
  calc
    _ ≤ (7*(n:ℝ)^K)^4 * (n:ℝ)^(-(D+K*4+1)) := by
      gcongr
      linarith only [hf,h₀]
    _ = 2401*(n:ℝ)^(K*4) * (n:ℝ)^(-(D+K*4+1)) := by
      rw [mul_pow, show (n:ℝ)^(K*4) = ((n:ℝ)^K)^4 by
        simpa using Real.rpow_mul_natCast hn₀.le K 4]
      norm_num
    _ ≤ (n:ℝ)*(n:ℝ)^(K*4) * (n:ℝ)^(-(D+K*4+1)) := by gcongr
    _ = _ := by
      rw [mul_assoc, ← Real.rpow_add hn₀]
      rw [show K*4 + -(D+K*4+1) = -D-1 by ring, Real.rpow_sub_one hn₀.ne']
      field_simp

end LPP.SeparationPosition
