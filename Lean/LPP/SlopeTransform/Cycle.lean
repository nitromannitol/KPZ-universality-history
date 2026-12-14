module

public import LPP.SlopeTransform.Center
public import LPP.SlopeCycle.Product
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Products of transforms around a real cycle, pp. 160–161 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.SlopeTransform
open Landscape ParabolicBox Evolution HeightChange LocalChange TwoSided BrownianSupport BrownianTilt

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r s y z l ε : ℝ} {K : Sheet} {f : Curve} {hh : 0 < h}

open SlopeCycle (drift drift₁ drift₂ drift₃ clipped_mean clipped_product)
variable {C c p q t : ℝ}

theorem cycle (hW : IsBrownian W) (ht : T1 ν) (he : T3 ν) (hh : 0 < h)
    (hc : Controls W ν 5 C c) (hp : |p| < min 1 (c/6))
    (hq : |q| < min 1 (c/6)) (hs : |t| < min 1 (c/6)) :
    Tendsto (fun r => Jr W ν hh r p q * Jr W ν hh r q t * Jr W ν hh r t p) atTop (𝓝 1) := by
  obtain ⟨hp₁,hp₂⟩ := lt_min_iff.mp hp
  obtain ⟨hq₁,hq₂⟩ := lt_min_iff.mp hq
  obtain ⟨hs₁,hs₂⟩ := lt_min_iff.mp hs
  have hab (x y : ℝ) : |x-y| ≤ |x| + |y| := by
    simpa only [sub_zero,zero_sub,abs_neg] using abs_sub_le x 0 y
  have hl : |p|+|q-p|+|t-p| ≤ 5 := by
    linarith only [hp₁,hq₁,hs₁,hab q p,hab t p]
  have h₁ : |p-q| ≤ c/3 := by linarith only [hp₂,hq₂,hab p q]
  have h₂ : |q-t| ≤ c/3 := by linarith only [hq₂,hs₂,hab q t]
  have h₃ : |t-p| ≤ c/3 := by linarith only [hp₂,hs₂,hab t p]
  refine Metric.tendsto_nhds.mpr ?_
  intro δ hδ
  filter_upwards [eventually_ge_atTop 1,
    clipped_mean he hW hh hc.pos hc.rate hl h₁ h₂ h₃ (half_pos hδ)] with r hr hb
  let S : Finset ℝ := {0,4*r,8*r}
  have hx : 0 ∈ S := by simp [S]
  have hy : 4*r ∈ S := by simp [S]
  have hz : 8*r ∈ S := by simp [S]
  obtain ⟨Q,hQ⟩ := hc.couple hh hr S
  have hr' := zero_le_one.trans hr
  let f := drift 0 (4*r) (8*r) p q t
  have hx' := local_transform (f:=f) (p:=p) (q:=q) hW ht hh hr' hQ.strip ⟨0,hx⟩
    (fun _ hu => drift₁ hr' p q t hu)
  have hy' := local_transform (f:=f) (p:=q) (q:=t) hW ht hh hr' hQ.strip ⟨4*r,hy⟩
    (fun _ hu => drift₂ hr' p q t hu)
  have hz' := local_transform (f:=f) (p:=t) (q:=p) hW ht hh hr' hQ.strip ⟨8*r,hz⟩
    (fun _ hu => drift₃ hr' p q t hu)
  rw [dist_eq_norm,← hx',← hy',← hz',← Complex.ofReal_mul,← Complex.ofReal_mul,
    ← clipped_product hW hh (zero_lt_one.trans_le hr) hx hy hz hQ.strip f p q t,
    ← Complex.ofReal_one,← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs]
  exact (hb hx hy hz hQ).trans_lt (half_lt_self hδ)

end LPP.SlopeTransform
