module

public import LPP.Targets.Requested
public import LPP.Targets.Early
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Probability of the final prescription for targets of small diameter, p. 109 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Targets
open Layer Priced BlockDensity LocalKernel Connection
open scoped Classical

open RewardTubes ConnectionScale RewardTrial Routes
namespace Frame

variable {r : Frame} {zmin y₀ m b : ℝ} {P Q : ℤ → ℝ} {ω η ζ : ArrayEnv}
    {n j : ℕ} {U : Set Site} {μ : Measure ℝ} [IsProbabilityMeasure μ]
variable {I : Set ℝ}

theorem last_probability (h : r.Valid zmin) (hb : 0 < b)
    (ht : r.tested μ U m b ω) (hp : r.Bounded P Q)
    (hy : y₀ ∈ Icc (-4*r.B) (4*r.B)) (hi : MeasurableSet I) (hv : 0 < volume.real I)
    (hd : ∀ y ∈ I, |y-y₀| ≤ r.ξ)
    (he : η ∈ r.early P Q y₀ (r.p.N-1)) :
    b*r.ξ * volume.real I ≤ (iid μ).real (test U ω
      {ζ | splice (r.stations (r.p.N-1)) (η,ζ) ∈ r.S ∩ r.difference P Q ⁻¹' I}) := by
  let j := r.p.N-1
  have hf := h.scale h.end_lt
  obtain ⟨G,_,hg,hc⟩ := ht.2 j h.end_lt
  have hz : |(0:ℝ)| ≤ r.F j := by simpa using hf.short.le
  have hℓ : volume.real I ≤ r.A * volume.real I / r.F j := by
    rw [le_div_iff₀ hf.short,mul_comm]
    exact mul_le_mul_of_nonneg_right hf.small hv.le
  have hm := (r.measurable_S.inter (hi.preimage (r.measurable_difference P Q))).preimage
    (splice_measurable (r.stations j) η)
  refine (mul_le_mul_of_nonneg_left hℓ (mul_pos hb h.pos).le).trans
    ((hc 0 hz).2 _ (mul_pos h.long hv) _ hm ?_)
  intro ζ hr
  refine ⟨r.offer P Q η,r.requested P Q η ζ I,(h.left_close he).1,
    measurable_lastSet hi ..,?_,(size_lastSet h.long I _ _).ge,?_⟩
  · intro t ht'
    exact hf.room (h.requested_le hp hy hd he hr ht')
  intro ρ heq hh ha hl hf' ht'
  exact h.finish hp hy hd he hr heq (hg ρ hh) ha hl hf' ht'

theorem small_target (h : r.Valid zmin) (hm : 0 < m) (hb : 0 < b)
    (ht : r.tested μ U m b ω) (hp : r.Bounded P Q)
    (hy : y₀ ∈ Icc (-4*r.B) (4*r.B)) (hi : MeasurableSet I) (hv : 0 < volume.real I)
    (hd : ∀ y ∈ I, |y-y₀| ≤ r.ξ) :
    (m^(r.p.N+1)*(b*r.ξ^2)^(r.p.N-1)*(b*r.ξ)) * volume.real I ≤
      (iid μ).real (test U ω (r.S ∩ r.difference P Q ⁻¹' I)) := by
  rw [mul_assoc _ (b*r.ξ) (volume.real I)]
  have ha := (mul_pos (mul_pos hb h.pos) hv).le
  refine (mul_le_mul_of_nonneg_right
    (early_probability h hm hb ht hp hy h.end_lt.le) ha).trans ?_
  exact Successive.step (D:=r.stations (r.p.N-1))
    (r.measurable_early P Q y₀ _) (r.measurable_S.inter
      (hi.preimage (r.measurable_difference P Q))) ha
    (fun _ he => last_probability h hb ht hp hy hi hv hd he)

/-- A bound uniform in both price lists and all Borel subsets of the target interval. -/
theorem conditional (h : r.Valid zmin) (hm : 0 < m) (hb : 0 < b)
    (ht : r.tested μ U m b ω) (hp : r.Bounded P Q)
    (hi : MeasurableSet I) (hs : I ⊆ Icc (-4*r.B) (4*r.B)) :
    (m^(r.p.N+1)*(b*r.ξ^2)^(r.p.N-1)*(b*r.ξ)) * volume.real I ≤
      (iid μ).real (test U ω (r.S ∩ r.difference P Q ⁻¹' I)) := by
  refine by_pieces (P:=iid μ) h.pos (r.measurable_S.preimage (splice_measurable U ω))
    ((r.measurable_difference P Q).comp (splice_measurable U ω)) hi hs ?_
  intro V hV hme hv hd
  obtain ⟨y₀,hy⟩ : V.Nonempty := by
    by_contra hn
    rw [not_nonempty_iff_eq_empty.mp hn,measureReal_empty] at hv
    exact lt_irrefl _ hv
  exact small_target h hm hb ht hp (hs (hV hy)) hme hv (fun y hy' => hd y hy' y₀ hy)

end Frame
end LPP.Targets
