module

public import LPP.StationaryOutput.Exact
public import LPP.StartLaw.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A direct upper and lower barrier for the centered height -/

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

private theorem barrier_control (hw : 0 < w) (hu : 0 < u) (hc : 0 < c)
    (ha : u*Real.sqrt w ≤ a) (hD : 0 ≤ D) (hz : 1 ≤ z)
    (hne : |center v T j| ≤ D*w) (hl : s ∉ barrier e 0 w (u*c) z) (i : ℤ) :
    |Z e i s| / a ≤ (u⁻¹ + c*D)*z + c*(|(i:ℝ)-center v T j|/w) := by
  have hw' : 0 < (w:ℝ) := by exact_mod_cast hw
  have hx := Real.sqrt_pos.mpr hw'
  have ha' := (mul_pos hu hx).trans_le ha
  have hh : |Z e i s - Z e 0 s| / Real.sqrt w - u*c*|(i:ℝ)-(0:ℤ)|/w ≤ z :=
    le_of_not_gt fun h => hl ⟨i,h⟩
  rw [Profile.Z_zero,sub_zero,Int.cast_zero,sub_zero,mul_div_assoc] at hh
  have ht : |(i:ℝ)|/w ≤ |(i:ℝ)-center v T j|/w + D := by
    rw [div_le_iff₀ hw',add_mul,div_mul_cancel₀ _ hw'.ne']
    linarith only [abs_sub_abs_le_abs_sub (i:ℝ) (center v T j),hne]
  have hf : u*(|Z e i s|/a) ≤ |Z e i s|/Real.sqrt w := by
    rw [← mul_div_assoc,div_le_div_iff₀ ha' hx]
    linarith only [mul_le_mul_of_nonneg_left ha (abs_nonneg (Z e i s))]
  apply le_of_mul_le_mul_left _ hu
  rw [mul_add,← mul_assoc u _ z,mul_add u (u⁻¹),mul_inv_cancel₀ hu.ne']
  linarith only [hh,hf,mul_le_mul_of_nonneg_left ht (mul_pos hu hc).le,
    mul_le_mul_of_nonneg_left hz (show 0 ≤ u*c*D by positivity)]

theorem height_barriers {k : ℤ} (hT : 0 < T) (hw : 0 < w) (hu : 0 < u) (hc : 0 < c)
    (ha : u*Real.sqrt w ≤ a) (hD : 0 ≤ D) (hz : 1 ≤ z) (hne : |center v T j| ≤ D*w)
    (hs : ∀ x, Update x s) (hk : Feasible T j k) (hk' : |(k:ℝ)-center v T j| ≤ 1)
    (h₁ : array s ∉ layerAlarm 0 T v (center v T j) w e b a c z)
    (h₂ : |K (array s) e b hk| ≤ z*a)
    (h₃ : s ∉ barrier e 0 w (u*c) z) :
    |H T s j - e*j - b*T| ≤ (1+u⁻¹+c*D+c)*z*a := by
  have hw' : (1:ℝ) ≤ w := by exact_mod_cast hw
  have ha' := (mul_pos hu (Real.sqrt_pos.mpr (zero_lt_one.trans_le hw'))).trans_le ha
  have hh := barrier_control hw hu hc ha hD hz hne h₃
  have hz' := mul_le_mul_of_nonneg_left hz hc.le
  have ha'' (x : ℝ) : |x|/a = |x/a| := by rw [abs_div,abs_of_pos ha']
  rw [← div_le_iff₀ ha',ha'',abs_le]
  obtain ⟨hi,he⟩ := start_arrival hs hT j
  constructor
  · have hm : Z e k s + K (array s) e b hk ≤ H T s j - e*j - b*T := by
      rw [score_identity]
      linarith only [arrival_le_H hs hk]
    refine le_trans ?_ (div_le_div_of_nonneg_right hm ha'.le)
    have hk₁ := hh k
    rw [ha''] at hk₁
    have hk₂ : |K (array s) e b hk / a| ≤ z := by
      rwa [abs_div,abs_of_pos ha',div_le_iff₀ ha']
    have hk₃ := (div_le_one (zero_lt_one.trans_le hw')).mpr (hk'.trans hw')
    rw [add_div]
    linarith only [(abs_le.mp hk₁).1,(abs_le.mp hk₂).1,hz',
      mul_le_mul_of_nonneg_left hk₃ hc.le]
  have hp := hh (start T j s)
  rw [ha''] at hp
  rw [← he,← score_identity,add_div]
  linarith only [(abs_le.mp hp).2,centered_upper hw hc hi h₁,hz',hc]

end LPP.StationaryOutput
