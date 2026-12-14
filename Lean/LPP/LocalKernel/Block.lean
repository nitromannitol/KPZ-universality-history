module

public import LPP.LocalKernel.Success
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # One-block estimates for a tube maximum in units of A, pp. 94–95 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity Shape LowerTail Directional Contact Slab
open scoped Classical


variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ c₀ R D δ Q A d q : ℝ}
    {s₀ s t u w h T : ℤ} {hT : 0 < T} {X : Prices} {E : Set ℝ}
    {U V : Set Site} {G H : Set ArrayEnv} {B : ℝ≥0∞} {k : ℕ}

def scaledHit (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {T : ℤ} (hT : 0 < T) (c₀ D δ : ℝ) (s t : ℤ) (X : Prices) (E : Set ℝ) : Set ArrayEnv :=
  let v := fraction (ρ μ p)
  let W := (width μ p hT:ℝ)
  InnerHit X s t (tube v c₀ W D) (tube v c₀ W (D-δ))
    (Shape.slope μ p) (price μ p) ((fun y => y / costScale μ p hT) ⁻¹' E)

theorem successful_block (hW : 0 < (width μ p hT:ℝ))
    (hwin : X.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) R s₀ T s t)
    (hu : s ≤ u) (hh : 0 < h) (hw : u+h ≤ t) (hq : D-δ ≤ Q)
    (hG : Outside (layers u (u+h)) G) (hE : MeasurableSet E)
    (hlaw : ∀ Y : Prices, Y.InWindow (fraction (ρ μ p)) c₀ (width μ p hT) Q s₀ T u (u+h) →
       Y.law μ u (u+h) (Shape.slope μ p) (price μ p) (costScale μ p hT) ≤ B • volume) :
    iid μ (G ∩ (scaledHit μ p hT c₀ D δ s t X E \ Bad μ p hT c₀ D δ u h)) ≤
      B * volume E * iid μ G := by
  let v := fraction (ρ μ p)
  let W := (width μ p hT:ℝ)
  refine successful (I:=band v c₀ W (D-δ) u) (J:=band v c₀ W (D-δ) (u+h))
    hu (by omega) hw (fun _ => (mem_band hW).mpr) (fun _ => (mem_band hW).mpr)
    (scoreEvent_bad ..) (fun _ hh => good_of_not_bad hW hh) hG hE ?_
  intro hi hj ω
  apply hlaw
  obtain ⟨hs,ht⟩ := hwin.ends
  constructor
  · intro i he
    have hi' : i ∈ band v c₀ W (D-δ) u := (Finset.mem_filter.mp he).1
    have hx : |x v c₀ W (site i u)| ≤ D-δ := (mem_band hW).mp hi'
    exact ⟨by rw [layer_site]; omega,by rw [layer_site]; omega,hx.trans hq⟩
  · intro j he
    have hj' : j ∈ band v c₀ W (D-δ) (u+h) := (Finset.mem_filter.mp he).1
    have hx : |x v c₀ W (site j (u+h))| ≤ D-δ := (mem_band hW).mp hj'
    exact ⟨by rw [layer_site]; omega,by rw [layer_site]; omega,hx.trans hq⟩

/-- Smoothing the original restricted maximum on the very first k layers.
This retains any event on the last block if it is disjoint from those layers. -/
theorem coarse_inner (hμ : ConditionB μ) (hk : BlockDensity.Regular μ k) (hk' : s+k ≤ t)
    (hA : 0 < A) (hE : MeasurableSet E) (hG : Outside (block s k) G) :
    iid μ (G ∩ InnerHit X s t U V d q ((fun y => y/A) ⁻¹' E)) ≤
      ENNReal.ofReal (bound μ k * 2^k * X.input.card * A) * volume E * iid μ G := by
  refine path_density hμ hk Subset.rfl X.input d q hA hE hG
    (measurableSet_fixed _ _ _ _ _ _ _ (hE.preimage (measurable_id.div_const A)))
    (fun ω => value X s t U d q ω / A) ?_
  rintro ω ⟨he,i,hi,j,hj,π,hπ,hv⟩
  refine ⟨he,_,_,π,by simp,by simpa using hk',?_,?_,?_⟩
  · have h₁ : station π s = i := station_first π (by simp)
    rwa [h₁]
  · intro l hl hu
    simp only [block,mem_ofPred_eq,layer_site]
    exact ⟨hl,hu⟩
  · intro η _ _
    rw [mul_div_cancel₀ _ hA.ne',mul_div_cancel₀ _ hA.ne',hv]
    linarith only [le_value d q η hi hj (hπ.mono inter_subset_left)]

end LPP.LocalKernel
