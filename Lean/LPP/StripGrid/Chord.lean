module

public import LPP.StripGrid.Fence
public import LPP.ParabolicPoint.Geometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Deterministic conversion from diameter to strip containment, p. 149 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.StripGrid
open Landscape TightGrid Contact Shape Layer NeighborWidth LimitCut StripLaw

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R h r y q c C u : ℝ}
    {ω η : Site → ℝ} {N : ℕ} {a i j z w : Site} {S : Set Site}

open ParabolicPoint

def radius (N : ℕ) (β h : ℝ) : ℝ := space N β * h^(2/3:ℝ)
def offset (v b : ℝ) (a : Site) : ℝ := (a.1:ℝ) - v * layer a - b

theorem radius_pos (hN : 0 < N) (hβ : 0 < β) (hh : 0 < h) : 0 < radius N β h :=
  mul_pos (space_pos hN hβ) (by positivity)

theorem mem_strip (hN : 0 < N) (hβ : 0 < β) (hh : 0 < h) :
    a ∈ strip N v β h r y ↔ |offset v (y * radius N β h) a| ≤ r * radius N β h := by
  have hp := radius_pos hN hβ hh
  change |pos N v β a / h^(2/3:ℝ) - y| ≤ r ↔ _
  rw [pos,Layer.x,sub_zero,← div_mul_eq_div_div,← radius,div_sub' hp.ne',
    abs_div,abs_of_pos hp,div_le_iff₀ hp,mul_comm (radius N β h) y]
  rfl

theorem between {U : ℝ} (hi : layer a ≤ layer w) (hj : layer w ≤ layer z)
    (hal : (z.1:ℝ)-a.1 = q * duration a z)
    (ha : |offset v b a| ≤ U) (hz : |offset v b z| ≤ U) :
    |offset v b a + (q-v) * ((layer w:ℝ) - layer a)| ≤ U := by
  have hi' : (layer a:ℝ) ≤ layer w := by exact_mod_cast hi
  have hj' : (layer w:ℝ) ≤ layer z := by exact_mod_cast hj
  simp only [duration,Int.cast_sub,offset,abs_le] at hal ha hz ⊢
  rcases le_total v q with h|h
  · constructor <;> linarith only [ha,hz,hal,mul_le_mul_of_nonneg_left hi' (sub_nonneg.mpr h),
      mul_le_mul_of_nonneg_left hj' (sub_nonneg.mpr h)]
  · constructor <;> linarith only [ha,hz,hal,mul_le_mul_of_nonpos_left hi' (sub_nonpos.mpr h),
      mul_le_mul_of_nonpos_left hj' (sub_nonpos.mpr h)]

theorem deviation {W : ℝ} (hW : 0 < W)
    (π : Path a z) (hw : π.Visits w) (hu : diam q W π ≤ u) :
    |offset v b w - (offset v b a + (q-v) * ((layer w:ℝ) - layer a))| ≤ u*W := by
  have h := (abs_sub_le_diam q 0 W π hw π.visits_start).trans hu
  rw [Layer.x,Layer.x,← sub_div,abs_div,abs_of_pos hW,div_le_iff₀ hW] at h
  convert h using 2
  unfold offset
  ring

theorem stays (hμ : ConditionB μ) (hN : 0 < N) (hβ : 0 < β) (hh : 0 < h)
    (ht : 0 < duration a z) (hal : (z.1:ℝ)-a.1 = velocity μ q * duration a z)
    (ha : a ∈ strip N v β h (3*r/4) y) (hz : z ∈ strip N v β h (3*r/4) y)
    (hn : ∀ π : Path a z, π.IsGeodesic ω → diam (velocity μ q) (W μ q ht) π ≤ u)
    (hu : u * W μ q ht ≤ r / 4 * radius N β h) :
    Stays (strip N v β h r y) ω a z := by
  intro π hπ w hw
  rw [mem_strip hN hβ hh] at ha hz ⊢
  have hv : layer a ≤ layer w ∧ layer w ≤ layer z := by
    obtain ⟨p,t,_⟩ := hw
    exact ⟨layer_mono p.le,layer_mono t.le⟩
  have h₁ := between hv.1 hv.2 hal ha hz
  have h₂ := (deviation (v := v) (b := y*radius N β h) (W_pos hμ q ht) π hw
    (hn π hπ)).trans hu
  rw [abs_le] at h₁ h₂ ⊢
  constructor <;> linarith only [h₁,h₂]

end LPP.StripGrid
