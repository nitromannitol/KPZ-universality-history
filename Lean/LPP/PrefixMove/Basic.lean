module

public import LPP.PrefixTests.Model
public import LPP.CommonPrefix.Exterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Recentring the grid tests -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.PrefixMove
open BlockDensity InnerBox BoundaryData ReportGrid CommonPrefix
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {p : Plan} {c : Cell} {o : Option Site} {ω η : ArrayEnv}
    {w a b : Site} {π : Trace} {s t u : ℤ}

theorem move_home (p : Plan) (c : Cell) : (p.move c).move p.f.c = p := rfl

theorem offset_home (p : Plan) (c : Cell) :
    (p.move c).offset p.f.c = -p.offset c := (neg_sub ..).symm

theorem aligned (p : Plan) (c : Cell) : p.Aligned (p.move c) (p.offset c) := p.aligned c

private theorem good_move {f : Frame} (h : f.Good) (c : Cell) :
    ({f with c := c} : Frame).Good :=
  ⟨h.grid,h.width,h.velocity,h.margin,h.short,h.time,h.gap,h.rate,h.tilt,h.side,h.center,
    h.radius,h.narrow,h.wide,h.localize,h.improve⟩

theorem move_sized (h : p.Sized) (c : Cell) : (p.move c).Sized :=
  ⟨good_move h.good c,h.cost,h.rate,h.reward,h.short,h.rectangle,h.last,h.radius,
    h.offset,h.rounded,h.constant,h.above,h.below,h.old,h.large,h.gain⟩

theorem sized (p : Plan) (c : Cell) : (p.move c).Sized ↔ p.Sized :=
  ⟨fun h => move_sized h p.f.c,fun h => move_sized h c⟩

theorem layer_offset (p : Plan) (c : Cell) :
    layer (p.offset c) = p.f.g.tc c - p.f.g.tc p.f.c := by
  rw [Plan.offset,sub_eq_add_neg,Grid.layer_shift,layer_neg,Grid.center_layer,Grid.center_layer]
  ring

theorem bottom (p : Plan) (c : Cell) :
    (p.move c).bottom = p.bottom + layer (p.offset c) := by
  simp only [layer_offset,Plan.bottom,Grid.bottom,Plan.move]
  omega

theorem t₁ (p : Plan) (c : Cell) :
    (p.move c).t₁ = p.t₁ + layer (p.offset c) := by
  simp only [layer_offset,Plan.t₁,Frame.l,Plan.move]
  omega

theorem l (p : Plan) (c : Cell) :
    (p.move c).f.l = p.f.l + layer (p.offset c) := by
  simp only [layer_offset,Frame.l,Plan.move]
  omega

theorem r (p : Plan) (c : Cell) :
    (p.move c).f.r = p.f.r + layer (p.offset c) := by
  simp only [layer_offset,Frame.r,Plan.move]
  omega

theorem lo (p : Plan) (c : Cell) :
    (p.move c).f.lo = p.f.lo + layer (p.offset c) := by
  simp only [layer_offset,Frame.lo,Frame.l,Plan.move]
  omega

theorem hi (p : Plan) (c : Cell) :
    (p.move c).f.hi = p.f.hi + layer (p.offset c) := by
  simp only [layer_offset,Frame.hi,Frame.r,Plan.move]
  omega

@[simp] theorem undo_translate (w : Site) (ω : ArrayEnv) :
    translate w (translate (-w) ω) = ω := by
  funext a
  simp [translate]

theorem small (p : Plan) (c : Cell) (a : Site) :
    a+p.offset c ∈ (p.move c).f.small ↔ a ∈ p.f.small := by
  simp only [Frame.small,mem_ofPred,Grid.layer_shift,lo,hi,show (p.move c).f.a = p.f.a from rfl,(p.aligned c).X,mem_Icc]
  change (_ ∧ _) ∧ |p.f.X a| ≤ (p.f.g.Λ:ℝ)+1 ↔ _
  exact and_congr (by omega) Iff.rfl

theorem box (h : p.Sized) (hp : p.f.g.Principal) (c : Cell) (a : Site) :
    a+p.offset c ∈ p.f.g.box c ↔ a ∈ p.f.g.box p.f.c := by
  have hv := h.good.grid
  have he := (hp.period hv p.f.c c).box hv p.f.c a
  rw [hp.shift hv] at he
  exact he

end LPP.PrefixMove
