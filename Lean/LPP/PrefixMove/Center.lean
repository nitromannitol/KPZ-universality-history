module

public import LPP.PrefixMove.Safe
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Nearest stations and translation of the three rewards -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.PrefixMove
open BlockDensity InnerBox BoundaryData ReportGrid CommonPrefix
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {p : Plan} {c : Cell} {o : Option Site} {ω η : ArrayEnv}
    {w a b : Site} {π : Trace} {s t u : ℤ}

open Layer RewardTubes
variable {z y y' : ℝ}

theorem rounded_move (v y W : ℝ) (w : Site) (s : ℤ) (z : ℝ) :
    rounded v (adj v w y) W (s+layer w) z = rounded v y W s z := by
  have he : line v (origin (adj v w y) W z) (s+layer w) = line v (origin y W z) s + w.1 := by
    rw [line,line,← nearest_add_int]
    congr 1
    unfold adj origin
    rw [Int.cast_add]
    ring
  rw [rounded,rounded,he,site_add,coord]

theorem center (p : Plan) (c : Cell) (s : ℤ) (z : ℝ) :
    (p.move c).center (s+layer (p.offset c)) z =
      adj p.f.g.v (p.offset c) (p.center s z) := by
  have he : (p.move c).f.g.intercept (p.move c).f.c =
      adj p.f.g.v (p.offset c) (p.f.g.intercept p.f.c) := (p.aligned c).intercept
  rw [Plan.center,Plan.center,he]
  change Reward.intercept p.f.g.v _ p.f.g.W _ _ = _
  rw [Reward.intercept,Reward.intercept,rounded_move]
  unfold origin adj
  ring

theorem rewarded (hp : p.Sized) (c : Cell) (s t : ℤ) (y y' : ℝ) (ω : ArrayEnv) :
    (p.move c).Rewarded ω (s+layer (p.offset c)) (t+layer (p.offset c))
      (adj p.f.g.v (p.offset c) y) (adj p.f.g.v (p.offset c) y') ↔
      p.Rewarded (translate (p.offset c) ω) s t y y' := by
  rw [Plan.Rewarded,(p.aligned c).intercept]
  exact reward_iff _ hp.good.grid.W_pos _

theorem reward₀ (hp : p.Sized) (c : Cell) (ω : ArrayEnv) :
    (p.move c).Rewarded ω (p.move c).t₁ (p.move c).t₂ (p.move c).y₀ (p.move c).y₀ ↔
      p.Rewarded (translate (p.offset c) ω) p.t₁ p.t₂ p.y₀ p.y₀ := by
  rw [Plan.y₀,t₁,(p.aligned c).t₂,center]
  exact rewarded hp c _ _ _ _ _

theorem reward₁ (hp : p.Sized) (c : Cell) (ω : ArrayEnv) :
    (p.move c).Rewarded ω (p.move c).s₀ (p.move c).f.l (p.move c).y₁ (p.move c).y₁ ↔
      p.Rewarded (translate (p.offset c) ω) p.s₀ p.f.l p.y₁ p.y₁ := by
  rw [Plan.y₁,(p.aligned c).s₀,l,center]
  exact rewarded hp c _ _ _ _ _

theorem reward₂ (hp : p.Sized) (c : Cell) (ω : ArrayEnv) :
    (p.move c).Rewarded ω (p.move c).f.r (p.move c).t₃
      ((p.move c).y₂ false) ((p.move c).y₂ true) ↔
      p.Rewarded (translate (p.offset c) ω) p.f.r p.t₃ (p.y₂ false) (p.y₂ true) := by
  rw [Plan.y₂,Plan.y₂,r,(p.aligned c).t₃,center,center]
  exact rewarded hp c _ _ _ _ _

end LPP.PrefixMove
