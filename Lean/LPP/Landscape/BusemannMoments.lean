module

public import LPP.Profile.MomentField
public import LPP.Contact.Strict
import Mathlib.Tactic.Positivity

/-! # The moment bound of §1.5 for the original array, p. 5 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Landscape
open Shape Directional Stationary

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v₀ v₁ : ℝ}

private theorem horizontal_bound {p C : ℝ} {ν : ProbabilityMeasure State}
    {B : BusemannField} (hν : RecoveringLaw (iidLaw μ) ν)
    (hB : Represents μ p ν B) (hm : Profile.MaxBound μ p ν C)
    (k : ℕ) {r : ℝ} (hr : 1 ≤ r) :
    eLpNorm (fun ω => B ω 0 (k,0) - k*p) (ENNReal.ofReal r) (iid μ) ≤
      ENNReal.ofReal (C * r * Real.sqrt k) := by
  have hd := (Profile.identDistrib_B_increment hν hB 0 (k,0)).comp
    (measurable_id.sub_const ((k:ℝ)*p))
  have he : (fun s => increment s 0 (k,0) - k*p) = centered p (price μ p) 0 (k,0) := by
    ext s
    simp [centered, mul_comm p]
  rw [show eLpNorm (fun ω => B ω 0 (k,0) - k*p) _ (iid μ) =
      eLpNorm (fun s => increment s 0 (k,0) - k*p) (ENNReal.ofReal r) (ν : Measure State)
      from hd.eLpNorm_eq _, he]
  refine (eLpNorm_mono_real (measurable_centered ..).aestronglyMeasurable ?_).trans
    (hm 0 (1,0) (Or.inl rfl) r hr k)
  intro s
  rw [Real.norm_eq_abs]
  simpa using le_centeredMax p (price μ p) 0 (1,0)
    (k := k) (i := k) (by simp) s

/-- For any version of the limits (1.1) on the i.i.d. weight space,
the bound is uniform on a compact interval of interior directions.
The same estimate includes the zero-length increment. -/
theorem busemann_moments (hμ : ConditionB μ) (h₀ : 0 < v₀) (hI : v₀ ≤ v₁)
    (h₁ : v₁ < 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ v ∈ Icc v₀ v₁, ∀ {B : BusemannField}, BusemannLimit μ v B →
      ∀ k : ℕ, ∀ r : ℝ, 1 ≤ r →
      let d := deriv (simplex μ) v
      let X := fun ω => |B ω 0 (k,0) - k * (d + intercept (simplex μ) d)| ^ r
      Integrable X (iid μ) ∧ (∫ ω, X ω ∂iid μ) ^ (1/r) ≤ C * r * Real.sqrt k := by
  have hs := (Contact.strictAntiOn_deriv_simplex hμ).antitoneOn
  have hv₀ : v₀ ∈ Ioo (0:ℝ) 1 := ⟨h₀, hI.trans_lt h₁⟩
  have hv₁ : v₁ ∈ Ioo (0:ℝ) 1 := ⟨h₀.trans_le hI, h₁⟩
  have hl := (strictMono_label hμ).monotone
  obtain ⟨C,hC,h⟩ := directional_field hμ (mean_lt_label hμ _)
    (hl (hs hv₀ hv₁ hI))
  refine ⟨C,hC,?_⟩
  intro v hv B hB k r hr
  have hv' : v ∈ Ioo (0:ℝ) 1 := ⟨h₀.trans_le hv.1, hv.2.trans_lt h₁⟩
  let d := deriv (simplex μ) v
  let p := label μ d
  obtain ⟨ν,B',hν,_,_,_,_,_,hB',hm⟩ := h p
    ⟨hl (hs hv' hv₁ hv.2), hl (hs hv₀ hv' hv.1)⟩
  have hlim : BusemannLimit μ v B' := hB'.limit (by
    rw [show p = label μ d from rfl, slope_label hμ]
    exact deriv_contact hμ hv' ((simplex_regular hμ).1 v hv'))
  let f := fun ω => B ω 0 (k,0) - k*p
  have hb : eLpNorm f (ENNReal.ofReal r) (iid μ) ≤ ENNReal.ofReal (C*r*Real.sqrt k) := by
    have he : f =ᵐ[iid μ] fun ω => B' ω 0 (k,0) - k*p :=
      (hB.unique hlim hv').mono fun ω e => by simp only [f, e]
    rw [eLpNorm_congr_ae he]
    exact horizontal_bound hν hB' hm k hr
  have hr' := zero_lt_one.trans_le hr
  have h0 := (ENNReal.ofReal_pos.mpr hr').ne'
  have hf : MemLp f (ENNReal.ofReal r) (iid μ) := lt_of_le_of_lt hb ENNReal.ofReal_lt_top
  have hi := hf.integrable_norm_rpow h0 ENNReal.ofReal_ne_top
  rw [hf.eLpNorm_eq_integral_rpow_norm h0 ENNReal.ofReal_ne_top,
    ENNReal.ofReal_le_ofReal_iff (by positivity)] at hb
  simp only [Real.norm_eq_abs, ENNReal.toReal_ofReal hr'.le] at hi hb
  simp only [one_div]
  exact ⟨hi, hb⟩

end LPP.Landscape
