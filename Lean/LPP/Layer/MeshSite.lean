module

public import LPP.Layer.MeshTime
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Signed positions of rays launched at the mesh layers, p. 90 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Layer
open Stationary Directional Shape Contact LowerTail Slab
open scoped Classical

variable {σ v v' c₀ R W E q D : ℝ} {a : Site} {t : ℤ}

def offset (σ v c₀ : ℝ) (a : Site) : ℝ :=
  σ*((a.1:ℝ)-v*layer a-c₀)

def meshSite (σ v c₀ E : ℝ) (m : ℤ) : Site :=
  site ⌊v*m+c₀+σ*(E/4)⌋ m

@[simp] theorem meshSite_layer (σ v c₀ E : ℝ) (m : ℤ) :
    layer (meshSite σ v c₀ E m) = m := layer_site ..

theorem meshSite_close (hσ : |σ| = 1) (v c₀ E : ℝ) (m : ℤ) :
    |offset σ v c₀ (meshSite σ v c₀ E m) - E/4| ≤ 1 := by
  have hs : σ*σ = 1 := by
    simpa only [sq,hσ,one_mul] using (sq_abs σ).symm
  let x := v*m+c₀+σ*(E/4)
  have he : offset σ v c₀ (meshSite σ v c₀ E m) - E/4 =
      σ*((⌊x⌋:ℝ)-x) := by
    rw [offset,meshSite_layer]
    change σ*((⌊x⌋:ℝ)-v*m-c₀)-E/4 = _
    unfold x
    rw [mul_sub σ _ (_ + _ + _),mul_add σ (_ + _) _,← mul_assoc σ σ,hs]
    ring
  rw [he,abs_mul,hσ,one_mul,abs_le]
  constructor <;> linarith only [Int.floor_le x,Int.lt_floor_add_one x]

theorem offset_track {s : State} {m : ℤ} (hσ : |σ| = 1)
    (hq : q = σ*(v'-v)) (h : Tracks s a m v' D)
    (ha : |offset σ v c₀ a - E/4| ≤ 1)
    (ht : t ≤ layer a) (ht' : layer a-t ≤ m) :
    |offset σ v c₀ (back s a t) - (E/4 - q*((layer a:ℝ)-t))| ≤ D+1 := by
  have he : offset σ v c₀ (back s a t) - (E/4 - q*((layer a:ℝ)-t)) =
      σ*(((back s a t).1:ℝ) - ((a.1:ℝ) - v'*((layer a:ℝ)-t))) +
        (offset σ v c₀ a - E/4) := by
    rw [offset,offset,layer_back s ht,hq]
    ring
  rw [he]
  refine (abs_add_le ..).trans (add_le_add ?_ ha)
  rw [abs_mul,hσ,one_mul]
  exact h t ht ht'

theorem offset_window {s₀ T : ℤ} (hσ : |σ| = 1) (hW : 0 < W)
    (ha : inWindow v c₀ W R s₀ T a) : |offset σ v c₀ a| ≤ R*W := by
  have hx := ha.2.2
  rw [x,abs_div,abs_of_pos hW,div_le_iff₀ hW] at hx
  rwa [offset,abs_mul,hσ,one_mul]

theorem offset_order {b : Site} (he : layer a = layer b)
    (h : offset σ v c₀ a ≤ offset σ v c₀ b) :
    σ*((a.1:ℝ)-b.1) ≤ 0 := by
  rw [offset,offset,he] at h
  linarith only [h]

theorem mesh_cross {s : State} {i b : Site} {m : ℤ}
    (hσ : |σ| = 1) (hq : q = σ*(v'-v)) (h : Tracks s a m v' D)
    (hbase : |offset σ v c₀ a - E/4| ≤ 1)
    (hi : |offset σ v c₀ i| ≤ R*W) (hb : |offset σ v c₀ b| ≤ R*W)
    (hi' : layer i ≤ layer b) (hb' : layer b ≤ layer a) (hr : layer a-layer i ≤ m)
    (hstart : E ≤ q*((layer a:ℝ)-layer i)) (hend : q*((layer a:ℝ)-layer b) ≤ E/16)
    (hE : 100*R*W ≤ E) (hD : 100*D ≤ E) (hw : 1 ≤ R*W) :
    σ*(((back s b (layer i)).1:ℝ)-i.1) ≤ 0 := by
  refine back_crosses s hσ hb' hi' ?_ ?_
  · have hu := (abs_le.mp (offset_track hσ hq h hbase hb' (by omega))).1
    exact offset_order (layer_back s hb').symm
      (by linarith only [hu,hend,hE,hD,hw,(abs_le.mp hb).2])
  · have hl := hi'.trans hb'
    have hu := (abs_le.mp (offset_track hσ hq h hbase hl hr)).2
    exact offset_order (layer_back s hl)
      (by linarith only [hu,hstart,hE,hD,hw,(abs_le.mp hi).1])

end LPP.Layer
