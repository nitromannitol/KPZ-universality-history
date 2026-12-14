module

public import LPP.StartLaw.Radius
public import LPP.StartLaw.Pair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A uniform tail for the maximizing station, (11.10) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped ENNReal Topology

namespace LPP.StartLaw
open Layer hiding Z
open Stationary Directional Shape Landscape LowerTail Contact NeighborWidth
open Profile (Z H pinned Row Realization)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T i j k : ℤ} {s : State}
  {ω : Site → ℝ} {d q v R C c z : ℝ}

open Real

private theorem tail_mono {a b x : ℝ} (ha : 0 < a) (hb : a ≤ b) (hx : √z ≤ x) :
    exp (-b*x) ≤ exp (-a*√z) := by
  rw [exp_le_exp,neg_mul,neg_mul,neg_le_neg_iff]
  exact mul_le_mul hb hx (sqrt_nonneg _) (ha.le.trans hb)

theorem start_scaled (hμ : ConditionB μ) (hR : 0 ≤ R) (hC : 0 < C) :
    ∃ F B c : ℝ, 0 < F ∧ 0 < B ∧ 0 < c ∧ ∀ {v} (r : Realization μ v), r.C ≤ C →
      ∀ d : ℝ, deriv (simplex μ) v = d → |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T) (j : ℤ),
      ∀ z : ℝ, 1 ≤ z → (r.ν : Measure State).real
        {s | F*z*W μ d hT < |(start T j s:ℝ)-center (velocity μ d) T j|} ≤
        B*exp (-c*√z) := by
  obtain ⟨_,b,_,_,hb,_,ha⟩ := slope_scales hμ hR
  obtain ⟨c,D,hc,hD,hup⟩ := layer_tail hμ (mean_lt_label hμ _) (label_interval hμ hR)
  obtain ⟨E,e,hE,he,hpair⟩ := pair_tail hμ hR 1
  obtain ⟨G,g,hG,hg,hh⟩ := barrier_tail hC (by positivity : 0 < b*c/2)
  let a := min c (min e g)
  have ha' : 0 < a := lt_min hc (lt_min he hg)
  refine ⟨factor b c,D+(E+G),a,factor_pos hb hc,by positivity,ha',?_⟩
  intro v r hrc d hder hd T hT j z hz
  have hv := velocity_range hμ d
  obtain ⟨k,hk,hk'⟩ := rounded ⟨hv.1.le,hv.2.le⟩ hT j
  let w := width μ (label μ d) hT
  let A₀ := A μ d hT
  let q := intercept (simplex μ) d
  let v₀ := velocity μ d
  have hw : 0 < w := widthAt_pos hμ (mean_lt_label hμ _) le_rfl
  have hz' := zero_le_one.trans hz
  have hs : √z ≤ z := sqrt_le_self_iff.mpr (.inr hz)
  have hp := array_preserving r.law
  let U := layerAlarm 0 T v₀ (center v₀ T j) w d q A₀ c z
  let V := {ω : Site → ℝ | z*A₀ < |K ω d q hk|}
  let L := barrier d k w (b*c/2) z
  have h₁ : (r.ν:Measure State).real (array ⁻¹' U) ≤ D*exp (-a*√z) := by
    rw [hp.measureReal_preimage (measurableSet_layerAlarm ..).nullMeasurableSet]
    have h := hup _ (label_mem hμ hd) hT 0 (center v₀ T j) z hz'
    rw [slope_label hμ,price_label hμ] at h
    exact h.trans (mul_le_mul_of_nonneg_left (tail_mono ha' (min_le_left ..) hs) hD.le)
  have h₂ : (r.ν:Measure State).real (array ⁻¹' V) ≤ E*exp (-a*√z) := by
    have hm : MeasurableSet V := measurableSet_lt measurable_const (continuous_abs.measurable.comp (measurable_K d q hk))
    rw [hp.measureReal_preimage hm.nullMeasurableSet]
    have hnear : |(j:ℝ)-k-velocity μ d*T| ≤ 1*W μ d hT := by
      rw [one_mul,sub_right_comm,abs_sub_comm]
      exact hk'.trans (W_one hμ d hT)
    exact (hpair d hd hT hk hnear z hz').trans (mul_le_mul_of_nonneg_left
      (tail_mono ha' ((min_le_right ..).trans (min_le_left ..)) hs) hE.le)
  have h₃ : (r.ν:Measure State).real L ≤ G*exp (-a*√z) := by
    have h := hh r hrc k hw z hz
    rw [hder] at h
    exact h.trans (mul_le_mul_of_nonneg_left
      (tail_mono ha' ((min_le_right ..).trans (min_le_right ..)) le_rfl) hG.le)
  rw [add_mul,add_mul]
  refine le_trans ?_ ((measureReal_union_le _ _).trans (add_le_add h₁
    ((measureReal_union_le _ _).trans (add_le_add h₂ h₃))))
  apply ENNReal.toReal_mono (measure_ne_top _ _)
  refine measure_mono_ae ?_
  filter_upwards [r.law.localRule] with s hloc
  intro hbad
  by_contra h
  obtain ⟨hu,hv',hl⟩ := (show s ∉ array ⁻¹' U ∧ s ∉ array ⁻¹' V ∧ s ∉ L by
    simpa only [mem_union,not_or] using h)
  exact not_lt_of_ge (radius hw hb hc (ha d hd hT).2.2.1 hz hT hloc hk hk' hu
    (le_of_not_gt hv') hl) hbad

theorem start_tail (hμ : ConditionB μ) (hR : 0 ≤ R) (hC : 0 < C) :
    ∃ B c : ℝ, 0 < B ∧ 0 < c ∧ ∀ {v} (r : Realization μ v), r.C ≤ C →
      ∀ d : ℝ, deriv (simplex μ) v = d → |d| ≤ R → ∀ {T : ℤ} (hT : 0 < T) (j : ℤ),
      ∀ z : ℝ, 0 ≤ z → (r.ν : Measure State).real
        {s | z*W μ d hT < |(start T j s:ℝ)-center (velocity μ d) T j|} ≤
        B*exp (-c*√z) := by
  obtain ⟨F,B,c,hF,hB,hc,h⟩ := start_scaled hμ hR hC
  refine ⟨max B (exp c),c/√F,by positivity,by positivity,?_⟩
  intro v r hrc d hder hd T hT j z hz
  simpa only [Real.sqrt_eq_rpow] using Slab.rescale_stretched_tail (D:=B) hF hc
    (by norm_num : (0:ℝ) < 1/2)
    (fun y => (r.ν:Measure State).real
      {s | y*W μ d hT < |(start T j s:ℝ)-center (velocity μ d) T j|})
    (fun _ => measureReal_le_one)
    (fun y hy => by rw [← Real.sqrt_eq_rpow]; exact h r hrc d hder hd hT j y hy) z hz

end LPP.StartLaw
