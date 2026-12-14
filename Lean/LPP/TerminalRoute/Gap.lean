module

public import LPP.TerminalRoute.Slack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The left and right route differences strictly bracket the bin -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

open ReportMarks (Data)

variable {t₀ i l : ℤ} {P₀ ZY : ℝ} {z z' : Data} {e : Bool} {a' b' : Site}

variable {L : Bool → ℤ → ℝ}

variable {ZF ZG z₀ ℓ : ℝ}

def val (r : Targets.Frame) (ω : ArrayEnv) (P Q : ℤ → ℝ) (e : Bool) :=
  r.p.V (sign e) P Q r.d r.q ω / r.A

theorem Sized.attained_sub (h : Sized p r) (hw : ω ∈ r.S)
    (P Q Q' : ℤ → ℝ) (e : Bool) :
    ∃ y : Site, layer y = r.p.stop r.p.N ∧ y ∈ r.p.reward (sign e) r.p.N ∧
      (Q y.1-Q' y.1)/p.f.A ≤ val r ω P Q e - val r ω P Q' e := by
  have hs := h.suffix
  obtain ⟨x,y,τ,ha,hb,hτ,hv⟩ := Routes.Plan.V_attained hs.time hs.space.width
    (RouteScale.whole_of_mem hs hw (sign_abs e)) P Q' r.d r.q ω
  have hy := (hτ τ.visits_end).1 r.p.N le_rfl ⟨(hs.time.reward_lt _).le.trans hb.ge,hb.le⟩
  have hu := Routes.Plan.le_V hs.time hs.space.width P Q r.d r.q ω ha hb hτ
  refine ⟨y,hb,hy,?_⟩
  rw [val,val,hv,← sub_div,← h.scale]
  exact div_le_div_of_nonneg_right (by linarith only [hu]) hs.long.le

theorem Sized.val_shift (h : Sized p r) (hw : ω ∈ r.S) (P Q Q' : ℤ → ℝ) (e : Bool)
    (C : ℝ) (hc : ∀ y : Site, layer y = r.p.stop r.p.N → y ∈ r.p.reward (sign e) r.p.N →
      Q y.1-Q' y.1 = C) : val r ω P Q e = val r ω P Q' e + C/p.f.A := by
  obtain ⟨x,hx,ha,h₁⟩ := h.attained_sub hw P Q Q' e
  obtain ⟨y,hy,hb,h₂⟩ := h.attained_sub hw P Q' Q e
  rw [hc _ hx ha] at h₁
  rw [← neg_sub,hc _ hy hb,neg_div] at h₂
  linarith only [h₁,h₂]

namespace Two
variable (h : Two p r μ o z z' t₀ P₀ ZF ZG k z₀ ℓ)
include h

theorem left_gap (L : Bool → ℤ → ℝ) :
    binStart p k ZF ZG z₀ + ℓ/p.f.A <
      V p r z z'.2 P₀ ZF 0 L false - V p r z z'.2 P₀ ZG k L false := by
  obtain ⟨y,hy,ha,h₁⟩ := h.left.size.attained_sub h.left.event (offsets p L)
    (price p z P₀ ZF 0) (price p z P₀ ZG k) false
  exact (h.left_price hy ha).trans_le h₁

theorem right_gap (L : Bool → ℤ → ℝ) :
    V p r z z'.2 P₀ ZF 0 L true - V p r z z'.2 P₀ ZG k L true <
      binStart p k ZF ZG z₀ := by
  obtain ⟨y,hy,ha,h₁⟩ := h.left.size.attained_sub h.left.event (offsets p L)
    (price p z P₀ ZG k) (price p z P₀ ZF 0) true
  rw [← neg_sub,neg_div] at h₁
  change -( _ ) ≤ V p r z z'.2 P₀ ZG k L true - V p r z z'.2 P₀ ZF 0 L true at h₁
  linarith only [h₁,h.right_price hy ha]

end Two
end LPP.TerminalRoute
