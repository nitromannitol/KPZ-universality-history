module

public import LPP.CommonPrefix.Parts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The two prefix bounds (10.4) and the cost of a missed reward -/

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

def penalty (p : Plan) (π : Trace) (u v : ℤ) :=
  p.f.b₀/2*|p.f.X (vertex π u)-p.f.X (vertex π v)|

def paid (p : Plan) (ω : ArrayEnv) (π : Trace) (u v : ℤ) :=
  (if p.First π u v then p.f₀ ω else 0) +
  (if p.Second π u v then p.f₁ ω else 0) +
  (if p.Third π u v false then p.f₂ ω false else
    if p.Third π u v true then p.f₂ ω true else 0)

theorem Sized.penalty_nonneg (h : p.Sized) (π : Trace) (u v : ℤ) :
    0 ≤ p.penalty π u v := mul_nonneg (half_pos h.good.rate).le (abs_nonneg _)

theorem Sized.room (h : p.Sized) :
    4*p.C+11+7*p.f.γ*(p.f.g.D+1)+p.B₀ ≤ p.B ∧ 3*p.C+p.B₀+2 ≤ p.B := by
  have hh : p.f.γ ≤ 1 := by linarith only [h.good.tilt.2,h.rate]
  have hp := mul_le_mul_of_nonneg_right hh (by linarith only [h.D] : 0 ≤ p.f.g.D+1)
  unfold B
  constructor <;> linarith only [hp,h.D,h.large,h.constant,h.old]

theorem Tested.sum (h : p.Tested μ o ω) (hπ : p.Portion o π u v) :
    p.f.score μ o ω u v π ≤ p.paid ω π u v + p.core μ o ω u v +
      4*p.C+10+7*p.f.γ*(p.f.g.D+1) - p.penalty π u v := by
  let M := if p.First π u v then p.f₀ ω else 0
  let N := if p.Second π u v then p.f₁ ω else 0
  let Q := if p.Third π u v false then p.f₂ ω false else
    if p.Third π u v true then p.f₂ ω true else 0
  have hg := h.size.F_pos.le
  have hM : 0 ≤ M := by unfold M; split; exact hg.trans h.lower₀; rfl
  have hN : 0 ≤ N := by unfold N; split; exact hg.trans h.lower₁; rfl
  have hQ : 0 ≤ Q+1 := by
    have hf : 0 ≤ Q := by
      unfold Q
      split_ifs
      · exact hg.trans (h.lower₂ false)
      · exact hg.trans (h.lower₂ true)
      · rfl
    positivity
  have hq (i : Bool) (hi : p.Third π u v i) : p.f₂ ω i ≤ Q+1 := by
    have ha := (abs_le.mp (h.diff i false)).2
    have hb := (abs_le.mp (h.diff i true)).2
    unfold Q
    split_ifs
    · linarith only [ha]
    · linarith only [hb]
    cases i <;> contradiction
  have he := (h.all_seven hπ hM (fun e => by simp [M,e])
    hN (fun e => by simp [N,e]) hQ hq).conclude h.size.good
      (by decide) hπ.left hπ.time hπ.right hπ.start
  change _ ≤ M+N+Q+_+_+_+_ - _
  unfold penalty
  linarith only [he,h.size.constant]

def Complete (p : Plan) (π : Trace) (u v : ℤ) :=
  p.First π u v ∧ p.Second π u v ∧ ∃ i, p.Third π u v i

theorem Tested.paid_le (h : p.Tested μ o ω) (π : Trace) (u v : ℤ) :
    p.paid ω π u v + p.core μ o ω u v ≤ p.total μ o ω + 1 -
      (if p.Complete π u v then 0 else p.F₀) := by
  have hm : p.core μ o ω u v ≤ p.f.beta μ o ω := by
    unfold core
    split
    · rfl
    exact h.size.good.beta_nonneg μ o ω
  have hp := h.size.F_pos
  have hd := (abs_le.mp (h.diff true false)).2
  unfold paid total
  rw [Complete,Bool.exists_bool]
  split_ifs <;> first | tauto | linarith only [hm,hp,hd,h.lower₀,h.lower₁,h.lower₂ false]

theorem Tested.upper (h : p.Tested μ o ω) (hπ : p.Portion o π u v) :
    p.B₀+p.f.score μ o ω u v π ≤ p.total μ o ω+p.B-p.penalty π u v -
      (if p.Complete π u v then 0 else p.F₀) := by
  linarith only [h.sum hπ,h.paid_le π u v,h.size.room.1]

theorem Tested.first_loss (h : p.Tested μ o ω) (hπ : p.Portion o π u p.s₀)
    (hf : ¬ p.First π u p.s₀) :
    p.B₀+p.f.score μ o ω u p.s₀ π ≤ p.B := by
  have he := (h.first_three hπ le_rfl (fun e => (hf e).elim)).conclude h.size.good
    (by decide) hπ.left hπ.time le_rfl hπ.start
  have hp := h.size.penalty_nonneg π u p.s₀
  unfold penalty at hp
  linarith only [h.size.room.1,he,hp,h.size.constant]

end Plan
end LPP.CommonPrefix
