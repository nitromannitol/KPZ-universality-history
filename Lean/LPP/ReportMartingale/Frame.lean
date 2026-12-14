module

public import LPP.ReportMartingale.Tested
public import LPP.Finer.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Fixed constants for the auxiliary frames, pp. 122–123 -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity Walk Profile

namespace Controls

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ}
  {G : ℕ → Grid} {i l : ℕ} {c : Cell}

variable (d : Controls)

def frame (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (G : ℕ → Grid) (i : ℕ) (c : Cell) : Frame where
  g := G i
  c := c
  a := ⌊(1/1024:ℝ) * (G i).T⌋
  R := d.R
  d := Shape.slope μ p
  b := Shape.price μ p
  A := F μ p i
  b₀ := d.b₀
  γ := d.γ
  C₀ := d.side
  C₁ := d.center
  m := d.ρ*2^i

theorem fits_frame : d.Fits (d.frame μ p G i c) i :=
  ⟨rfl,rfl,rfl,le_rfl,le_rfl,le_rfl⟩

theorem match_frame (hv : (G i).v = velocity μ p) (hw : ((G i).W:ℝ) = W μ p i) :
    Finer.Match μ p G i (d.frame μ p G i c) :=
  ⟨rfl,hv,hw,rfl,rfl,rfl⟩

def reach (x : ℝ) := d.R+1+(d.side+3*d.center+2*x+d.γ*(d.R+1))/d.b₀

theorem radius_frame (x : ℝ) :
    Finer.radius (d.frame μ p G i c) x = d.reach x := rfl

structure Ready (l : ℕ) : Prop where
  time : d.ρ = 1/2048
  rate : 0 < d.b₀
  tilt : d.γ ∈ Icc (0:ℝ) (d.b₀/100)
  side : 0 ≤ d.side
  center : 0 ≤ d.center
  radius : 4*((2:ℝ)^l+3) ≤ d.R
  narrow : 2*d.side ≤ d.b₀*(d.R/4)

theorem large_frame (hd : d.Ready l) :
    ∃ D₀ : ℝ, 1 ≤ D₀ ∧ ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ] {p : ℝ}
      {G : ℕ → Grid} {i : ℕ}, (G i).Valid → 2 ≤ ((G i).W:ℝ) →
      |(G i).v| ≤ 1 → 2048 ≤ (G i).T → (G i).T = 2^i →
      (G i).Λ = 2^l → D₀ ≤ (G i).D → ∀ c, (d.frame μ p G i c).Good := by
  let L := 2*d.center + d.γ*(d.R+3)
  let U := d.center + 3*d.γ*d.R + (3*d.side+2*d.γ*d.R)
  refine ⟨max 1 (max (3*d.R) (max (L/d.b₀+(d.R+3)) (U/d.b₀+3*d.R+1))),le_max_left ..,?_⟩
  intro μ _ p G i hg hw hv ht hT hΛ hD c
  obtain ⟨_,hD₁,hD₂,hD₃⟩ := (show 1 ≤ (G i).D ∧ 3*d.R ≤ (G i).D ∧
      L/d.b₀+(d.R+3) ≤ (G i).D ∧ U/d.b₀+3*d.R+1 ≤ (G i).D by
    simpa only [max_le_iff] using hD)
  let a := ⌊(1/1024:ℝ) * (G i).T⌋
  have ht' : (2048:ℝ) ≤ (G i).T := by exact_mod_cast ht
  have hi : (1/1024:ℝ) * (G i).T - 1 < (a:ℝ) := Int.sub_one_lt_floor _
  have hj : (a:ℝ) ≤ (1/1024:ℝ) * (G i).T := Int.floor_le _
  have hp : 0 < a := by exact_mod_cast (by linarith only [hi,ht'] : (0:ℝ) < a)
  have h₁ : 16*a < (G i).h := by
    have h : 1024*a ≤ (G i).T := by exact_mod_cast (by linarith only [hj] : 1024*(a:ℝ) ≤ (G i).T)
    unfold Grid.h
    omega
  refine ⟨hg,hw,hv,hp,h₁,?_,?_,hd.rate,hd.tilt,hd.side,hd.center,?_,hd.narrow,hD₁,?_,?_⟩
  · change 0 < d.ρ*2^i
    rw [hd.time]
    positivity
  · change d.ρ*2^i ≤ (a:ℝ)
    rw [hd.time]
    have he : ((G i).T:ℝ) = 2^i := by exact_mod_cast hT
    linarith only [ht',hi,he]
  · change 4*(((G i).Λ:ℝ)+3) ≤ d.R
    rw [hΛ]
    simpa only [Int.cast_pow,Int.cast_ofNat] using hd.radius
  · exact (div_le_iff₀' hd.rate).mp (le_sub_iff_add_le.mpr hD₂)
  have hx : U < d.b₀*((G i).D-3*d.R) :=
    (div_lt_iff₀' hd.rate).mp (by linarith only [hD₃])
  unfold U at hx
  change d.center + 3*d.γ*d.R - d.b₀*((G i).D-3*d.R) < -(3*d.side+2*d.γ*d.R)
  linarith only [hx]

end Controls
end LPP.ReportMartingale
