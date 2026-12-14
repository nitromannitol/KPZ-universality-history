module

public import LPP.Support.TailTests
public import LPP.Support.Tensor
import Mathlib.Tactic.Linarith

/-!
# A dimension-free estimate for Gaussian upper tails

The scalar comparison tensorizes without changing the coefficient 128.
The two input tests each have mean at least p/2 after restricting to a
box. The price in probability is therefore exactly the power 256.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Support.Interpolation
open Tensor

variable {n : ℕ} {b p R δ q t r K : ℝ} {Y : (Fin n → ℝ) → ℝ}

theorem test_integral_lower (h : Continuous Y) (hY : Midpoint Y R K)
    (hR : 1 ≤ R) (hb : b ∈ Ioc (0:ℝ) 1) (hδ : 0 < δ)
    (hq : q + 6*δ ≤ 2*t-r) (hK : 0 ≤ K) (he : K * (-Real.log b) ≤ δ)
    (hp : 0 < p)
    (hu : p/2 ≤ ∫ x, inside (fun x => Y x-t) b δ R x ∂joint n)
    (hl : p/2 ≤ ∫ x, inside (fun x => r-Y x) b δ R x ∂joint n) :
    (p/2)^256 ≤ ∫ x, above Y b δ q x ∂joint n := by
  have hf := continuous_above h b δ q
  have hg := continuous_inside (h.sub continuous_const) b δ R (U := fun x => Y x-t)
  have hh := continuous_inside (continuous_const.sub h) b δ R (U := fun x => r-Y x)
  have hfb (x) : above Y b δ q x ∈ Icc b 1 := cap_mem hb.2 _
  have hc := scalar.tensor (b := 0) hb.1 hf hg hh hfb
    (fun _ => cap_mem hb.2 _) (fun _ => cap_mem hb.2 _)
    (fun z y => by rw [add_zero]; exact midpoint_test hY hR hb hδ hq hK he z y)
  have hi : Integrable (above Y b δ q) (joint n) :=
    integrable_of_le_of_le hf.aestronglyMeasurable (ae_of_all _ fun x => (hfb x).1)
      (ae_of_all _ fun x => (hfb x).2) (integrable_const b) (integrable_const 1)
  have hf' : 0 < ∫ x, above Y b δ q x ∂joint n := by
    refine hb.1.trans_le ?_
    simpa using! (integral_mono (integrable_const b) hi (fun x => (hfb x).1))
  have hp' : 0 < p/2 := by positivity
  apply (Real.log_le_log_iff (pow_pos hp' 256) hf').mp
  rw [Real.log_pow]
  norm_num only [Nat.cast_ofNat]
  linarith only [hc, Real.log_le_log hp' hu, Real.log_le_log hp' hl]

end LPP.Support.Interpolation
