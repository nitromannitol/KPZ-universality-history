module

public import LPP.Layer.GridTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The simultaneous upper bound on all path segments, (7.1), pp. 88–89 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Directional Shape Contact LowerTail Slab Growth Frequency
open scoped Classical

private theorem rescale_grid {e a A L W w c z θ D d t t' Y X : ℝ}
    (ha : 0 < a) (hA : 0 < A) (hw : 0 < w) (hc : 0 < c) (hz : 1 ≤ z)
    (h : e/a + c*(W/w*X) ≤ 4/c*z*L)
    (hl : a/A*L ≤ D*t^θ*Y) (hd : d*t'^θ ≤ a*W/(A*w)) (hx : 0 ≤ X) :
    e/A ≤ (4/c*D)*z*t^θ*Y - c*d*t'^θ*X := by
  have hz' := zero_lt_one.trans_le hz
  have h₁ := mul_le_mul_of_nonneg_left h (div_pos ha hA).le
  have he : a/A*(e/a+c*(W/w*X)) = e/A + c*(a*W/(A*w))*X := by
    field_simp
  rw [he] at h₁
  have h₂ := mul_le_mul_of_nonneg_left hl (show 0 ≤ 4/c*z by positivity)
  have h₃ := mul_le_mul_of_nonneg_right hd (mul_nonneg hc.le hx)
  linarith only [h₁,h₂,h₃]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B : ℝ}

def Upper (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T : ℤ}
    (hT : 0 < T) (s : ℤ) (c₀ θ d X : ℝ) (ω : Site → ℝ) : Prop :=
  ∀ {a b : Site} (π : Path a b), s ≤ layer a → layer b ≤ s+T →
    layer a < layer b → ∀ y : Site, y = a ∨ y = b →
    let h := ((layer b-layer a:ℤ):ℝ)
    let v := fraction (ρ μ p)
    let W := (width μ p hT:ℝ)
    π.centeredArrival ω (Shape.slope μ p) (price μ p) / costScale μ p hT ≤
      X*(h/T)^θ*Real.log (2+|x v c₀ W y|) - d*((T:ℝ)/h)^θ*diam v W π

theorem upper_tail (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) :
    ∃ θ d K M : ℝ, 0 < θ ∧ 0 < d ∧ 0 < K ∧ 0 < M ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {T : ℤ} (hT : 0 < T), IsRecord μ p hT α B →
      ∀ (s : ℤ) (c₀ z : ℝ), 1 ≤ z →
        (iid μ).real {ω | ¬ Upper μ p hT s c₀ θ d (K*z) ω} ≤ M*Real.exp (-Real.log 2*z) := by
  obtain ⟨θ,d,D,hθ,hd,hD,hs⟩ := scale_log hμ hp₀ hI hα hB
  obtain ⟨c,M,hc,hM,hf⟩ := failure_bound hμ hp₀ hI
  refine ⟨θ,c*d,4/c*D,M,hθ,by positivity,by positivity,hM,?_⟩
  intro p hp T hT hr s c₀ z hz
  have hp' := hp₀.trans_le hp.1
  refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (hf p hp hT s c₀ z hz)
  intro ω hbad
  by_contra hω
  apply hbad
  intro a b π h₁ h₂ hab y hy
  obtain ⟨u,hu,huh,l,hl,ht⟩ := test_at_endpoint hμ hp' hT hω π h₁ h₂ hab hy
  obtain ⟨hlog,hdiam⟩ := hs p hp hT hr hu huh (by omega) (triplePos hu)
    (l:ℝ) _ hl
  have hw {N : ℤ} (hN : 0 < N) : 0 < (width μ p hN:ℝ) :=
    Nat.cast_pos.mpr (widthAt_pos hμ hp' le_rfl)
  rw [diam_change _ (hw hT) (hw (triplePos hu)) π] at ht
  rw [mul_div_assoc] at hlog
  exact rescale_grid (costScale_pos hμ hp' (triplePos hu)) (costScale_pos hμ hp' hT)
    (hw (triplePos hu)) hc hz ht hlog hdiam (diam_nonneg ..)

end LPP.Layer
