module

public import LPP.RewardScale.Log
public import LPP.Layer.UpperVariable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # All segments in a short slice, (8.3), p. 103 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardScale
open Layer Directional Shape Contact LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ p α B θ d X c₀ : ℝ}
  {T s s₀ : ℤ} {hT : 0 < T} {hs : 0 < s} {ω : Site → ℝ}

/-- Dropping the time powers in (7.1) while keeping logarithmic growth. -/
theorem upper_log (hu : Upper μ p hs s₀ c₀ θ d X ω)
    (hθ : 0 < θ) (hd : 0 < d) (hX : 0 ≤ X)
    {a b : Site} (π : Path a b) (ha : s₀ ≤ layer a) (hb : layer b ≤ s₀+s)
    (y : Site) (hy : y = a ∨ y = b) :
    let v := fraction (ρ μ p)
    let u := (width μ p hs:ℝ)
    π.centeredArrival ω (Shape.slope μ p) (price μ p) / costScale μ p hs ≤
      X*Real.log (2+|x v c₀ u y|) - d*diam v u π := by
  intro v u
  have hlog : 0 ≤ Real.log (2+|x v c₀ u y|) :=
    Real.log_nonneg (by linarith only [abs_nonneg (x v c₀ u y)])
  rcases (layer_mono π.le).eq_or_lt with he | hab
  · have he' : a = b := by
      have h₁ := π.le.1
      have h₂ := π.le.2
      unfold layer at he
      exact Prod.ext (by omega) (by omega)
    subst b
    have hm : diam v u π ≤ 0 := by
      apply diam_le v c₀ u
      intro i hi j hj
      obtain ⟨l,r,_⟩ := hi
      obtain ⟨l',r',_⟩ := hj
      rw [le_antisymm r.le l.le,le_antisymm r'.le l'.le,sub_self,abs_zero]
    have he₀ : π.centeredArrival ω (Shape.slope μ p) (price μ p) = 0 := by
      rw [π.eq_nil]
      simp [Path.centeredArrival]
    rw [he₀,zero_div]
    exact sub_nonneg.mpr ((mul_nonpos_of_nonneg_of_nonpos hd.le hm).trans (mul_nonneg hX hlog))
  have hh : 0 < ((layer b-layer a:ℤ):ℝ) := Int.cast_pos.mpr (sub_pos.mpr hab)
  have hs' : 0 < (s:ℝ) := Int.cast_pos.mpr hs
  have hle : ((layer b-layer a:ℤ):ℝ) ≤ s := by
    exact_mod_cast (show layer b-layer a ≤ s by omega)
  have hl := Real.rpow_le_one (by positivity : 0 ≤ ((layer b-layer a:ℤ):ℝ)/s)
    ((div_le_one hs').mpr hle) hθ.le
  have hr := Real.one_le_rpow ((one_le_div hh).mpr hle) hθ.le
  exact (hu π ha hb hab y hy).trans (sub_le_sub
    (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hX hl) hlog)
    (mul_le_mul_of_nonneg_right (le_mul_of_one_le_right hd.le hr) (diam_nonneg ..)))

/-- The short-scale estimate, normalized at the long height. Either endpoint
may serve as reference point. No time is counted outside the slice. -/
def Changed (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) {T s : ℤ}
    (hT : 0 < T) (hs : 0 < s) (s₀ : ℤ) (c₀ C d X γ : ℝ) (ω : Site → ℝ) : Prop :=
  ∀ {a b : Site} (π : Path a b), s₀ ≤ layer a → layer b ≤ s₀+s →
    ∀ y : Site, y = a ∨ y = b →
    let v := fraction (ρ μ p)
    let W := (width μ p hT:ℝ)
    let u := (width μ p hs:ℝ)
    let A := costScale μ p hT
    let F := costScale μ p hs
    let N := (T:ℝ)/s
    π.centeredArrival ω (Shape.slope μ p) (price μ p) / A ≤
      C*(F/A)*(X+1+Real.log N+|Real.log γ|)^2 -
        d*(F*W/(A*u))*diam v W π + γ*|x v c₀ W y|

theorem change_height (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    {η c C : ℝ} (hη : 0 < η) (hC : 1 ≤ C) (hst : s ≤ T)
    (hscale : Bounds (costScale μ p hT) (width μ p hT)
      (costScale μ p hs) (width μ p hs) ((T:ℝ)/s) η c C)
    (hu : Upper μ p hs s₀ c₀ θ d X ω) (hθ : 0 < θ) (hd : 0 < d) (hX : 1 ≤ X)
    {γ : ℝ} (hγ : γ ∈ Ioc (0:ℝ) 1) :
    Changed μ p hT hs s₀ c₀ (2+C^2) d X γ ω := by
  intro a b π ha hb y hy v W u A F N
  have hA : 0 < A := costScale_pos hμ hp hT
  have hF : 0 < F := costScale_pos hμ hp hs
  have hW : 0 < W := Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)
  have hu' : 0 < u := Nat.cast_pos.mpr (widthAt_pos hμ hp le_rfl)
  have hN : 1 ≤ N := (one_le_div (Int.cast_pos.mpr hs)).mpr (Int.cast_le.mpr hst)
  have hFC : F/A ≤ C :=
    ((le_max_left ..).trans hscale.high).trans (mul_le_of_le_one_right
      (zero_le_one.trans hC) (Real.rpow_le_one_of_one_le_of_nonpos hN (neg_nonpos.mpr hη.le)))
  have hx : |x v c₀ u y| = W/u * |x v c₀ W y| := by
    rw [← abs_of_pos (div_pos hW hu'),← abs_mul]
    congr 1
    unfold x
    field_simp
  have hl := log_change hN (div_pos hW hu').le hscale.width
    (div_pos hF hA) hFC hC hX hγ (abs_nonneg (x v c₀ W y))
  let e := π.centeredArrival ω (Shape.slope μ p) (price μ p)
  have h : e/F ≤ X*Real.log (2+|x v c₀ u y|) - d*diam v u π :=
    upper_log hu hθ hd (zero_le_one.trans hX) π ha hb y hy
  rw [hx,diam_change v hW hu' π] at h
  have hm := mul_le_mul_of_nonneg_left h (div_pos hF hA).le
  rw [show F/A*(e/F) = e/A by field_simp,
    mul_sub,show F/A*(d*(W/u*diam v W π)) = d*(F*W/(A*u))*diam v W π by field_simp] at hm
  exact hm.trans (by linarith only [hl])

end LPP.RewardScale
