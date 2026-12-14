module

public import LPP.CommonPrefix.Shift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Alignment by an integer translation of the two cell centers -/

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
namespace Plan
variable {p : Plan}

variable {q : Plan} {w : Site} {η : ArrayEnv} {j' : ℤ} {z : ℝ}

structure Aligned (p q : Plan) (w : Site) : Prop where
  d : q.f.d = p.f.d
  b : q.f.b = p.f.b
  A : q.f.A = p.f.A
  width : q.f.g.W = p.f.g.W
  velocity : q.f.g.v = p.f.g.v
  radius : q.f.g.D = p.f.g.D
  size : q.α = p.α
  side : q.z₀ = p.z₀
  t₂ : q.t₂ = p.t₂+layer w
  s₀ : q.s₀ = p.s₀+layer w
  t₃ : q.t₃ = p.t₃+layer w
  s₁ : q.s₁ = p.s₁+layer w
  X : ∀ a, q.f.X (a+w) = p.f.X a
  intercept : q.f.g.intercept q.f.c =
    p.f.g.intercept p.f.c + w.1 - p.f.g.v*layer w

def move (p : Plan) (c : Cell) : Plan :=
  {p with f := {p.f with c := c}}

def offset (p : Plan) (c : Cell) := p.f.g.center c-p.f.g.center p.f.c

theorem aligned (p : Plan) (c : Cell) : Aligned p (p.move c) (p.offset c) := by
  have hs : layer (p.offset c) = p.f.g.tc c - p.f.g.tc p.f.c := by
    rw [offset,sub_eq_add_neg,Grid.layer_shift,layer_neg,Grid.center_layer,Grid.center_layer]
    ring
  have hj : (p.offset c).1 = p.f.g.jc c - p.f.g.jc p.f.c := rfl
  refine ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,?_,?_,?_,?_,?_,?_⟩
  · simp only [t₂,move,Frame.l,hs]; omega
  · simp only [s₀,move,Frame.l,hs]; omega
  · simp only [t₃,move,Frame.r,hs]; omega
  · simp only [s₁,move,Frame.r,hs]; omega
  · intro a
    simp only [move,Frame.X,Grid.X,Grid.s,Grid.layer_shift,Prod.fst_add,hs,hj,
      Int.cast_sub,Int.cast_add]
    ring
  simp only [move,Grid.intercept,hs,hj,Int.cast_sub]
  ring

theorem Aligned.symm (h : p.Aligned q w) : q.Aligned p (-w) := by
  refine ⟨h.d.symm,h.b.symm,h.A.symm,h.width.symm,h.velocity.symm,h.radius.symm,h.size.symm,
    h.side.symm,?_,?_,?_,?_,?_,?_⟩
  · simp [h.t₂]
  · simp [h.s₀]
  · simp [h.t₃]
  · simp [h.s₁]
  · intro a
    simpa using (h.X (a+ -w)).symm
  rw [h.intercept,h.velocity,layer_neg,Prod.fst_neg,Int.cast_neg,Int.cast_neg]
  ring

theorem Aligned.sides (h : p.Aligned q w) (i : Bool) : q.side i = p.side i := by
  simp only [Plan.side,h.side]

theorem Aligned.reference (h : p.Aligned q w) (i : Bool) :
    q.ref i = p.ref i+w.1 := by
  unfold ref line origin
  rw [h.velocity,h.width,h.intercept,h.sides,h.s₁,Int.cast_add,← nearest_add_int]
  congr 1
  ring

theorem Aligned.cut (h : p.Aligned q w) :
    q.cut (s+layer w) z (j'+w.1) ↔ p.cut s z j' := by
  rw [Plan.cut,Plan.cut,Window,Window,site_add,h.X,h.size]

/-- Agreement only on the part of the shared box read by a segment. -/
def Same (p : Plan) (w : Site) (ω η : ArrayEnv) (s t : ℤ) : Prop :=
  ∀ x : Site, s < layer x → layer x ≤ t → |p.f.X x| ≤ p.f.g.D → ω x = η (x+w)

theorem Same.symm (h : p.Same w ω η s t) (ha : p.Aligned q w) :
    q.Same (-w) η ω (s+layer w) (t+layer w) := by
  intro a h₁ h₂ hx
  have hs : layer (a+ -w) = layer a - layer w := by rw [Grid.layer_shift,layer_neg,sub_eq_add_neg]
  have hh : |p.f.X (a+ -w)| ≤ p.f.g.D := by rw [← ha.X,neg_add_cancel_right,← ha.radius]; exact hx
  simpa using (h (a+ -w) (by omega) (by omega) hh).symm

theorem Same.score (h : p.Same w ω η s t) (ha : p.Aligned q w)
    (hp : Within p.f.X s t p.f.g.D π) (μ : Measure ℝ) (o : Option Site) :
    p.f.score μ o ω s t π =
      q.f.score μ (moved w o) η (s+layer w) (t+layer w) (shifted w π) := by
  rw [Frame.score,Frame.score,ha.d,ha.b,ha.A]
  exact energy_shifted (fun i hi => h _ (by simpa using hi.1) (by simpa using hi.2)
    (hp _ ⟨hi.1.le,hi.2⟩)) μ o _ _ _

end Plan
end LPP.CommonPrefix
