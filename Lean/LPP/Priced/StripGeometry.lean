module

public import LPP.Priced.StripDensity
public import LPP.Priced.FarMiddle
import Mathlib.Tactic.Linarith

/-! # Geometry of the integer strips at the middle layer -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.Priced
open Layer BlockDensity

/-- The half-open strip l ≤ x < l+1 on the middle cut. -/
def strip (v c W : ℝ) (m l : ℤ) : Finset ℤ :=
  Finset.Ico ⌈v*m+c+(l:ℝ)*W⌉ ⌈v*m+c+((l:ℝ)+1)*W⌉

def stripRadius (R : ℝ) (l : ℤ) : ℝ := 3*R*(1+|(l:ℝ)|)

variable {v c W R d q A : ℝ} {s₀ T s t m l y : ℤ} {D : Prices}

theorem mem_strip (hW : 0 < W) :
    y ∈ strip v c W m l ↔ x v c W (site y m) ∈ Ico (l:ℝ) (l+1) := by
  simp only [strip,Finset.mem_Ico,Int.ceil_le,Int.lt_ceil,x,layer_site,
    show (site y m).1 = y from rfl,mem_Ico,le_div_iff₀ hW,div_lt_iff₀ hW]
  constructor <;> rintro ⟨h,h'⟩ <;> constructor <;> linarith only [h,h']

theorem strip_abs (hW : 0 < W) (hy : y ∈ strip v c W m l) :
    |x v c W (site y m) - l| ≤ 1 := by
  obtain ⟨h,h'⟩ := (mem_strip hW).mp hy
  rw [abs_of_nonneg (sub_nonneg.mpr h)]
  linarith only [h']

theorem strip_cover (v c : ℝ) (hW : 0 < W) (m y : ℤ) : ∃ l, y ∈ strip v c W m l := by
  let a := x v c W (site y m)
  exact ⟨⌊a⌋,(mem_strip hW).mpr ⟨Int.floor_le a,Int.lt_floor_add_one a⟩⟩

theorem stripRadius_bounds (hR : 2 ≤ R) (l : ℤ) :
    3*R ≤ stripRadius R l ∧ 1+|(l:ℝ)| ≤ stripRadius R l := by
  have hr : 1 ≤ 3*R := by linarith
  exact ⟨le_mul_of_one_le_right (zero_le_one.trans hr) (le_add_of_nonneg_right (abs_nonneg _)),
    le_mul_of_one_le_left (by positivity) hr⟩

theorem Prices.InWindow.strip (hw : D.InWindow v c W R s₀ T s t)
    (hR : 2 ≤ R) (hW : 0 < W) (hs : s ≤ m) (ht : m ≤ t)
    (h : (D.eligible s m t (strip v c W m l)).Nonempty) (d q : ℝ) (ξ : ArrayEnv) :
    (toLeft d q ξ h).InWindow v c W (stripRadius R l) s₀ T s m ∧
    (toRight d q ξ h).InWindow v c W (stripRadius R l) s₀ T m t := by
  obtain ⟨hl,hu⟩ := stripRadius_bounds hR l
  have hw' := hw.mono (show R ≤ stripRadius R l by linarith)
  have hm : ∀ y ∈ D.eligible s m t (LPP.Priced.strip v c W m l),
      inWindow v c W (stripRadius R l) s₀ T (site y m) := by
    intro y hy
    have hy' := strip_abs hW (mem_eligible.mp hy).1
    have ha := abs_sub_abs_le_abs_sub (x v c W (site y m)) (l:ℝ)
    refine ⟨by rw [layer_site]; exact hw.layers.1.trans hs,
      by rw [layer_site]; exact ht.trans hw.layers.2.2.2,?_⟩
    linarith only [ha,hy',hu]
  exact ⟨⟨hw'.1,hm⟩,⟨hm,hw'.2⟩⟩

end LPP.Priced
