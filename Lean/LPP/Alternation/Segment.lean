module

public import LPP.Alternation.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # A Hölder bound on the diameter of each segment of a near optimizer -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Alternation
open Layer Shape Directional LowerTail Contact BlockDensity

private theorem diameter_bound {X h T d D θ e L R y : ℝ}
    (hX : 0 ≤ X) (hh : 0 < h) (ht : h ≤ T) (hd : 0 < d) (hθ : 0 < θ)
    (hy : |y| ≤ R) (he : -D ≤ e)
    (h₁ : e ≤ X*(h/T)^θ*Real.log (2+|y|) - d*(T/h)^θ*L) :
    L ≤ (X*(1+R)+D)/d * (h/T)^θ := by
  have hT := hh.trans_le ht
  have hm := Real.rpow_le_one (div_nonneg hh.le hT.le)
    ((div_le_one hT).mpr ht) hθ.le
  have hlog : Real.log (2+|y|) ≤ 1+R := by
    linarith only [hy,Real.log_le_sub_one_of_pos (by positivity : 0 < 2+|y|)]
  have h₂ := mul_le_mul (mul_le_of_le_one_right hX hm) hlog
    (Real.log_nonneg (by linarith only [abs_nonneg y])) hX
  have ha : (T/h)^θ = ((h/T)^θ)⁻¹ := by rw [← Real.inv_rpow (by positivity),inv_div]
  have hb : 0 < (h/T)^θ := by positivity
  rw [ha,← div_eq_mul_inv,mul_comm _ L,← mul_div_assoc] at h₁
  have h₃ : L*d/(h/T)^θ ≤ X*(1+R)+D := by linarith only [he,h₁,h₂]
  rw [div_le_iff₀ hb] at h₃
  rw [div_mul_eq_mul_div,le_div_iff₀ hd]
  exact h₃

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p X d Y ξ c θ R : ℝ}
    {T : ℤ} {hT : 0 < T} {ω : ArrayEnv} {a b : Site} {π : Path a b}

/-- Fixed window from the coarse diameter bound applied to the whole path. -/
def reach (R X Y d : ℝ) : ℝ := R+(X*(1+R)+max Y (Y+4))/d

/-- The upper bounds on both complementary segments are evaluated
at the two outer endpoints. -/
def modulus (R X Y d : ℝ) : ℝ :=
  (X*(1+reach R X Y d)+(Y+4+2*X*(1+R)))/d

theorem segment_diameter (hθ : 0 < θ) (hd : 0 < d)
    (hX : 0 ≤ X) (hu : Upper μ p hT 0 c θ d X ω)
    (ha : layer a = 0) (hb : layer b = T)
    (hax : |x (fraction (ρ μ p)) c (width μ p hT) a| ≤ R)
    (hbx : |x (fraction (ρ μ p)) c (width μ p hT) b| ≤ R)
    (h : -(Y+4) ≤ π.centeredArrival ω (Shape.slope μ p) (price μ p) / costScale μ p hT)
    {i j : Site} {l : Path a i} {m : Path i j} {r : Path j b}
    (he : π = l.append (m.append r)) (hij : layer i < layer j)
    (hi : |x (fraction (ρ μ p)) c (width μ p hT) i| ≤ reach R X Y d) :
    diam (fraction (ρ μ p)) (width μ p hT) m ≤
      modulus R X Y d * (((layer j-layer i:ℤ):ℝ)/T)^θ := by
  have hl := layer_mono l.le
  have hr := layer_mono r.le
  have hm := hu m (by omega) (by omega) hij i (.inl rfl)
  have hl' := hu.coarse hθ hd hX l ha.ge (by omega) a (.inl rfl)
  have hr' := hu.coarse hθ hd hX r (by omega) (by omega) b (.inr rfl)
  rw [he,Path.centeredArrival_append,Path.centeredArrival_append,add_div,add_div] at h
  unfold modulus
  refine diameter_bound hX (Int.cast_pos.mpr (sub_pos.mpr hij))
    (Int.cast_le.mpr (by omega)) hd hθ hi ?_ hm
  let v := fraction (ρ μ p)
  let W : ℝ := width μ p hT
  linarith only [h,hl',hr',mul_nonneg hd.le (diam_nonneg v W l),
    mul_nonneg hd.le (diam_nonneg v W r),mul_le_mul_of_nonneg_left hax hX,
    mul_le_mul_of_nonneg_left hbx hX]

end LPP.Alternation
