module

public import LPP.Layer.UniformAnchor
public import LPP.Layer.PrescribedGeometry
public import LPP.Slab.StackBasic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A common stack of rows and its horizontal sections, p. 92 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LowScore
open Layer Shape LowerTail Directional Slab

variable {R v c W ε ρ G : ℝ} {T H s t u : ℤ} {q N : ℕ}

/-- The same first row works simultaneously at every input station on
the cut s and every output station on t. -/
theorem common_rows (hW : 1 ≤ W) (hR : 1 ≤ R) (hT : 0 < T)
    (hε : 0 < ε) (hv : 2*ε ≤ 1-v)
    (hw : 2*R*W ≤ ε/2*((T:ℝ)/R))
    (ht : (T:ℝ)/R ≤ (t:ℝ)-s) (hq : (q:ℝ)*H ≤ ε*((T:ℝ)/R)) (c : ℝ) :
    ∃ u : ℤ, (∀ a : Site, layer a = s → |x v c W a| ≤ R → a.2 < u) ∧
      ∀ b : Site, layer b = t → |x v c W b| ≤ R → u+(q:ℤ)*H ≤ b.2 := by
  let d := (1-v)*s-c+R*W
  have hw' := zero_lt_one.trans_le hW
  have hr := zero_lt_one.trans_le hR
  have hm := one_le_mul_of_one_le_of_one_le hR hW
  refine ⟨⌊d⌋+1,?_,?_⟩
  · intro a ha hx
    rw [x,ha,abs_div,abs_of_pos hw',div_le_iff₀ hw'] at hx
    have he : (a.1:ℝ)+a.2 = s := by exact_mod_cast ha
    exact Int.lt_add_one_of_le (Int.le_floor.mpr (by
      unfold d
      linarith only [he,(abs_le.mp hx).1]))
  · intro b hb hx
    rw [x,hb,abs_div,abs_of_pos hw',div_le_iff₀ hw'] at hx
    have he : (b.1:ℝ)+b.2 = t := by exact_mod_cast hb
    have hl := mul_le_mul hv ht (div_pos (Int.cast_pos.mpr hT) hr).le
      ((by positivity : 0 ≤ 2*ε).trans hv)
    have hf := Int.floor_le d
    unfold d at hf
    have hh : (⌊d⌋:ℝ)+1+(q:ℝ)*H ≤ b.2 := by
      unfold d
      linarith only [he,(abs_le.mp hx).2,hl,hw,hq,hm,hf]
    exact_mod_cast hh

/-- The central column on row r of the characteristic with layer intercept c. -/
def center (ρ c : ℝ) (r : ℤ) : ℝ := ρ*r+(1+ρ)*c

/-- Coordinates relative to a translated characteristic, on a fixed row. -/
theorem row_offset (hρ : 0 < ρ) (hW : 0 < W) (c : ℝ) (z : Site) :
    (z.1:ℝ)-center ρ c z.2 = (1+ρ)*(x (fraction ρ) c W z * W) := by
  rw [x,div_mul_cancel₀ _ hW.ne']
  simp only [center,fraction,layer,Int.cast_add]
  field_simp
  ring

theorem row_columns (hρ : 0 < ρ) (hW : 0 < W) (hN : 2*G+1 ≤ (N:ℝ))
    {z : Site} (hx : |x (fraction ρ) c W z| ≤ R) (hG : (1+ρ)*(R*W) ≤ G) :
    z.1 ∈ Icc ⌊center ρ c z.2-G⌋ (⌊center ρ c z.2-G⌋ + (N:ℤ)) := by
  have hh : |(z.1:ℝ)-center ρ c z.2| ≤ G := by
    rw [row_offset hρ hW,abs_mul,abs_mul,abs_of_pos hW,abs_of_pos (by positivity : 0 < 1+ρ)]
    exact (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hx hW.le)
      (by positivity)).trans hG
  obtain ⟨hl,hu⟩ := abs_le.mp hh
  constructor
  · exact_mod_cast (Int.floor_le (center ρ c z.2-G)).trans
      (show center ρ c z.2-G ≤ (z.1:ℝ) by linarith only [hl])
  · have he : (z.1:ℝ) ≤ ⌊center ρ c z.2-G⌋ + (N:ℝ) := by
      linarith only [hu,hN,Int.lt_floor_add_one (center ρ c z.2-G)]
    exact_mod_cast he

end LPP.LowScore
