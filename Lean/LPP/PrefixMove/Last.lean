module

public import LPP.PrefixMove.Additive
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The last rectangle and the reversed side comparison -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.PrefixMove
open BlockDensity InnerBox BoundaryData ReportGrid CommonPrefix
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {p : Plan} {c : Cell} {o : Option Site} {ω η : ArrayEnv}
    {w a b : Site} {π : Trace} {s t u : ℤ}

open LastRectangle

theorem window_iff (p : Plan) (c : Cell) (z : ℝ) (a : Site) :
    (p.move c).Window z (a+p.offset c) ↔ p.Window z a := by
  rw [Plan.Window,Plan.Window,(p.aligned c).X]
  rfl

theorem leg {M : ℝ} (h : p.Leg μ none ω a b M) (c : Cell) :
    (p.move c).Leg μ none (translate (-(p.offset c)) ω) (a+p.offset c) (b+p.offset c) M := by
  obtain ⟨π,hπ,hM⟩ := h
  refine ⟨shifted (p.offset c) π,⟨?_,?_,?_,?_⟩,?_⟩
  · rw [Grid.layer_shift,Grid.layer_shift]
    exact add_le_add_left hπ.time _
  · rw [Grid.layer_shift,Grid.layer_shift]
    exact valid_shifted hπ.valid _
  · rw [Grid.layer_shift,shifted_eval,hπ.first,Prod.fst_add]
  · rw [Grid.layer_shift,shifted_eval,hπ.last,Prod.fst_add]
  · rw [Grid.layer_shift,Grid.layer_shift]
    exact hM.trans_eq (score (p.offset c) μ none ω p.f.d p.f.b p.f.A _ _ π).symm

theorem opposite (h : p.Opposite μ ω) (c : Cell) :
    (p.move c).Opposite μ (translate (-(p.offset c)) ω) := by
  intro i j hij π hπ hi hj
  have ha := p.aligned c
  rw [ha.t₃,ha.s₁] at hπ
  have hp := pull (w:=p.offset c) (o:=none) hπ
  rw [ha.t₃,← minus_shift (p.offset c) π,vertex_shifted,window_iff] at hi
  rw [ha.s₁,← minus_shift (p.offset c) π,vertex_shifted,window_iff] at hj
  rw [ha.t₃,ha.s₁,← minus_shift (p.offset c) π]
  exact (score (p.offset c) μ none ω p.f.d p.f.b p.f.A _ _ _).trans_lt (h _ _ hij _ hp hi hj)

theorem last_move (hp : p.Sized) (h : ω ∈ last μ p) (c : Cell) :
    translate (-(p.offset c)) ω ∈ last μ (p.move c) := by
  obtain ⟨⟨⟨h₁,h₂⟩,h₃⟩,h₄⟩ := h
  have ha := p.aligned c
  refine ⟨⟨⟨?_,?_⟩,?_⟩,?_⟩
  · rw [ha.t₃,ha.s₁]
    exact upper (X:=p.f.X) (Y:=(p.move c).f.X) (o:=none) (s:=p.t₃) (t:=p.s₁)
      (d:=p.f.d) (q:=p.f.b) (A:=p.f.A) (C:=1) (γ:=p.f.γ) (b₀:=p.f.b₀) h₁ ha.X
  · exact fun _ => opposite (h₂ (by have := hp.times; omega)) c
  · intro i x y hx hy hw hw'
    obtain ⟨x,rfl⟩ := rebase x (p.offset c)
    obtain ⟨y,rfl⟩ := rebase y (p.offset c)
    rw [Grid.layer_shift,ha.t₃,add_left_inj] at hx
    rw [Grid.layer_shift,ha.s₁,add_left_inj] at hy
    rw [window_iff] at hw hw'
    exact leg (h₃ i _ _ hx hy hw hw') c
  intro i
  rw [ha.t₃,ha.s₁]
  exact additive_move hp (h₄ i) c

theorem last_iff (hp : p.Sized) (c : Cell) :
    translate (-(p.offset c)) ω ∈ last μ (p.move c) ↔ ω ∈ last μ p := by
  refine ⟨fun h => ?_,fun h => last_move hp h c⟩
  have h' := last_move (move_sized hp c) h p.f.c
  rwa [move_home,offset_home,neg_neg,undo_translate] at h'

end LPP.PrefixMove
