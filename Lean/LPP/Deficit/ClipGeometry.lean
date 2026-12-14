module

public import LPP.Deficit.ClipBasic
public import LPP.Layer.Fixed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Comparing a small window with a single pair, pp. 97–98 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Deficit
open Layer Shape LowerTail Directional Contact

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ}
    {s T i j : ℤ} {hT : 0 < T} {v c W y ε R a₀ X θ : ℝ} {I J : Finset ℤ}
    {ω : Site → ℝ}

theorem close_displacement (hW : 0 < W) (hy : |y|+2 ≤ R)
    (hi : |x v c W (site i s)| ≤ 1) (hj : |x v c W (site j (s+T))-y| ≤ 1) :
    |(((site j (s+T)).1:ℝ)-(site i s).1)-v*T| ≤ R*W := by
  have he : x v c W (site j (s+T)) - x v c W (site i s) =
      ((((site j (s+T)).1:ℝ)-(site i s).1)-v*T)/W := by
    simp only [x,layer_site,Int.cast_add]
    ring
  rw [← div_le_iff₀ hW,← abs_of_pos hW,← abs_div,← he,abs_le]
  have h₁ := abs_le.mp hi
  have h₂ := abs_le.mp hj
  constructor <;> linarith only [h₁,h₂,hy,le_abs_self y,neg_le_abs y]

theorem close_station (hW : 0 < W)
    (hi : |x v c W (site i s)-y| ≤ ε) (hj : |x v c W (site j s)-y| ≤ ε) :
    |((site i s).1:ℝ)-(site j s).1|/W ≤ 2*ε := by
  have he : x v c W (site i s)-x v c W (site j s) =
      (((site i s).1:ℝ)-(site j s).1)/W := by
    simp only [x,layer_site]
    ring
  rw [← abs_of_pos hW,← abs_div,← he,abs_le]
  constructor <;> linarith only [abs_le.mp hi,abs_le.mp hj]

/-- One estimate covers both the clipping loss and the oscillation loss. -/
theorem clip_error {Y : ℝ} (ha : 0 < a₀) (hx : 1 ≤ X) (hε : 0 < ε)
    (hy : -X ≤ Y) :
    max (-a₀) (Y+X*(4*ε)^θ) ≤ Y+(1/a₀+(4*ε)^θ)*X^4 := by
  have hh : X ≤ X^4 := le_self_pow₀ hx (by decide)
  have hh' : X^2 ≤ X^4 := pow_le_pow_right₀ hx (by decide)
  have ha' : X - a₀ ≤ 1/a₀*X^4 := by
    rw [one_div,inv_mul_eq_div,le_div_iff₀ ha]
    linarith only [sq_nonneg (X-a₀),sq_nonneg a₀,hh',show (0:ℝ) ≤ X^4 by positivity]
  have hp : 0 < (4*ε)^θ := by positivity
  rw [add_mul]
  refine max_le ?_ ?_
  · linarith only [hy,ha',show (0:ℝ) ≤ (4*ε)^θ*X^4 by positivity]
  · linarith only [mul_le_mul_of_nonneg_right hh hp.le,
      show (0:ℝ) ≤ 1/a₀*X^4 by positivity]

theorem clip_comparison (hW : 0 < (width μ p hT:ℝ)) (hA : 0 < costScale μ p hT)
    (hy : |y|+2 ≤ R) (ha : 0 < a₀) (hε : ε ∈ Ioc (0:ℝ) 1) (hθ : 0 < θ) (hx : 1 ≤ X)
    (hi : ∀ i ∈ I, |x (fraction (ρ μ p)) c (width μ p hT) (site i s)| ≤ ε)
    (hj : ∀ j ∈ J, |x (fraction (ρ μ p)) c (width μ p hT) (site j (s+T))-y| ≤ ε)
    (hu : UniformPairs μ p hT s c R θ X ω) (hi₀ : i ∈ I) (hj₀ : j ∈ J)
    (h : site i s ≤ site j (s+T)) :
    clip s (s+T) (Shape.slope μ p) (price μ p) (costScale μ p hT) a₀ I J ω ≤
      K ω (Shape.slope μ p) (price μ p) h / costScale μ p hT +
        (1/a₀+(4*ε)^θ)*X^4 := by
  let v := fraction (ρ μ p)
  let W := (width μ p hT:ℝ)
  have hr : 1 ≤ R := by linarith only [hy,abs_nonneg y]
  have hl (i : ℤ) (hi' : i ∈ I) : inWindow v c W R s T (site i s) :=
    ⟨(layer_site ..).ge,by rw [layer_site]; omega,(hi i hi').trans (hε.2.trans hr)⟩
  have hu' (j : ℤ) (hj' : j ∈ J) : inWindow v c W R s T (site j (s+T)) := by
    refine ⟨by rw [layer_site]; omega,(layer_site ..).le,?_⟩
    have hb := (abs_sub_abs_le_abs_sub _ _).trans ((hj j hj').trans hε.2)
    change |x (fraction (ρ μ p)) c (width μ p hT) (site j (s+T))| ≤ R
    linarith only [hb,hy]

  have ht (k l : ℤ) : (T:ℝ)/R ≤ (layer (site l (s+T)):ℝ)-layer (site k s) := by
    rw [layer_site,layer_site,Int.cast_add,add_sub_cancel_left]
    exact div_le_self (by positivity) hr
  refine le_trans ?_ (clip_error ha hx hε.1 ?_)
  · refine clip_le.mpr ⟨le_max_left ..,?_⟩
    intro k hk l hℓ h'
    refine le_trans ?_ (le_max_right ..)
    have hg := hu.spatial _ _ _ _ (hl k hk) (hu' l hℓ) (hl i hi₀) (hu' j hj₀)
      (by simp) (by simp) (ht k l) h' h
    have hg' := (le_abs_self _).trans hg
    rw [add_comm _ (X*(4*ε)^θ),← sub_le_iff_le_add,← sub_div,div_le_iff₀ hA,mul_right_comm X]
    refine hg'.trans (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow (by positivity) ?_ hθ.le) (mul_nonneg (zero_le_one.trans hx) hA.le))
    rw [add_div]
    have h₁ := close_station (v:=v) (c:=c) (s:=s) (i:=k) (j:=i) (ε:=ε) (y:=0) hW (by rw [sub_zero]; exact hi k hk)
      (by rw [sub_zero]; exact hi i hi₀)
    have h₂ := close_station hW (hj l hℓ) (hj j hj₀)
    linarith only [h₁,h₂]
  · rw [le_div_iff₀ hA,neg_mul]
    exact (abs_le.mp (hu.score _ _ (hl i hi₀) (hu' j hj₀) (ht i j) h)).1

end LPP.Deficit
