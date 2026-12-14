module

public import LPP.StationaryOutput.Barriers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A two-sided stretched exponential tail for the centered height -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.StationaryOutput

open TightGrid Shape Contact Landscape StartLaw NeighborWidth LowerTail
open Profile (Z H Realization)
open Layer (K layerAlarm measurableSet_layerAlarm layer_tail)
open Stationary (State Update)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {α β v d b e m h y : ℝ} {N : ℕ} {T i j : ℤ}

variable {z D R a c C u : ℝ} {w : ℕ} {s : State}

open Real

private theorem tail_mono {x a u : ℝ} (ha : 0 < a) (hu : a ≤ u) (hx : √z ≤ x) :
    exp (-u*x) ≤ exp (-a*√z) := by
  rw [exp_le_exp,neg_mul,neg_mul,neg_le_neg_iff]
  exact mul_le_mul hu hx (sqrt_nonneg _) (ha.le.trans hu)

theorem height_tail (hμ : ConditionB μ) (hR : 0 ≤ R) (hD : 0 ≤ D) :
    ∃ F B c : ℝ, 0 < F ∧ 0 < B ∧ 0 < c ∧ ∀ e : ℝ, |e| ≤ R →
      ∀ (r : Realization μ (velocity μ e)) {T : ℤ} (hT : 0 < T) (j : ℤ),
      |center (velocity μ e) T j| ≤ D * W μ e hT →
      ∀ z : ℝ, 1 ≤ z → (r.ν : Measure State).real
        {s | F*z*A μ e hT < |H T s j - e*j - intercept (simplex μ) e*T|} ≤
        B*exp (-c*√z) := by
  obtain ⟨C,hC,hreal⟩ := Profile.uniform_realizations hμ hR
  obtain ⟨_,b,_,_,hb,_,ha⟩ := slope_scales hμ hR
  obtain ⟨c,L,hc,hL,hup⟩ := layer_tail hμ (mean_lt_label hμ _) (label_interval hμ hR)
  obtain ⟨E,f,hE,hf,hpair⟩ := pair_tail hμ hR 1
  obtain ⟨G,g,hG,hg,hh⟩ := barrier_tail hC (mul_pos hb hc)
  let a := min c (min f g)
  have ha' : 0 < a := lt_min hc (lt_min hf hg)
  refine ⟨1+b⁻¹+c*D+c,L+(E+G),a,by positivity,by positivity,ha',?_⟩
  intro e he r T hT j hne z hz
  have hder := Curvature.deriv_simplex_velocity hμ e
  obtain ⟨r',hr',_,hC'⟩ := hreal r (by rw [r.slope_eq,hder]; exact he)
  have hv := velocity_range hμ e
  obtain ⟨k,hk,hk'⟩ := rounded ⟨hv.1.le,hv.2.le⟩ hT j
  let w := width μ (label μ e) hT
  let A₀ := A μ e hT
  let q := intercept (simplex μ) e
  let v₀ := velocity μ e
  have hw : 0 < w := widthAt_pos hμ (mean_lt_label hμ _) le_rfl
  have hz' := zero_le_one.trans hz
  have hs : √z ≤ z := sqrt_le_self_iff.mpr (.inr hz)
  have hp := array_preserving r.law
  let U := layerAlarm 0 T v₀ (center v₀ T j) w e q A₀ c z
  let V := {ω : Site → ℝ | z*A₀ < |K ω e q hk|}
  let J := barrier e 0 w (b*c) z
  have h₁ : (r.ν:Measure State).real (array ⁻¹' U) ≤ L*exp (-a*√z) := by
    rw [hp.measureReal_preimage (measurableSet_layerAlarm ..).nullMeasurableSet]
    have h := hup _ (label_mem hμ he) hT 0 (center v₀ T j) z hz'
    rw [slope_label hμ,price_label hμ] at h
    exact h.trans (mul_le_mul_of_nonneg_left (tail_mono ha' (min_le_left ..) hs) hL.le)
  have h₂ : (r.ν:Measure State).real (array ⁻¹' V) ≤ E*exp (-a*√z) := by
    have hm : MeasurableSet V := measurableSet_lt measurable_const
      (continuous_abs.measurable.comp (Layer.measurable_K e q hk))
    rw [hp.measureReal_preimage hm.nullMeasurableSet]
    have hnear : |(j:ℝ)-k-velocity μ e*T| ≤ 1*W μ e hT := by
      rw [one_mul,sub_right_comm,abs_sub_comm]
      exact hk'.trans (W_one hμ e hT)
    exact (hpair e he hT hk hnear z hz').trans (mul_le_mul_of_nonneg_left
      (tail_mono ha' ((min_le_right ..).trans (min_le_left ..)) hs) hE.le)
  have h₃ : (r.ν:Measure State).real J ≤ G*exp (-a*√z) := by
    have h := hh r' hC'.le 0 hw z hz
    rw [hder,hr'] at h
    exact h.trans (mul_le_mul_of_nonneg_left
      (tail_mono ha' ((min_le_right ..).trans (min_le_right ..)) le_rfl) hG.le)
  rw [add_mul L,add_mul E]
  refine le_trans ?_ ((measureReal_union_le _ _).trans (add_le_add h₁
    ((measureReal_union_le _ _).trans (add_le_add h₂ h₃))))
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  refine measure_mono_ae ?_
  filter_upwards [r.law.localRule] with s hloc
  intro hbad
  by_contra h
  obtain ⟨hu,hv',hl⟩ := (show s ∉ array ⁻¹' U ∧ s ∉ array ⁻¹' V ∧ s ∉ J by
    simpa only [mem_union,not_or] using h)
  exact not_lt_of_ge (height_barriers hT hw hb hc (ha e he hT).2.2.1 hD hz hne hloc hk hk' hu
    (le_of_not_gt hv') hl) hbad

end LPP.StationaryOutput
