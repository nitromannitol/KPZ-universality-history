module

public import LPP.Layer.ChainStep
public import LPP.Layer.ChainSum

/-! # Uniform control from two-point tails on a finite moving window, (7.5) -/

@[expose] public section
noncomputable section
open MeasureTheory Real

namespace LPP.Layer

variable {Ω ι : Type*} [MeasurableSpace Ω] {θ δ c C : ℝ}

/-- Chaining for two bounded coordinates. No conditions on the joint
law, measurability of the field, or distinctness of the points are needed. -/
theorem chain_tail (hθ : 0 < θ) (hδ : 0 < δ) (hc : 0 < c) (hC : 0 < C) :
    ∃ K D d : ℝ, 0 < K ∧ 0 < D ∧ 0 < d ∧
      ∀ (ξ : Measure Ω) [IsProbabilityMeasure ξ] (S : Finset ι)
        (X Y : ι → ℝ) (Z : Ω → ι → ℝ) (A R : ℝ), 0 < A → 1 ≤ R →
      (∀ i ∈ S, |X i| ≤ R) → (∀ i ∈ S, |Y i| ≤ R) →
      (∀ i ∈ S, ∀ j ∈ S, ∀ z : ℝ, 1 ≤ z →
        ξ.real {ω | A*z*(|X i-X j|+|Y i-Y j|)^θ < |Z ω i-Z ω j|} ≤ C*exp (-c*z^δ)) →
      ∀ z : ℝ, 1 ≤ z →
        ξ.real {ω | ∃ i ∈ S, ∃ j ∈ S,
          K*A*R^(θ/2)*z*(|X i-X j|+|Y i-Y j|)^(θ/2) < |Z ω i-Z ω j|} ≤
          D*exp (-d*z^δ) := by
  obtain ⟨b,D,d,hb,hD,hd,hu⟩ := Chain.union (Ω := Ω) (half_pos hθ) hδ hc hC
  obtain ⟨K,hK,hs⟩ := Chain.step (ι := ι) hθ (zero_lt_one.trans_le hb)
  refine ⟨K,D,d,hK,hD,hd,?_⟩
  intro ξ _ S X Y Z A R hA hR hX hY ht z hz
  have hR' := zero_lt_one.trans_le hR
  choose T hsub hcard heq hnet using Chain.net S X Y hR' hX hY
  let level (k : ℕ) := b*z*((2:ℝ)^k)^(θ/2)
  let E (k : ℕ) (i j : ι) :=
    {ω | A*level k*(Chain.dist X Y i j)^θ < |Z ω i-Z ω j|}
  let bad (k : ℕ) := ⋃ i ∈ T k, ⋃ j ∈ T k, E k i j
  have hp (k : ℕ) : ξ.real (bad k) ≤ 81 * 16^k * (C*exp (-c*(level k)^δ)) := by
    refine Chain.pairs ξ (hcard k) (E k) (by positivity) ?_
    intro i hi j hj
    have hlev : 1 ≤ level k :=
      one_le_mul_of_one_le_of_one_le (one_le_mul_of_one_le_of_one_le hb hz)
        (one_le_rpow (one_le_pow₀ (by norm_num)) (half_pos hθ).le)
    exact ht i (hsub k hi) j (hsub k hj) (level k) hlev
  refine le_trans (measureReal_mono ?_ (measure_ne_top ξ (⋃ k, bad k))) (hu ξ z hz bad hp)
  rintro ω ⟨i,hi,j,hj,hij⟩
  by_contra hn
  have hall (k : ℕ) (a : ι) (ha : a ∈ T k) (a' : ι) (ha' : a' ∈ T k) :
      |Z ω a-Z ω a'| ≤ A*level k*(Chain.dist X Y a a')^θ := by
    apply le_of_not_gt
    intro he
    exact hn (Set.mem_iUnion.mpr ⟨k,Set.mem_iUnion₂.mpr
      ⟨a,ha,Set.mem_iUnion₂.mpr ⟨a',ha',he⟩⟩⟩)
  exact hij.not_ge (hs S X Y (Z ω) T A R z hA hR' (zero_lt_one.trans_le hz)
    hX hY hsub heq hnet hall i hi j hj)

end LPP.Layer
