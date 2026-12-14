module

public import LPP.LowScore.Event
public import LPP.Slab.LowRecord
import Mathlib.Tactic.Linarith

/-! # Horizontal covering and positive association on a stack, p. 92 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LowScore
open Layer Shape LowerTail Directional Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p θ d X c R G a : ℝ}
  {s₀ T s t H u : ℤ} {hT : 0 < T} {N q k : ℕ}

/-- Cover the N+1 columns in each slab by k blocks of width w_H.
Each block costs a factor a. All slabs and the upper test may overlap. -/
theorem harris_stack (hμ : ConditionB μ) (hp : (∫ t,t ∂μ) < p)
    (hH : 0 < H) (ha : 0 < a) (hN : N < k * width μ p hH)
    (hfree : ∀ n : ℕ, (n:ℝ)+1 ≤ 1*width μ p hH →
      a ≤ (iid μ).real {ω | freeStartMax p (price μ p) hH n ω ≤ -1*costScale μ p hH})
    (q : ℕ) (z : ℕ → Site) {E : Set (Site → ℝ)}
    (hm : MeasurableSet E) (hl : IsLowerSet E) (he : 1/2 ≤ (iid μ).real E) :
    1/2 * a^(k*q) ≤ (iid μ).real (E ∩ {ω | ∀ j < q, ω ∈
      lowStarts p (price μ p) hH N (-1*costScale μ p hH) (z j)}) := by
  let D (j : ℕ) := lowStarts p (price μ p) hH N (-1*costScale μ p hH) (z j)
  let F := {ω | ∀ j < q, ω ∈ D j}
  have hw : 0 < width μ p hH := widthAt_pos hμ hp le_rfl
  have hn : ((width μ p hH - 1:ℕ):ℝ) + 1 ≤ 1*width μ p hH := by
    rw [one_mul]
    exact_mod_cast (Nat.sub_add_cancel hw).le
  have hs (j : ℕ) : a^k ≤ (iid μ).real (D j) := by
    unfold D
    rw [lowStarts_law hμ hp]
    exact low_start_blocks hμ hp hH hw ha.le (hfree _ hn) hN
  have hf : MeasurableSet F := by
    have heq : F = ⋂ j : Iio q, D j.val := by ext; simp [F]
    rw [heq]
    exact MeasurableSet.iInter fun _ => measurableSet_lowStarts ..
  have hF : IsLowerSet F := fun _ _ h hω j hj => isLowerSet_lowStarts _ _ _ _ _ _ h (hω j hj)
  have hh : (a^k)^q ≤ (iid μ).real F := harris_lower_all μ D (pow_nonneg ha.le k) q fun j _ =>
    ⟨measurableSet_lowStarts ..,isLowerSet_lowStarts ..,hs j⟩
  rw [pow_mul]
  exact (mul_le_mul he hh (by positivity) measureReal_nonneg).trans (harris_lower μ hm hf hl hF)

/-- Transfer the rectangular array of decreasing tests to the event
on the layer kernel. Boundedness of weights is needed only almost surely. -/
theorem event_probability (hμ : ConditionB μ) (hp : (∫ t,t ∂μ) < p)
    (hθ : 0 < θ) (hd : 0 < d) (hX : 0 < X) (hR : 1 ≤ R) (hH : 0 < H)
    (hG : (1+ρ μ p)*((1+(2*X+1)/d)*R*width μ p hT) ≤ G)
    (hN : 2*G+1 ≤ (N:ℝ)) (hk : N < k * width μ p hH)
    (hstart : ∀ i : Site, layer i = s →
      |x (fraction (ρ μ p)) c (width μ p hT) i| ≤ R → i.2 < u)
    (hend : ∀ b : Site, layer b = t →
      |x (fraction (ρ μ p)) c (width μ p hT) b| ≤ R → u+(q:ℤ)*H ≤ b.2)
    (hcost : (4*X+1)*R*costScale μ p hT + 1 ≤ (q:ℝ)*costScale μ p hH)
    (ha : 0 < a)
    (hfree : ∀ n : ℕ, (n:ℝ)+1 ≤ 1*width μ p hH →
      a ≤ (iid μ).real {ω | freeStartMax p (price μ p) hH n ω ≤ -1*costScale μ p hH})
    (he : 1/2 ≤ (iid μ).real {ω | Upper μ p hT s₀ c θ d X ω}) :
    1/2 * a^(k*q) ≤ (iid μ).real (event μ p hT s₀ c R s t) := by
  refine (harris_stack hμ hp hH ha hk hfree q (left u H (ρ μ p) c G)
    (measurableSet_upper ..) (isLowerSet_upper (costScale_pos hμ hp hT) ..) he).trans ?_
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  apply measure_mono_ae
  filter_upwards [hμ.ae_weights] with ω hω
  exact fun hh => event_of_stack hμ hp hθ hd hX hR hH hN hG hstart hend hcost hω hh.1 hh.2

end LPP.LowScore
