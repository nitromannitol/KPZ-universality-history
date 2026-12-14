module

public import LPP.Priced.Uniform
public import LPP.Layer.UniformReferenceTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The middle cut and its two counted half-intervals, pp. 91–93 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer Shape LowerTail Directional Contact

/-- The cut nearest the midpoint, with half-integer ties rounded down. -/
def midpoint (s t : ℤ) : ℤ := (s+t)/2

variable {s₀ T s t : ℤ} {k : ℕ} {R v c W : ℝ} {D : Prices}

theorem midpoint_bounds (h : s ≤ t) : s ≤ midpoint s t ∧ midpoint s t ≤ t := by
  unfold midpoint
  omega

theorem midpoint_halves (h : 2*(k:ℤ) ≤ t-s) :
    (k:ℤ) ≤ midpoint s t-s ∧ (k:ℤ) ≤ t-midpoint s t := by
  unfold midpoint
  omega

theorem midpoint_gap (h : 2 ≤ t-s) (hg : (T:ℝ)/R ≤ (t:ℝ)-s) :
    (T:ℝ)/(3*R) ≤ (midpoint s t:ℝ)-s ∧ (T:ℝ)/(3*R) ≤ (t:ℝ)-midpoint s t := by
  have h₁ : (t:ℝ)-s ≤ 3*((midpoint s t:ℝ)-s) := by
    exact_mod_cast (show t-s ≤ 3*(midpoint s t-s) by unfold midpoint; omega)
  have h₂ : (t:ℝ)-s ≤ 3*((t:ℝ)-midpoint s t) := by
    exact_mod_cast (show t-s ≤ 3*(t-midpoint s t) by unfold midpoint; omega)
  rw [mul_comm (3:ℝ),← div_div]
  exact ⟨(div_le_iff₀' (by norm_num : (0:ℝ) < 3)).mpr (hg.trans h₁),
    (div_le_iff₀' (by norm_num : (0:ℝ) < 3)).mpr (hg.trans h₂)⟩

theorem midpoint_long (hR : 0 < R) (hsize : 2*(k:ℝ)*R ≤ T)
    (hg : (T:ℝ)/R ≤ (t:ℝ)-s) :
    (k:ℤ) ≤ midpoint s t-s ∧ (k:ℤ) ≤ t-midpoint s t := by
  apply midpoint_halves
  exact_mod_cast ((le_div_iff₀ hR).mpr hsize).trans hg

theorem Prices.InWindow.layers (h : D.InWindow v c W R s₀ T s t) :
    s₀ ≤ s ∧ s ≤ s₀+T ∧ s₀ ≤ t ∧ t ≤ s₀+T := by
  obtain ⟨i,hi⟩ := D.input_ne
  obtain ⟨j,hj⟩ := D.output_ne
  have ha := h.1 i hi
  have hb := h.2 j hj
  simpa only [layer_site] using And.intro ha.1 (And.intro ha.2.1 (And.intro hb.1 hb.2.1))

theorem Prices.InWindow.middle (h : D.InWindow v c W R s₀ T s t)
    (hw : 1 ≤ W) (hst : s ≤ t) :
    ∃ z : Site, layer z = midpoint s t ∧ inWindow v c W 1 s₀ T z := by
  obtain ⟨z,hz,hx⟩ := exists_center v c hw (midpoint s t)
  obtain ⟨hs,_,_,ht⟩ := h.layers
  obtain ⟨hu,hv⟩ := midpoint_bounds hst
  exact ⟨z,hz,hz.symm ▸ hs.trans hu,hz.symm ▸ hv.trans ht,hx⟩

theorem Prices.InWindow.mono (h : D.InWindow v c W R s₀ T s t) {R' : ℝ} (hr : R ≤ R') :
    D.InWindow v c W R' s₀ T s t :=
  ⟨fun i hi => (h.1 i hi).mono hr,fun j hj => (h.2 j hj).mono hr⟩

end LPP.Priced
