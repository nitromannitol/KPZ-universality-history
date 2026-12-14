module

public import LPP.PlanChoice.Auxiliary
public import LPP.PlanChoice.Basic
public import LPP.Finer.Regular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Spatial and temporal margins for simultaneously fitting the frames -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open InnerBox ReportGrid LowerTail Slab

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p b₀ γ C₀ R C₁ L C D₀ Dmax η : ℝ} {l i : ℕ} {g : Grid}

def gridFrame (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (i : ℕ)
    (g : Grid) (c : Cell) (η b₀ γ C₀ R C₁ : ℝ) : Frame where
  g := g
  c := c
  a := ⌊η*g.T⌋
  R := R
  d := Shape.slope μ p
  b := Shape.price μ p
  A := costScale μ p (dyadic_pos i)
  b₀ := b₀
  γ := γ
  C₀ := C₀
  C₁ := C₁
  m := η/2*2^i

theorem match_frame {G : ℕ → Grid} (hv : (G i).v = Walk.velocity μ p)
    (hw : (G i).W = width μ p (dyadic_pos i)) (c : Cell) :
    Finer.Match μ p G i (gridFrame μ p i (G i) c η b₀ γ C₀ R C₁) :=
  ⟨rfl,hv,congrArg Nat.cast hw,rfl,rfl,rfl⟩

/-- The side test on width 3 comes first. Its constant fixes the radius
before the center test on width R+3 is invoked. -/
structure BarrierRadius (l : ℕ) (b₀ C₀ R : ℝ) : Prop where
  large : 3 ≤ R
  radius : 4*((2:ℝ)^l+3) ≤ R
  narrow : 2*C₀ ≤ b₀*(R/4)

theorem radius_choice (l : ℕ) (hb : 0 < b₀) (C₀ : ℝ) :
    ∃ R : ℝ, BarrierRadius l b₀ C₀ R := by
  let R := max (4*((2:ℝ)^l+3)) (8*C₀/b₀)
  have hr : 4*((2:ℝ)^l+3) ≤ R := le_max_left ..
  have hs := (div_le_iff₀' hb).mp (show 8*C₀/b₀ ≤ R from le_max_right ..)
  refine ⟨R,?_,hr,?_⟩
  · linarith only [hr,show (0:ℝ) ≤ 2^l by positivity]
  linarith only [hs]

/-- These bounds on the enclosing box are imposed before Dmax and the
boundary height bound are selected. -/
structure FrameBounds (l : ℕ) (b₀ γ C₀ R C₁ L C D₀ : ℝ) : Prop where
  rate : b₀ ∈ Ioc (0:ℝ) 1
  tilt : γ ∈ Ioc (0:ℝ) (b₀/100)
  side : 0 < C₀
  center : 0 < C₁
  barrier : BarrierRadius l b₀ C₀ R
  size : 2 ≤ C
  above : 2*C₁+(γ+2*b₀)*(R+1) ≤ C
  below : 2*(C₀+C₁) ≤ C
  large : 1 ≤ D₀
  room : L+3 ≤ D₀
  wide : 3*R ≤ D₀
  localize : 2*C₁+γ*(R+3) ≤ b₀*(D₀-(R+3))
  improve : C₁+3*γ*R-b₀*(D₀-3*R) < -(3*C₀+2*γ*R)
  fit : 2*C+2*γ ≤ b₀*(D₀-2)

theorem frame_bounds (hb : b₀ ∈ Ioc (0:ℝ) 1) (hγ : γ ∈ Ioc (0:ℝ) (b₀/100))
    (h₀ : 0 < C₀) (hR : BarrierRadius l b₀ C₀ R) (h₁ : 0 < C₁) (L : ℝ) :
    ∃ C D₀ : ℝ, FrameBounds l b₀ γ C₀ R C₁ L C D₀ := by
  let C := max 2 (max (2*C₁+(γ+2*b₀)*(R+1)) (2*(C₀+C₁)))
  let X := 2*C₁+γ*(R+3)
  let Y := C₁+3*γ*R+(3*C₀+2*γ*R)
  let D := max (max 1 (max (L+3) (3*R)))
    (max (X/b₀+(R+3)) (max (Y/b₀+3*R+1) ((2*C+2*γ)/b₀+2)))
  have hd : max (max 1 (max (L+3) (3*R)))
      (max (X/b₀+(R+3)) (max (Y/b₀+3*R+1) ((2*C+2*γ)/b₀+2))) ≤ D := le_rfl
  simp only [max_le_iff] at hd
  obtain ⟨⟨hD,hL,hW⟩,hX,hY,hZ⟩ := hd
  refine ⟨C,D,hb,hγ,h₀,h₁,hR,le_max_left ..,(le_max_left ..).trans (le_max_right ..),
    (le_max_right ..).trans (le_max_right ..),hD,hL,hW,?_,?_,?_⟩
  · exact (div_le_iff₀' hb.1).mp (le_sub_iff_add_le.mpr hX)
  · have hy : Y < b₀*(D-3*R) := (div_lt_iff₀' hb.1).mp (by linarith only [hY])
    unfold Y at hy
    linarith only [hy]
  exact (div_le_iff₀' hb.1).mp (le_sub_iff_add_le.mpr hZ)

namespace FrameBounds
variable (h : FrameBounds l b₀ γ C₀ R C₁ L C D₀)
include h

theorem room_at (hD : D₀ ≤ g.D) : 2*C+2*γ ≤ b₀*(g.D-2) :=
  h.fit.trans (mul_le_mul_of_nonneg_left (sub_le_sub hD le_rfl) h.rate.1.le)

theorem good (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (hη : η ∈ Ioc (0:ℝ) (1/256)) (hg : g.Valid) (hw : 2 ≤ (g.W:ℝ)) (hv : |g.v| ≤ 1)
    (ht : ⌈2/η⌉ ≤ g.T) (hT : g.T = 2^i) (hΛ : g.Λ = 2^l)
    (hD : D₀ ≤ g.D) (c : Cell) : (gridFrame μ p i g c η b₀ γ C₀ R C₁).Good := by
  have hm := floor_margin hη hg ht
  have hd := mul_le_mul_of_nonneg_left hD h.rate.1.le
  refine ⟨hg,hw,hv,hm.pos,hm.short,?_,?_,h.rate.1,⟨h.tilt.1.le,h.tilt.2⟩,h.side.le,
    h.center.le,?_,h.barrier.narrow,h.wide.trans hD,?_,?_⟩
  · change 0 < η/2*(2:ℝ)^i
    have := hη.1
    positivity
  · have he : (g.T:ℝ) = 2^i := by exact_mod_cast hT
    simpa only [he,gridFrame] using hm.gap hg le_rfl
  · change 4*((g.Λ:ℝ)+3) ≤ R
    rw [hΛ,Int.cast_pow,Int.cast_ofNat]
    exact h.barrier.radius
  · exact h.localize.trans (mul_le_mul_of_nonneg_left (sub_le_sub hD le_rfl) h.rate.1.le)
  change C₁+3*γ*R-b₀*(g.D-3*R) < -(3*C₀+2*γ*R)
  linarith only [h.improve,hd]

theorem fits (hη : η ∈ Ioc (0:ℝ) (1/256)) (hg : g.Valid) (hw : 2 ≤ (g.W:ℝ))
    (hv : |g.v| ≤ 1) (ht : ⌈2/η⌉ ≤ g.T) (hT : g.T = 2^i) (hΛ : g.Λ = 2^l)
    (hD : D₀ ≤ g.D) (hmax : g.D ≤ Dmax) (hs : g.v = Walk.velocity μ p)
    (he : g.W = width μ p (dyadic_pos i)) (c : Cell) :
    Fits μ p (dyadic_pos i) (gridFrame μ p i g c η b₀ γ C₀ R C₁) γ b₀ C Dmax L :=
  ⟨h.good μ p hη hg hw hv ht hT hΛ hD c,hT,hs,he,rfl,rfl,rfl,le_rfl,le_rfl,h.rate.2,
    h.above,h.below,h.room.trans hD,hmax⟩

end FrameBounds
end LPP.PlanChoice

