module

public import LPP.Layer.MeshSite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Rounding the two barrier endpoints and following their characteristics -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.LocalKernel
open Layer Stationary

variable {σ v c₀ W D δ Z : ℝ} {s : State} {h u r : ℤ} {a b : Site}

/-- Terminal station at signed distance D−δ/2 from the moving center,
rounded down to the station lattice. -/
def barrierSite (σ v c₀ W D δ : ℝ) (t : ℤ) : Site :=
  meshSite σ v c₀ (4*((D-δ/2)*W)) t

@[simp] theorem layer_barrierSite (σ v c₀ W D δ : ℝ) (t : ℤ) :
    layer (barrierSite σ v c₀ W D δ t) = t := meshSite_layer ..

/-- A tracked ray remains throughout the gap between the two boundaries. -/
theorem barrier_strip (hσ : |σ| = 1) (hW : 0 < W) (hZ : Z+1 ≤ δ*W/2)
    (ht : Tracks s (barrierSite σ v c₀ W D δ (u+h)) h v Z)
    (hr : r ∈ Icc u (u+h)) :
    σ*x v c₀ W (back s (barrierSite σ v c₀ W D δ (u+h)) r) ∈ Icc (D-δ) D := by
  let z := barrierSite σ v c₀ W D δ (u+h)
  have he : layer z = u+h := layer_barrierSite ..
  have hx := offset_track (t := r) hσ (show 0 = σ*(v-v) by ring) ht
    (meshSite_close hσ v c₀ (4*((D-δ/2)*W)) (u+h))
    (hr.2.trans he.ge) (by rw [he]; linarith only [hr.1])
  rw [zero_mul,sub_zero] at hx
  change |offset σ v c₀ (back s z r) - 4*((D-δ/2)*W)/4| ≤ Z+1 at hx
  rw [offset] at hx
  change σ*x v c₀ W (back s z r) ∈ _
  rw [x,← mul_div_assoc,mem_Icc,le_div_iff₀ hW,div_le_iff₀ hW]
  constructor <;> linarith only [(abs_le.mp hx).1,(abs_le.mp hx).2,hZ]

theorem x_le_iff (v c₀ : ℝ) (hW : 0 < W) (ht : layer a = layer b) :
    x v c₀ W a ≤ x v c₀ W b ↔ a.1 ≤ b.1 := by
  rw [x,x,ht,div_le_div_iff_of_pos_right hW,sub_le_sub_iff_right,
    sub_le_sub_iff_right,Int.cast_le]

end LPP.LocalKernel
