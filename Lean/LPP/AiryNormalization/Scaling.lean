module

public import LPP.AiryNormalization.Maximum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # The spatial and height normalization on page 2 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology

namespace LPP.AiryNormalization
open Landscape

variable {n : ℕ} {a b : ℝ}

def start (n : ℕ) (x : ℝ) : ℝ := 2*x*(n:ℝ)^(-(1/3:ℝ))

def finish (n : ℕ) (y : ℝ) : ℝ := 1 + 2*y*(n:ℝ)^(-(1/3:ℝ))

theorem eventually_ordered {K : Set (ℝ × ℝ)} (hK : IsCompact K) :
    ∀ᶠ n : ℕ in atTop, ∀ p ∈ K, start n p.1 ≤ finish n p.2 := by
  obtain ⟨R,hR⟩ := hK.bddAbove_image
    (f := fun p : ℝ × ℝ => 2*(p.1-p.2)) (by fun_prop)
  have he : Tendsto (fun n : ℕ => R * (n:ℝ)^(-(1/3:ℝ))) atTop (𝓝 0) := by
    simpa only [Function.comp_def,mul_zero] using
      ((tendsto_rpow_neg_atTop (by norm_num : (0:ℝ) < 1/3)).comp
        tendsto_natCast_atTop_atTop).const_mul R
  filter_upwards [he.eventually_lt_const zero_lt_one] with n hn
  intro p hp
  have hb : 2*(p.1-p.2) ≤ R := hR (mem_image_of_mem _ hp)
  have ht := mul_le_mul_of_nonneg_right hb
    (by positivity : 0 ≤ (n:ℝ)^(-(1/3:ℝ)))
  unfold start finish
  linarith only [ht,hn]

theorem eventually_rectangle (x₀ x₁ y₀ y₁ : ℝ) :
    ∀ᶠ n : ℕ in atTop, ∀ x ∈ Icc x₀ x₁, ∀ y ∈ Icc y₀ y₁, start n x ≤ finish n y := by
  filter_upwards [eventually_ordered (K := Icc x₀ x₁ ×ˢ Icc y₀ y₁)
    (isCompact_Icc.prod isCompact_Icc)] with n hn
  exact fun x hx y hy => hn (x,y) ⟨hx,hy⟩

theorem eventually_maximum {K : Set (ℝ × ℝ)} (hK : IsCompact K) :
    ∀ᶠ n : ℕ in atTop, ∀ w : Lines n, ∀ p ∈ K,
      IsGreatest (score w '' subdivisions n (start n p.1) (finish n p.2))
        (Bn w (start n p.1) (finish n p.2)) := by
  filter_upwards [eventually_gt_atTop (0:ℕ),eventually_ordered hK] with n hn h
  exact fun w p hp => Bn_isGreatest hn (h p hp) w

def normalized (n : ℕ) (p : Lines n × ℝ × ℝ) : ℝ :=
  (n:ℝ)^(1/6:ℝ) * (Bn p.1 (start n p.2.1) (finish n p.2.2) -
    2 * Real.sqrt n - 2 * (p.2.2-p.2.1) * (n:ℝ)^(1/6:ℝ))

theorem continuous_normalized (n : ℕ) : Continuous (normalized n) := by
  have hc : Continuous (fun p : Lines n × ℝ × ℝ =>
      Bn p.1 (start n p.2.1) (finish n p.2.2)) :=
    (continuous_Bn n).comp (show Continuous (fun p : Lines n × ℝ × ℝ =>
      (p.1,start n p.2.1,finish n p.2.2)) by unfold start finish; fun_prop)
  unfold normalized
  exact continuous_const.mul ((hc.sub continuous_const).sub (by fun_prop))

def scaled (n : ℕ) (w : Lines n) : Sheet :=
  ⟨fun p => normalized n (w,p), (continuous_normalized n).comp (continuous_const.prodMk continuous_id)⟩

theorem scaled_apply (w : Lines n) (x y : ℝ) :
    scaled n w (x,y) = (n:ℝ)^(1/6:ℝ) *
      (Bn w (2*x*(n:ℝ)^(-(1/3:ℝ))) (1+2*y*(n:ℝ)^(-(1/3:ℝ))) -
        2*Real.sqrt n - 2*(y-x)*(n:ℝ)^(1/6:ℝ)) := rfl

@[fun_prop] theorem continuous_scaled (n : ℕ) : Continuous (scaled n) :=
  ContinuousMap.continuous_of_continuous_uncurry (scaled n) (continuous_normalized n)

@[fun_prop] theorem measurable_scaled (n : ℕ) : Measurable (scaled n) :=
  (continuous_scaled n).measurable

end LPP.AiryNormalization
