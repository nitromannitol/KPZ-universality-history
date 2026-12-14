module

public import LPP.Priced.Law
import Mathlib.Tactic.Linarith

/-! # Deterministic comparisons for Y inside a moving window -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced.Prices
open Shape Layer Contact Directional LowerTail

/-- Only the listed stations have to belong to the two windows. -/
def InWindow (D : Prices) (v c W R : ℝ) (s₀ T s t : ℤ) : Prop :=
  (∀ i ∈ D.input, inWindow v c W R s₀ T (site i s)) ∧
  (∀ j ∈ D.output, inWindow v c W R s₀ T (site j t))

variable {D : Prices} {s t s₀ T : ℤ} {d q A v c W R p θ X : ℝ}
    {μ : Measure ℝ} [IsProbabilityMeasure μ] {hT : 0 < T} {ω : Site → ℝ}

/-- A prescribed pair attaining m bounds Y from below, and a pair
attaining V bounds it from above. -/
theorem All.sandwich (h : D.All s t) (hA : 0 < A) (d q : ℝ) (ω : Site → ℝ) :
    (∃ i ∈ D.input, ∃ j ∈ D.output, ∃ hij : site i s ≤ site j t,
      K ω d q hij / A ≤ D.Yreal s t d q A ω) ∧
    (∃ i ∈ D.input, ∃ j ∈ D.output, ∃ hij : site i s ≤ site j t,
      D.Yreal s t d q A ω ≤ K ω d q hij / A) := by
  obtain ⟨i,hi,j,hj,hij,hl⟩ := h.exists_lower d q A hA
  obtain ⟨i',hi',j',hj',hij',he⟩ := Vreal_attained d q ω h.feasible
  refine ⟨⟨i,hi,j,hj,hij,hl ω⟩,⟨i',hi',j',hj',hij',?_⟩⟩
  rw [Yreal,he]
  exact div_le_div_of_nonneg_right (by linarith only [price_le_m hi' hj']) hA.le

theorem All.close (h : D.All s t) (hA : 0 < A) {y r : ℝ}
    (hk : ∀ i ∈ D.input, ∀ j ∈ D.output, ∀ hij : site i s ≤ site j t,
      |y - K ω d q hij / A| ≤ r) : |y - D.Yreal s t d q A ω| ≤ r := by
  obtain ⟨⟨i,hi,j,hj,hij,hl⟩,⟨i',hi',j',hj',hij',hu⟩⟩ := h.sandwich hA d q ω
  exact abs_le.mpr ⟨(abs_le.mp (hk i' hi' j' hj' hij')).1.trans (sub_le_sub_left hu _),
    (sub_le_sub_left hl _).trans (abs_le.mp (hk i hi j hj hij)).2⟩

theorem InWindow.all (h : D.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t)
    (hc : WindowCommunicates μ p hT s₀ c R) (hg : (T:ℝ)/R ≤ (t:ℝ)-s) :
    D.All s t := by
  intro i hi j hj
  exact hc _ _ (h.1 i hi) (h.2 j hj) (by simpa only [layer_site] using hg)

theorem InWindow.abs_Yreal
    (h : D.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t)
    (hc : WindowCommunicates μ p hT s₀ c R)
    (hu : UniformPairs μ p hT s₀ c R θ X ω)
    (hg : (T:ℝ)/R ≤ (t:ℝ)-s) (hA : 0 < costScale μ p hT) :
    |D.Yreal s t (Shape.slope μ p) (price μ p) (costScale μ p hT) ω| ≤ X := by
  rw [← abs_neg,← zero_sub]
  refine (h.all hc hg).close hA ?_
  intro i hi j hj hij
  rw [zero_sub,abs_neg,abs_div,abs_of_pos hA,div_le_iff₀ hA]
  exact hu.score _ _ (h.1 i hi) (h.2 j hj) (by simpa only [layer_site] using hg) hij

/-- Also compare with any pair in the windows that was omitted from
the price lists. This is the deterministic step in (7.7). -/
theorem InWindow.close_Yreal
    (h : D.InWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T s t)
    (hc : WindowCommunicates μ p hT s₀ c R)
    (hu : UniformPairs μ p hT s₀ c R θ X ω)
    (hg : (T:ℝ)/R ≤ (t:ℝ)-s) (hA : 0 < costScale μ p hT)
    (hX : 0 ≤ X) (hθ : 0 ≤ θ)
    {a b : Site} (ha : inWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T a)
    (hb : inWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T b)
    (hs : layer a = s) (ht : layer b = t) (hab : a ≤ b)
    {r : ℝ} (hr : ∀ i ∈ D.input, ∀ j ∈ D.output,
      (|(a.1:ℝ)-i| + |(b.1:ℝ)-j|)/width μ p hT ≤ r) :
    |K ω (Shape.slope μ p) (price μ p) hab / costScale μ p hT -
      D.Yreal s t (Shape.slope μ p) (price μ p) (costScale μ p hT) ω| ≤ X*r^θ := by
  refine (h.all hc hg).close hA ?_
  intro i hi j hj hij
  have he := hu.spatial _ _ _ _ ha hb (h.1 i hi) (h.2 j hj)
    (hs.trans (layer_site ..).symm) (ht.trans (layer_site ..).symm)
    (by simpa only [hs,ht] using hg) hab hij
  rw [← sub_div,abs_div,abs_of_pos hA,div_le_iff₀ hA,mul_right_comm X _ (costScale μ p hT)]
  refine he.trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow
    (by positivity) ?_ hθ) (by positivity))
  exact hr i hi j hj

end LPP.Priced.Prices
