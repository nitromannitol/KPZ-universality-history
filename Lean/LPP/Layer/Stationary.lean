module

public import LPP.Layer.StationaryIncrements
public import LPP.Layer.StationaryScales
public import LPP.Layer.StationaryDisplacement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Stationary increments for a prescribed pair in (7.5), p. 89 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape Stationary Directional LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ C α B : ℝ}

/-- The stationary field may be at a different label and record height.
The four scale comparisons used from (7.4) are each bounded by L. -/
theorem stationary_pair (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hC : 0 < C) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ K D c χ : ℝ, 0 < θ ∧ 0 < K ∧ 0 < D ∧ 0 < c ∧ 0 < χ ∧
    ∀ p ∈ Icc p₀ p₁, ∀ p' ∈ Icc p₀ p₁,
    ∀ {ν : ProbabilityMeasure State}, RecoveringLaw (iidLaw μ) ν →
      (∀ᵐ s ∂(ν:Measure State), DirectedState μ p' s) → Profile.MaxBound μ p' ν C →
    ∀ {T U : ℤ} (hT : 0 < T) (hU : 0 < U) {L : ℝ},
      ComparableScales μ p p' hT hU L → IsRecord μ p' hU α B →
    ∀ (c₀ : ℝ) {R : ℝ}, 1 ≤ R → ∀ a z : Site, |layer z - layer a| ≤ T →
      |x (fraction (Contact.ρ μ p)) c₀ (width μ p hT) a| ≤ R →
      |x (fraction (Contact.ρ μ p)) c₀ (width μ p hT) z| ≤ R →
    ∀ y : ℝ, 1 ≤ y → (ν:Measure State).real {s |
      (K*L^5*R^2)*y*(delta (fraction (Contact.ρ μ p)) c₀ (width μ p hT) T a z)^θ <
        |Z μ p' (costScale μ p hT) z s - Z μ p' (costScale μ p hT) a s|} ≤
          D * Real.exp (-c*y^χ) := by
  obtain ⟨D,c,χ,hD,hc,hχ,hi⟩ := stationary_increments hμ hp₀ hI hC
  obtain ⟨θ,B',hθ,hB',hsc⟩ := stationary_scales hμ hp₀ hI hα hB
  obtain ⟨F,hF,hg⟩ := stationary_displacement hμ hp₀ hI
  let K := 2*B'*F^2
  refine ⟨θ,K,D,c,χ,hθ,by unfold K; positivity,hD,hc,hχ,?_⟩
  intro p hp p' hp' ν hν hs hmax T U hT hU L hcomp hrec c₀ R hR a z hspan ha hz y hy
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hT
  have hA' := costScale_pos hμ (hp₀.trans_le hp'.1) hU
  have hL := zero_lt_one.trans_le hcomp.one_le
  have hy' := zero_lt_one.trans_le hy
  let v := fraction (Contact.ρ μ p)
  let W : ℝ := width μ p hT
  let A := costScale μ p hT
  have ordered (a z : Site) (h : layer a ≤ layer z) (ht : layer z-layer a ≤ T)
      (ha : |x v c₀ W a| ≤ R) (hz : |x v c₀ W z| ≤ R) :
      (ν:Measure State).real {s |
        (K*L^5*R^2)*y*(delta v c₀ W T a z)^θ <
        |Z μ p' A z s - Z μ p' A a s|} ≤ D * Real.exp (-c*y^χ) := by
    let M := F*L^2*R
    let d := delta v c₀ W T a z
    let V := B'*M^2*d^θ*costScale μ p' hU
    obtain ⟨hm,hd,hmd,hx,hl⟩ := hg p hp p' hp' hT hU hcomp c₀ hR h ht ha hz
    obtain ⟨hm',hl'⟩ := hsc p' hp' hU hrec hm hd hmd
    have hd' : 0 ≤ d := hd
    have hV : 0 ≤ V := by unfold V; positivity
    have hbound := hi p' hp' hν hs hmax h hV (fun hh => hm' hh hx) (fun hh => hl' hh hl) y hy
    refine le_trans (measureReal_mono ?_) hbound
    intro s hbad
    rw [mem_ofPred,Z_sub,abs_div,abs_of_pos hA,lt_div_iff₀ hA] at hbad
    refine lt_of_le_of_lt ?_ hbad
    change 2*y*V ≤ K*L^5*R^2*y*d^θ*A
    have hco : costScale μ p' hU ≤ L*A := (div_le_iff₀ hA).mp hcomp.cost
    unfold V
    refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hco (by positivity))
      (by positivity : 0 ≤ 2*y)).trans_eq ?_
    unfold M K
    ring
  rcases le_total (layer a) (layer z) with h | h
  · exact ordered a z h ((le_abs_self _).trans hspan) ha hz
  · rw [abs_sub_comm] at hspan
    rw [delta_comm]
    refine le_trans (measureReal_mono ?_) (ordered z a h ((le_abs_self _).trans hspan) hz ha)
    intro s hbad
    rw [mem_ofPred, abs_sub_comm]
    exact hbad

end LPP.Layer
