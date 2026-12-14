module

public import LPP.LowScore.Stack
public import LPP.LowScore.Upper
import Mathlib.Tactic.Linarith

/-! # The low-score event and its deterministic sufficient conditions, (7.8) -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LowScore
open Layer Shape LowerTail Directional Slab Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p θ d X c R G : ℝ}
  {s₀ T s t H u : ℤ} {hT : 0 < T} {N q : ℕ} {ω : Site → ℝ}

/-- All scores between the given two windows are low. -/
def event (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ}
    (hT : 0 < T) (s₀ : ℤ) (c R : ℝ) (s t : ℤ) : Set (Site → ℝ) :=
  {ω | ∀ a b : Site, inWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T a →
    inWindow (fraction (ρ μ p)) c (width μ p hT) R s₀ T b →
    layer a = s → layer b = t → ∀ h : a ≤ b,
      K ω (Shape.slope μ p) (price μ p) h ≤ -R * costScale μ p hT}

theorem measurableSet_event (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (hT : 0 < T) (s₀ : ℤ) (c R : ℝ) (s t : ℤ) :
    MeasurableSet (event μ p hT s₀ c R s t) := by
  simp only [event,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact measurableSet_le (measurable_K ..) measurable_const

theorem isLowerSet_event (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (hT : 0 < T) (s₀ : ℤ) (c R : ℝ) (s t : ℤ) :
    IsLowerSet (event μ p hT s₀ c R s t) := by
  intro ω η h he a b ha hb hs ht k
  exact (sub_le_sub (sub_le_sub (monotone_arrival k h) le_rfl)
    le_rfl).trans (he a b ha hb hs ht k)

theorem event_of_stack (hμ : ConditionB μ) (hp : (∫ t,t ∂μ) < p)
    (hθ : 0 < θ) (hd : 0 < d) (hX : 0 < X) (hR : 1 ≤ R) (hH : 0 < H)
    (hN : 2*G+1 ≤ (N:ℝ))
    (hG : (1+ρ μ p)*((1+(2*X+1)/d)*R*width μ p hT) ≤ G)
    (hstart : ∀ a : Site, layer a = s →
      |x (fraction (ρ μ p)) c (width μ p hT) a| ≤ R → a.2 < u)
    (hend : ∀ b : Site, layer b = t →
      |x (fraction (ρ μ p)) c (width μ p hT) b| ≤ R → u+(q:ℤ)*H ≤ b.2)
    (hcost : (4*X+1)*R*costScale μ p hT + 1 ≤ (q:ℝ)*costScale μ p hH)
    (hω : ∀ z, ω z ∈ Icc (0:ℝ) 1) (hu : Upper μ p hT s₀ c θ d X ω)
    (hslabs : ∀ j < q, ω ∈ lowStarts p (price μ p) hH N (-1*costScale μ p hH)
      (left u H (ρ μ p) c G j)) : ω ∈ event μ p hT s₀ c R s t := by
  intro a b ha hb hs ht h
  obtain ⟨π,hπ⟩ := exists_geodesic ω h
  rw [K_eq_geodesic_score ω _ _ h hπ]
  by_contra! he
  have hA := costScale_pos hμ hp hT
  have hW : 0 < (width μ p hT:ℝ) := Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)
  have hin := confined hu hA hθ hd hX hR π ha.1 hb.2.1 ha.2.2 he
  have hfirst {r : Site} (hr : r ≤ b) (_ : r.2 = u) (τ : Path a r) :
      τ.centeredArrival ω (p-price μ p) (price μ p) ≤ 2*X*R*costScale μ p hT :=
    segment_bound hu hA hθ hd hX hR τ ha.1 ((layer_mono hr).trans hb.2.1) a (.inl rfl) ha.2.2
  have hlast {r : Site} (hr : a ≤ r) (_ : r.2 = u+(q:ℤ)*H) (τ : Path r b) :
      τ.centeredArrival ω (p-price μ p) (price μ p) ≤ 2*X*R*costScale μ p hT :=
    segment_bound hu hA hθ hd hX hR τ (ha.1.trans (layer_mono hr)) hb.2.1 b (.inr rfl) hb.2.2
  have hh := stack_centered hH (ρ_pos hμ hp) hW hN hG hslabs hω (hstart a hs ha.2.2)
    (hend b ht hb.2.2) hfirst hlast π hin
  unfold Shape.slope at he
  linarith only [he,hh,hcost]

end LPP.LowScore
