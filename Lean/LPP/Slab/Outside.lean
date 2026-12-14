module

public import LPP.Slab.DeficitSides
public import LPP.Slab.DeficitBoundary
public import LPP.Slab.TiltInterval
public import LPP.Slab.TiltCostTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A uniform tail beyond the shape sublevel, (6.13), p. 77 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Slab
open LowerTail Shape Growth

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B : ℝ} {H s : ℤ}

/-- Equation (6.13). The constants and the exponent are chosen before D.
Only the height at which the estimate starts is allowed to depend on D. -/
theorem outside_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ c C β : ℝ, 0 < c ∧ 0 < C ∧ β ∈ Ioo (1/2:ℝ) 1 ∧
      ∀ D : ℝ, 1 ≤ D → ∃ H₀ : ℤ, 0 < H₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), H₀ ≤ H → IsRecord μ p hH α B →
      ∀ N : ℕ, N+1 ≤ width μ p hH →
      (iid μ).real {ω | ∃ i : ℕ, i ≤ N ∧ ∃ j : ℕ,
        D * costScale μ p hH ≤ H * deficit μ p ((j:ℝ)/H) ∧
        -(D * costScale μ p hH)/4 ≤ endpointValue (translate (i,0) ω) p (price μ p) hH
          (Int.natCast_nonneg j)} ≤ C * Real.exp (-c * D^(1-β)) := by
  obtain ⟨q₀,q₁,a,hq₀,hJ,ha,hm⟩ := label_margin hp₀ hI
  obtain ⟨c₀,hc₀,hgain⟩ := tilt_boundary hμ hp₀ hI
  obtain ⟨ε,c,C,β,hε,hc,hC,hβ,ht⟩ := tilt_score_tail hμ hq₀ hJ hα hB hc₀
  refine ⟨c,2*C,β,hc,by positivity,hβ,?_⟩
  intro D hD
  obtain ⟨H₁,hH₁,hi⟩ := midpoint_interval hμ hp₀ hI hD hε ha hm
  obtain ⟨H₂,_,hb⟩ := deficit_boundaries hμ hp₀ hI hD
  refine ⟨max H₁ H₂,hH₁.trans_le (le_max_left ..),?_⟩
  intro p hp H hH hl hr N hN
  let b (x : ℝ) := (p + deriv (crossSection μ) x)/2
  let E (x : ℝ) := {ω | ∃ i : ℕ, i ≤ N ∧ ∃ j : ℕ, D * costScale μ p hH / 4 ≤
    endpointValue (translate (i,0) ω) (b x) (price μ (b x)) hH (Int.natCast_nonneg j)}
  obtain ⟨l,r,hpos,hlr,he₁,he₂,hs,_⟩ := hb p hp hH ((le_max_right ..).trans hl)
  have hpos' := hpos.trans hlr
  have hA := costScale_pos hμ (hp₀.trans_le hp.1) hH
  have side (x : ℝ) (hx : 0 < x) (he : H * deficit μ p x = D * costScale μ p hH) :
      (iid μ).real (E x) ≤ C * Real.exp (-c * D^(1-β)) := by
    obtain ⟨_,hb',hclose⟩ :=
      hi p hp hH ((le_max_left ..).trans hl) hx.le (show b x = _ from rfl) he.le
    have hg := (hgain p hp hD hx (show b x = _ from rfl) hH he).1
    exact ht p (hm p hp).1 (b x) hb' hH hr hclose ((le_div_iff₀ hA).mpr hg)
      hx rfl hD he.le N hN
  refine (measureReal_mono (s₂ := E l ∪ E r) ?_).trans ((measureReal_union_le _ _).trans
    ((add_le_add (side l hpos he₁) (side r hpos' he₂)).trans_eq (by ring)))
  rintro ω ⟨i,hsi,j,hj,hscore⟩
  have hj' : 0 ≤ (j:ℝ)/H := by positivity
  have hit (x : ℝ) (hx : 0 < x) (he : H * deficit μ p x = D * costScale μ p hH)
      (hdir : 0 ≤ (p-b x)*((j:ℝ)/H-x)) : ω ∈ E x := by
    have hg := (hgain p hp hD hx (show b x = _ from rfl) hH he).2 _ hj' hdir
    have heq := endpointValue_deficit_change μ p (b x) hH (translate (i,0) ω)
      (Int.natCast_nonneg j)
    rw [Int.cast_zero,sub_zero,Int.cast_natCast] at heq
    exact ⟨i,hsi,j,by linarith only [heq,hg,hscore]⟩
  exact (hs _ hj' hj).imp (hit l hpos he₁) (hit r hpos' he₂)

end LPP.Slab
