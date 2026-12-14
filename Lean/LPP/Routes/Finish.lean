module

public import LPP.Routes.Step
import Mathlib.Tactic.Linarith

/-! # The last connection and its conditional prices, pp. 108–109 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.Routes.Plan
open LocalKernel Layer Priced BlockDensity

variable {p : Plan} {σ d q zmin L y e : ℝ} {P Q : ℤ → ℝ} {j : ℕ} {ω η : ArrayEnv}

theorem measurable_offer (p : Plan) (σ : ℝ) (P Q : ℤ → ℝ) (d q : ℝ) :
    Measurable (p.offer σ P Q d q) := by
  by_cases h : p.Ready σ P Q (p.N-1)
  · unfold offer
    simp only [offerAt,dite_eq_left h]
    exact Prices.measurable_iff.mpr ⟨measurable_const,measurable_const,
      Measurable.of_eval fun _ => Comparison.measurable_value ..,
      Measurable.of_eval fun _ => Comparison.measurable_value ..⟩
  unfold offer
  simp only [offerAt,dite_eq_right h]
  exact measurable_const

theorem offer_close (ht : p.Timed) (hs : p.Spatial zmin L) (hσ : |σ| = 1)
    (ho : ∀ j ≤ p.N, p.Open σ j) (P Q : ℤ → ℝ) (h : p.Targets σ d q y e ω (p.N-1)) :
    let j := p.N-1
    let X := p.offer σ P Q d q ω
    (p.side σ j).Lists X ∧ |X.m - (p.V0 σ P Q d q ω + (j:ℝ)*y)| ≤ (j:ℝ)*e ∧
    (∀ η : ArrayEnv, (∀ z : Site, layer z ∉ Ioc (p.stop j) (p.start (j+1)) → η z = ω z) →
      (p.side σ j).Agree (p.stop j) (p.start (j+1)) d q η →
      p.Whole σ ∧ p.V σ P Q d q η = value X (p.stop j) (p.start (j+1)) (p.link σ j) d q η) := by
  intro j X
  have hn : j+1 = p.N := Nat.sub_add_cancel ht.count
  have hj : j < p.N := hn.le
  obtain ⟨hl,hb⟩ := prefix_close ht hs hσ ho P Q hj.le h
  have hd := ready ht hs hσ hj hl (ho _ hj)
  have hs' : (p.side σ j).Lists X := hd.lists d q ω
  refine ⟨hs',?_,?_⟩
  · have hm : X.m = p.part σ P Q d q ω 0 j + p.part σ P Q d q ω (j+1) (j+1) :=
      hd.m_eq ht hs hj d q ω hl (reach_reward ht hs hσ P Q hj (ho _ hj))
    have hsum : p.V0 σ P Q d q ω =
        (∑ i ∈ Finset.range (j+1), p.part σ P Q d q ω i i) +
          p.part σ P Q d q ω (j+1) (j+1) := by
      rw [V0,Finset.sum_range_succ,hn]
    rw [hm,hsum,add_right_comm _ (p.part σ P Q d q ω (j+1) (j+1)),add_sub_add_right_eq_sub]
    exact hb
  intro η he ha
  obtain ⟨l,hl⟩ := X.input_ne
  obtain ⟨r,hr⟩ := X.output_ne
  obtain ⟨π,hπ,_⟩ := ha l (hs'.1 hl) r (hs'.2 hr)
  have hreach : Reach X (p.stop j) (p.start (j+1)) (p.link σ j) := ⟨l,hl,r,hr,π,hπ⟩
  obtain ⟨⟨_,_,_,_,τ,hτ⟩,hv⟩ := hd.value_eq ht hs hσ hj d q ω η he hreach
  refine ⟨⟨_,_,τ,layer_site ..,(layer_site ..).trans (congrArg p.stop hn),hτ⟩,?_⟩
  exact (congrArg (p.part σ P Q d q η 0) hn).symm.trans hv

end LPP.Routes.Plan
