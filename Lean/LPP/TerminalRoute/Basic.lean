module

public import LPP.CommonPrefix.Input
public import LPP.RouteScale.Final
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Coupling the common prefix to the two terminal routes, p. 127 -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

/-- The suffix uses the same station coordinates, plane and scale as the
prefix. The inequalities are the deterministic conditions imposed before
the route event is sampled. -/
structure Sized (p : CommonPrefix.Plan) (r : Targets.Frame) : Prop where
  early : p.Sized
  suffix : r.Valid p.z₀
  start : r.p.t₀ = p.s₁
  stop : r.p.t₀ + r.p.total = p.f.g.top p.f.c
  velocity : r.p.v = p.f.g.v
  center : r.p.c = p.f.g.intercept p.f.c
  width : r.p.W = p.f.g.W
  slope : r.d = p.f.d
  price : r.q = p.f.b
  scale : r.A = p.f.A
  first : r.p.z₁ = p.z₀
  band : r.p.α ≤ p.α
  margin : r.L+r.p.g ≤ p.f.g.D-2
  penalty : 1 ≤ r.R
  cost : r.B = 4*p.B
  tilt : (2*(r.p.N:ℝ)+1)*r.ξ ≤ p.f.b₀/4
  fee : (2*(r.p.N:ℝ)+1)*r.ξ*(p.Dmax+1) ≤ 1
  gain : 1000*(r.B+1)*((r.p.N:ℝ)+1) < r.F₀

def X (p : CommonPrefix.Plan) (π : Trace) (t : ℤ) := p.f.X (vertex π t)

def free (r : Targets.Frame) (ω : ArrayEnv) (j : ℕ) (σ : ℝ) :=
  freeMax (r.p.start j) (r.p.stop j) r.d r.q r.A r.p.v (r.p.rewardOrigin σ j)
    r.p.W r.p.α ω

/-- A skipped partial piece never earns a reward. -/
def Pays (r : Targets.Frame) (π : Trace) (u v : ℤ) (j : ℕ) (σ : ℝ) :=
  u ≤ r.p.start j ∧ r.p.stop j ≤ v ∧
    ∀ t ∈ Icc (r.p.start j) (r.p.stop j), vertex π t ∈ r.p.reward σ j

def All (r : Targets.Frame) (π : Trace) (u v : ℤ) :=
  ∀ j ≤ r.p.N, ∃ σ : ℝ, |σ| = 1 ∧ Pays r π u v j σ

/-- The suffix starts and ends at the designated cuts or near a lateral face. -/
structure Portion (p : CommonPrefix.Plan) (π : Trace) (u v : ℤ) : Prop where
  valid : Valid none u v π
  left : p.s₁ ≤ u
  time : u ≤ v
  right : v ≤ p.f.g.top p.f.c
  first : u = p.s₁ ∨ p.f.g.D-1 ≤ |X p π u|
  last : v = p.f.g.top p.f.c ∨ p.f.g.D-1 ≤ |X p π v|

theorem Sized.coord (h : Sized p r) (x' : Site) :
    x r.p.v r.p.c r.p.W x' = p.f.X x' := by
  rw [h.velocity,h.center,h.width,X_eq]

theorem Sized.tube (h : Sized p r) (hj : j ≤ r.p.N) (hσ : |σ| = 1)
    {y : Site} (hy : y ∈ r.p.reward σ j) :
    |p.f.X y| < p.f.g.D-1 := by
  have hs := h.suffix.space
  have he := hs.rounded_window hy
  rw [h.coord] at he
  have hl := hs.abs_center hσ j
  linarith only [(abs_sub_abs_le_abs_sub ..).trans he,hl,hs.z_max hj,h.margin,
    hs.alpha_le,hs.radius]

theorem Sized.begin (h : Sized p r) : r.p.start 0 = p.s₁ := r.p.start_zero.trans h.start

theorem Sized.finish (h : Sized p r) : r.p.stop r.p.N = p.f.g.top p.f.c :=
  (Routes.Plan.stop_last h.suffix.time.count).trans h.stop

theorem Sized.small (h : Sized p r) :
    ((2*r.p.N+1:ℕ):ℝ)*r.ξ ≤ 1 := by
  push_cast
  linarith only [h.tilt,h.early.rate]

theorem Sized.tiny (h : Sized p r) : r.ξ ≤ 1 := by
  have ht := h.small
  push_cast at ht
  linarith only [ht,mul_nonneg (Nat.cast_nonneg r.p.N) h.suffix.pos.le]

theorem Sized.limits (h : Sized p r) (hj : j ≤ r.p.N) :
    p.s₁ ≤ r.p.start j ∧ r.p.stop j ≤ p.f.g.top p.f.c := by
  rw [← h.start,← h.stop]
  exact h.suffix.time.reward_bounds hj

theorem Sized.score (h : Sized p r) (μ : Measure ℝ) (ω : ArrayEnv) (s t : ℤ) (π : Trace) :
    p.f.score μ none ω s t π = energy μ none ω r.d r.q r.A s t π := by
  rw [h.slope,h.price,h.scale]
  rfl

theorem mem_centers (r : Targets.Frame) (j : ℕ) (hσ : |σ| = 1) :
    r.p.rewardOrigin σ j ∈ ({r.p.rewardOrigin (-1) j,r.p.rewardOrigin 1 j} : Finset ℝ) := by
  rcases (abs_eq zero_le_one).mp hσ with rfl|rfl <;> simp

theorem free_ge (hw : ω ∈ r.S) (hj : j ≤ r.p.N) (hσ : |σ| = 1) :
    r.F₀ ≤ free r ω j σ := ((hw.1 j hj).2.1 _ (mem_centers r j hσ)).1

theorem free_le (hw : ω ∈ r.S) (hj : j ≤ r.p.N) (hσ : |σ| = 1) :
    free r ω j σ ≤ free r ω j (-1)+1/((r.p.N:ℝ)+1) := by
  rcases (abs_eq zero_le_one).mp hσ with rfl|rfl
  · linarith only [(abs_le.mp
      (show |free r ω j (-1) - free r ω j 1| ≤ 1/((r.p.N:ℝ)+1) from (hw.1 j hj).2.2)).1]
  exact le_add_of_nonneg_right (by positivity)

end LPP.TerminalRoute
