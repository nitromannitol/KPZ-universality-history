module

public import LPP.Layer.Basic
public import LPP.Contact.Basic
public import LPP.Directional.BracketContacts
public import LPP.Directional.EntranceBasic
public import LPP.Profile.Basic
public import LPP.LowerTail.Scales
import Mathlib.Tactic.Ring

/-! # Stationary increments in a moving frame, p. 89 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Layer
open Stationary Directional LowerTail

/-- The four comparisons from (7.4) used to control increments. The
additional upper bound on the comparison width is unnecessary here. -/
structure ComparableScales (μ : Measure ℝ) [IsProbabilityMeasure μ] (p p' : ℝ)
    {T U : ℤ} (hT : 0 < T) (hU : 0 < U) (L : ℝ) : Prop where
  le : U ≤ T
  height : (T:ℝ)/U ≤ L
  width : (LowerTail.width μ p hT:ℝ)/LowerTail.width μ p' hU ≤ L
  cost : costScale μ p' hU / costScale μ p hT ≤ L
  velocity : |fraction (Contact.ρ μ p') - fraction (Contact.ρ μ p)| * (T:ℝ) /
    LowerTail.width μ p hT ≤ L

/-- The centered stationary height for the comparison field, in units
of the original cost scale A. Heights and weights use reversed sites. -/
def Z (μ : Measure ℝ) [IsProbabilityMeasure μ] (p' A : ℝ) (a : Site) (s : State) : ℝ :=
  (Profile.H (layer a) s a.1 - Shape.slope μ p' * a.1 - Shape.price μ p' * layer a)/A

/-- Distance in the rescaled space-time coordinates of (7.5). -/
def delta (v c W : ℝ) (T : ℤ) (a z : Site) : ℝ :=
  |(layer z:ℝ) - layer a|/T + |x v c W z - x v c W a|

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p' L : ℝ}
    {T U : ℤ} {hT : 0 < T} {hU : 0 < U}

theorem ComparableScales.one_le (h : ComparableScales μ p p' hT hU L) : 1 ≤ L :=
  ((one_le_div (Int.cast_pos.mpr hU)).mpr (Int.cast_le.mpr h.le)).trans h.height

@[fun_prop] theorem measurable_Z (μ : Measure ℝ) [IsProbabilityMeasure μ] (p A : ℝ) (a : Site) :
    Measurable (Z μ p A a) := by
  unfold Z
  fun_prop

theorem Z_sub (μ : Measure ℝ) [IsProbabilityMeasure μ] (p A : ℝ) (a z : Site) (s : State) :
    Z μ p A z s - Z μ p A a s =
      centered p (Shape.price μ p) (-z) (-a) s / A := by
  unfold Z
  rw [← sub_div]
  have he := Profile.H_sub_H (layer z) (layer a) z.1 a.1 s
  rw [site_layer,site_layer] at he
  simp only [Shape.slope,centered,Prod.fst_sub,Prod.snd_sub,Prod.fst_neg,Prod.snd_neg,
    layer,Int.cast_add,Int.cast_sub,Int.cast_neg]
  simp only [layer] at he
  rw [← he]
  ring

theorem delta_comm (v c W : ℝ) (T : ℤ) (a z : Site) :
    delta v c W T a z = delta v c W T z a := by
  unfold delta
  rw [abs_sub_comm,abs_sub_comm (x v c W z)]

end LPP.Layer
