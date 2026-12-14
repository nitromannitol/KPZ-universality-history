module

public import LPP.CommonPrefix.Reward
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The seven intervals and their shared reward heights -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Layer LocalKernel RewardTubes

structure Plan where
  f : Frame
  τ : ℤ
  sr : ℤ
  α : ℝ
  β : ℝ
  z₀ : ℝ
  C : ℝ
  B₀ : ℝ
  Dmax : ℝ
  F₀ : ℝ
  Y : ℝ

namespace Plan
variable (p : Plan)

def bottom := p.f.g.bottom p.f.c
def t₁ := p.f.l-p.τ-p.f.g.T/4-p.τ
def t₂ := p.f.l-p.τ-p.f.g.T/4
def s₀ := p.f.l-p.τ
def t₃ := p.f.r+p.τ
def s₁ := p.f.r+p.τ+p.sr
def B := 100*(1+p.C+p.B₀+p.Dmax)
def side (i : Bool) := if i then p.z₀ else -p.z₀
def center (s : ℤ) (z : ℝ) :=
  Reward.intercept p.f.g.v (p.f.g.intercept p.f.c) p.f.g.W s z
def y₀ := p.center p.t₁ 0
def y₁ := p.center p.s₀ 0
def y₂ (i : Bool) := p.center p.f.r (p.side i)
def f₀ (ω : ArrayEnv) := prize p.f ω p.t₁ p.t₂ p.α p.y₀
def f₁ (ω : ArrayEnv) := prize p.f ω p.s₀ p.f.l p.α p.y₁
def f₂ (ω : ArrayEnv) (i : Bool) := prize p.f ω p.f.r p.t₃ p.α (p.y₂ i)
def total (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) :=
  p.f₀ ω+p.f₁ ω+p.f₂ ω false+p.f.beta μ o ω

structure Sized : Prop where
  good : p.f.Good
  cost : 0 < p.f.A
  rate : p.f.b₀ ≤ 1
  reward : 0 < p.τ
  short : 256*p.τ ≤ p.f.g.T
  rectangle : 0 < p.sr
  last : 16*p.sr ≤ p.f.g.T
  radius : p.α ∈ Ioo (0:ℝ) (1/8)
  offset : p.z₀ ∈ Icc (0:ℝ) 1
  rounded : 1/(2*(p.f.g.W:ℝ)) ≤ p.α
  constant : 2 ≤ p.C
  above : p.f.C₂ ≤ p.C
  below : 2*(p.f.C₀+p.f.C₁) ≤ p.C
  old : 0 ≤ p.B₀
  large : p.f.g.D ≤ p.Dmax
  gain : 100*p.B < p.F₀

def Window (z : ℝ) (a : Site) := |p.f.X a-z| ≤ 2*p.α

def Rewarded (ω : ArrayEnv) (a b : ℤ) (y y' : ℝ) :=
  ω ∈ Reward.success a b p.f.d p.f.b p.f.A p.f.g.v (p.f.g.intercept p.f.c) p.f.g.W
    y y' p.α p.β p.f.γ 2 p.F₀ p.Y 1

def Control (μ : Measure ℝ) (ω : ArrayEnv) (a b : ℤ) (C : ℝ) : Prop :=
  ∀ s t : ℤ, a ≤ s → s ≤ t → t ≤ b → ∀ π : Trace, Valid none s t π →
    ∀ i ∈ Icc s t, ∀ j ∈ Icc s t,
      p.f.score μ none ω s t π ≤ C - p.f.b₀*|p.f.X (vertex π i)-p.f.X (vertex π j)| +
        p.f.γ*|p.f.X (vertex π s)|

structure Tested (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) : Prop where
  size : p.Sized
  candidate : Candidate p.f.g p.f.c o
  completion : ∃ ξ, p.f.Completion μ o ξ ∧ p.f.Filling ξ ω
  initial : p.Control μ ω p.bottom p.t₁ p.C
  first : p.Control μ ω p.t₂ p.s₀ p.C
  last : p.Control μ ω p.t₃ p.s₁ 1
  reward₀ : p.Rewarded ω p.t₁ p.t₂ p.y₀ p.y₀
  reward₁ : p.Rewarded ω p.s₀ p.f.l p.y₁ p.y₁
  reward₂ : p.Rewarded ω p.f.r p.t₃ (p.y₂ false) (p.y₂ true)

variable {p}

theorem Sized.times (h : p.Sized) :
    p.bottom < p.t₁ ∧ p.t₁ < p.t₂ ∧ p.t₂ < p.s₀ ∧ p.s₀ < p.f.l ∧ p.f.l < p.f.r ∧
      p.f.r < p.t₃ ∧ p.t₃ < p.s₁ ∧ p.s₁ < p.f.g.top p.f.c := by
  have := h.good.grid.T_eq
  have := h.good.grid.h_even
  have := h.reward
  have := h.short
  have := h.rectangle
  have := h.last
  have := h.good.margin
  have := h.good.short
  unfold bottom t₁ t₂ t₃ s₀ s₁ Grid.bottom Grid.top Frame.l Frame.r
  omega

theorem Sized.D (h : p.Sized) : 60 ≤ p.f.g.D := by
  linarith only [h.good.wide,h.good.twenty]

theorem Sized.B_pos (h : p.Sized) : 0 < p.B := by
  unfold B
  linarith only [h.D,h.large,h.constant,h.old]

theorem Sized.F_pos (h : p.Sized) : 0 < p.F₀ := by linarith only [h.B_pos,h.gain]

theorem Sized.side_le (h : p.Sized) (i : Bool) : |p.side i| ≤ 1 := by
  cases i <;> simp [side,abs_of_nonneg h.offset.1,h.offset.2]

theorem Sized.near (h : p.Sized) {z : ℝ} (hz : |z| ≤ 1) {w : Site}
    (hw : p.Window z w) : |p.f.X w| ≤ 2 := by
  unfold Window at hw
  linarith only [hw,hz,h.radius.2,abs_sub_abs_le_abs_sub (p.f.X w) z]

theorem Sized.tube_window (h : p.Sized) {z : ℝ} {w : Site}
    (hw : w ∈ tube p.f.g.v (p.center a z) p.f.g.W p.α) : p.Window z w := by
  change |x p.f.g.v (p.center a z) p.f.g.W w| ≤ p.α at hw
  unfold center Reward.intercept at hw
  rw [x_origin _ _ _ h.good.grid.W_pos] at hw
  rw [Window,X_eq]
  refine (abs_sub_le _ (RewardTubes.rounded p.f.g.v (p.f.g.intercept p.f.c) p.f.g.W a z) _).trans ?_
  rw [two_mul]
  exact add_le_add hw ((rounded_error _ _ h.good.grid.W_pos a z).trans h.rounded)

end Plan
end LPP.CommonPrefix
