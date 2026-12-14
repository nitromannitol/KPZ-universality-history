module

public import LPP.Layer.Kernel
public import LPP.Layer.Station
public import LPP.Layer.UpperVariable
public import LPP.Layer.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A reference path for all pairs of cuts, p. 91 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Shape LowerTail Directional

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p c θ d R X : ℝ}
    {s T : ℤ} {hT : 0 < T} {a b u : Site} {ω : Site → ℝ}

/-- The coarser form of (7.1) obtained by dropping the time powers.
It applies also to an empty initial or terminal segment. -/
theorem Upper.coarse (hu : Upper μ p hT s c θ d X ω)
    (hθ : 0 < θ) (hd : 0 < d) (hX : 0 ≤ X)
    (π : Path a b) (hs : s ≤ layer a) (ht : layer b ≤ s+T)
    (y : Site) (hy : y = a ∨ y = b) :
    let v := fraction (Contact.ρ μ p)
    let W := (width μ p hT:ℝ)
    π.centeredArrival ω (Shape.slope μ p) (price μ p) / costScale μ p hT ≤
      X*(1+|x v c W y|) - d*diam v W π := by
  intro v W
  rcases (layer_mono π.le).eq_or_lt with he | hab
  · have he' : a = b := by
      have h₁ := π.le.1
      have h₂ := π.le.2
      unfold layer at he
      exact Prod.ext (by omega) (by omega)
    subst b
    have hm : diam v W π ≤ 0 := by
      apply diam_le v c W
      intro i hi j hj
      obtain ⟨l,r,_⟩ := hi
      obtain ⟨l',r',_⟩ := hj
      rw [le_antisymm r.le l.le,le_antisymm r'.le l'.le,sub_self,abs_zero]
    have he₀ : π.centeredArrival ω (Shape.slope μ p) (price μ p) = 0 := by
      rw [π.eq_nil]
      simp [Path.centeredArrival]
    rw [he₀,zero_div]
    exact sub_nonneg.mpr ((mul_nonpos_of_nonneg_of_nonpos hd.le hm).trans (by positivity))
  have hh : 0 < ((layer b-layer a:ℤ):ℝ) := Int.cast_pos.mpr (sub_pos.mpr hab)
  have hT' : 0 < (T:ℝ) := Int.cast_pos.mpr hT
  have hle : ((layer b-layer a:ℤ):ℝ) ≤ T := by
    exact_mod_cast (show layer b-layer a ≤ T by omega)
  have hl := Real.rpow_le_one (by positivity : 0 ≤ ((layer b-layer a:ℤ):ℝ)/T)
    ((div_le_one hT').mpr hle) hθ.le
  have hr := Real.one_le_rpow ((one_le_div hh).mpr hle) hθ.le
  refine (hu π hs ht hab y hy).trans (sub_le_sub ?_ ?_)
  · have hm : Real.log (2+|x v c W y|) ≤ 1 + |x v c W y| := by
      linarith only [Real.log_le_sub_one_of_pos (by positivity : 0 < 2+|x v c W y|)]
    exact mul_le_mul (mul_le_of_le_one_right hX hl) hm
      (Real.log_nonneg (by linarith only [abs_nonneg (x v c W y)])) hX
  · exact mul_le_mul_of_nonneg_right (le_mul_of_one_le_right hd.le hr) (diam_nonneg ..)

/-- A high-scoring pair of sites at every pair of time cuts. -/
def CrossCuts (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    {T : ℤ} (hT : 0 < T) (s : ℤ) (c R F : ℝ) (ω : Site → ℝ) : Prop :=
  ∀ r t : ℤ, s ≤ r → r ≤ t → t ≤ s+T →
    ∃ a b : Site,
      inWindow (fraction (Contact.ρ μ p)) c (width μ p hT) R s T a ∧
      inWindow (fraction (Contact.ρ μ p)) c (width μ p hT) R s T b ∧
      layer a = r ∧ layer b = t ∧ ∃ h : a ≤ b,
        -F*costScale μ p hT ≤ K ω (Shape.slope μ p) (price μ p) h

end LPP.Layer
