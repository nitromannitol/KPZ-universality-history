module

public import LPP.Priced.OscillationBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Enclosing all maximizing middle stations in a fixed window, p. 94 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer BlockDensity

variable {s m t i j : ℤ} {A R L M U e θ X v c W d q : ℝ} {ω : ArrayEnv}

/-- Max-plus composition of the kernel at an intermediate cut. -/
theorem K_middle (ω : ArrayEnv) (d q : ℝ) (hs : s ≤ m) (ht : m ≤ t)
    (h : site i s ≤ site j t) :
    ∃ y : ℤ, ∃ h₁ : site i s ≤ site y m, ∃ h₂ : site y m ≤ site j t,
      K ω d q h = K ω d q h₁ + K ω d q h₂ := by
  obtain ⟨π,hπ⟩ := exists_geodesic ω h
  obtain ⟨l,r,he⟩ := visits_station (r := m) π
    (by rw [layer_site]; exact hs) (by rw [layer_site]; exact ht)
  refine ⟨station π m,l.le,r.le,le_antisymm ?_ (K_superadditive ..)⟩
  conv_lhs => rw [K_eq_geodesic_score ω d q h hπ,he,Path.centeredArrival_append]
  exact add_le_add (centeredArrival_le_K ..) (centeredArrival_le_K ..)

/-- Communication for a single pair of cuts. -/
def Linked (s t : ℤ) (v c W L : ℝ) : Prop :=
  ∀ i j : ℤ, |x v c W (site i s)| ≤ L → |x v c W (site j t)| ≤ L → site i s ≤ site j t

namespace HalfBounds

variable (hl : HalfBounds s m v c W d q A R L M U e θ X ω)
    (hr : HalfBounds m t v c W d q A R L M U e θ X ω)
include hl hr

/-- The central route gives a common lower bound. The two upper bounds
then exclude every maximizing station outside the larger window. -/
theorem middle (hA : 0 < A) (hW : 1 ≤ W) (hR : 1 ≤ R) (hL : R ≤ L)
    (he : 0 < e) (hb : R+(2*U+2*M)/e ≤ L)
    (hs : s ≤ m) (ht : m ≤ t)
    (hsl : Linked s m v c W L) (htr : Linked m t v c W L)
    (hi : |x v c W (site i s)| ≤ R) (hj : |x v c W (site j t)| ≤ R)
    (h : site i s ≤ site j t) :
    ∃ y : ℤ, |x v c W (site y m)| ≤ L ∧ ∃ h₁ : site i s ≤ site y m,
      ∃ h₂ : site y m ≤ site j t, K ω d q h = K ω d q h₁ + K ω d q h₂ := by
  obtain ⟨z,hz,hx⟩ := exists_center v c hW m
  have hx' : |x v c W (site z.1 m)| ≤ R := by
    rw [← hz,site_layer]
    exact hx.trans hR
  have ha := hsl i _ (hi.trans hL) (hx'.trans hL)
  have hb' := htr _ j (hx'.trans hL) (hj.trans hL)
  have hlo : -M + -M ≤ K ω d q h / A := by
    refine (add_le_add (hl.lower i _ hi hx' ha) (hr.lower _ j hx' hj hb')).trans ?_
    rw [← add_div]
    exact div_le_div_of_nonneg_right (K_superadditive ..) hA.le
  obtain ⟨y,h₁,h₂,hk⟩ := K_middle ω d q hs ht h
  refine ⟨y,?_,h₁,h₂,hk⟩
  rw [hk,add_div] at hlo
  have h₃ := hl.upper i y (.inl hi) h₁
  have h₄ := hr.upper y j (.inr hj) h₂
  have hd : |x v c W (site i s) - x v c W (site y m)| ≤ (2*U+2*M)/e := by
    rw [le_div_iff₀' he]
    linarith only [hlo,h₃,h₄,mul_nonneg he.le
      (abs_nonneg (x v c W (site y m) - x v c W (site j t)))]
  have hy := abs_sub_abs_le_abs_sub (x v c W (site y m)) (x v c W (site i s))
  rw [abs_sub_comm (x v c W (site y m))] at hy
  linarith only [hy,hi,hd,hb]


/-- Test a second pair at the maximizing station of the first pair. -/
theorem compare (hA : 0 < A) (hW : 1 ≤ W) (hR : 1 ≤ R) (hL : R ≤ L)
    (he : 0 < e) (hb : R+(2*U+2*M)/e ≤ L)
    (hs : s ≤ m) (ht : m ≤ t)
    (hsl : Linked s m v c W L) (htr : Linked m t v c W L)
    (hX : 0 ≤ X) (hθ : 0 ≤ θ) {i' j' : ℤ}
    (hi : |x v c W (site i s)| ≤ R) (hj : |x v c W (site j t)| ≤ R)
    (hi' : |x v c W (site i' s)| ≤ R) (hj' : |x v c W (site j' t)| ≤ R)
    {ν : ℝ} (hoi : |x v c W (site i s) - x v c W (site i' s)| ≤ 2*ν)
    (hoj : |x v c W (site j t) - x v c W (site j' t)| ≤ 2*ν)
    (h : site i s ≤ site j t) (h' : site i' s ≤ site j' t) :
    K ω d q h/A - K ω d q h'/A ≤ 2*X*(2*ν)^θ := by
  obtain ⟨y,hy,h₁,h₂,hk⟩ := hl.middle hr hA hW hR hL he hb hs ht hsl htr hi hj h
  have h₁' := hsl i' y (hi'.trans hL) hy
  have h₂' := htr y j' hy (hj'.trans hL)
  have hd (a b u : ℤ) : |x v c W (site a u) - x v c W (site b u)| = |(a:ℝ)-b|/W := by
    have hw := zero_lt_one.trans_le hW
    simp only [x,layer_site,← sub_div,sub_sub_sub_cancel_right,abs_div,abs_of_pos hw]
    rfl
  rw [hd] at hoi hoj
  have hh (a b : ℤ) (hs : |(a:ℝ)-b|/W ≤ 2*ν) :
      X*(|(a:ℝ)-b|/W)^θ ≤ X*(2*ν)^θ :=
    mul_le_mul_of_nonneg_left (Real.rpow_le_rpow
      (div_nonneg (abs_nonneg _) (zero_le_one.trans hW)) hs hθ) hX
  have h₃ := hl.spatial i y i' y (hi.trans hL) hy (hi'.trans hL) hy h₁ h₁'
  have h₄ := hr.spatial y j y j' hy (hj.trans hL) hy (hj'.trans hL) h₂ h₂'
  simp only [sub_self,abs_zero,zero_add,add_zero] at h₃ h₄
  have hk' := div_le_div_of_nonneg_right (K_superadditive ω d q h₁' h₂') hA.le
  rw [add_div] at hk'
  rw [hk,add_div]
  linarith only [(abs_le.mp (h₃.trans (hh i i' hoi))).2,
    (abs_le.mp (h₄.trans (hh j j' hoj))).2,hk']

end HalfBounds
end LPP.Priced
