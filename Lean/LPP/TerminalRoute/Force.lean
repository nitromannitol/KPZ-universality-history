module

public import LPP.TerminalRoute.Cuts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Every optimizer must collect every suffix reward -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

theorem Sized.allowance (h : Sized p r) :
    2*p.B₀ + p.B + 25*r.B + 2*r.p.N + 3 < r.F₀ := by
  have hr := mul_nonneg (by linarith only [h.suffix.budget] : 0 ≤ r.B)
    (Nat.cast_nonneg (α := ℝ) r.p.N)
  linarith only [hr,h.gain,h.suffix.budget,h.cost,h.early.room.2,h.early.constant,
    Nat.cast_nonneg (α := ℝ) r.p.N]

theorem Sized.total_ge (h : Sized p r) (hw : ω ∈ r.S) :
    r.F₀ ≤ r.totalFree (-1) ω := by
  have he : r.totalFree (-1) ω =
      ∑ i ∈ Finset.range (r.p.N+1), free r ω i (-1) := rfl
  rw [he]
  refine le_trans (free_ge hw le_rfl (by norm_num : |(-1:ℝ)| = 1))
    (Finset.single_le_sum (f := fun i => free r ω i (-1)) ?_ (Finset.mem_range.mpr (Nat.lt_succ_self r.p.N)))
  exact fun i hi => le_trans (by linarith only [h.suffix.floor] : 0 ≤ r.F₀)
    (free_ge hw (Nat.le_of_lt_succ (Finset.mem_range.mp hi)) (by norm_num))

theorem total_nonneg (ht : p.Tested μ o ω) : 0 ≤ p.total μ o ω := by
  unfold CommonPrefix.Plan.total
  linarith only [ht.lower₀,ht.lower₁,ht.lower₂ false,ht.size.F_pos,
    ht.size.good.beta_nonneg μ o ω]

def threshold (p : CommonPrefix.Plan) (r : Targets.Frame) (μ : Measure ℝ)
    (o : Option Site) (ω : ArrayEnv) := p.total μ o ω + r.totalFree (-1) ω - 25*r.B

theorem threshold_one (h : Sized p r) (hw : ω ∈ r.S) (ht : p.Tested μ o ω) :
    1 < threshold p r μ o ω := by
  unfold threshold
  linarith only [h.total_ge hw,total_nonneg ht,h.allowance,h.early.B_pos,h.early.old,
    Nat.cast_nonneg (α := ℝ) r.p.N]

theorem Cross.force (hc : Cross p o π u v) (h : Sized p r) (hw : ω ∈ r.S)
    (ht : p.Tested μ o ω)
    (hl : threshold p r μ o ω ≤ 2*p.B₀ + p.f.score μ o ω u v π) :
    All r π p.s₁ (p.f.g.top p.f.c) := by
  unfold threshold at hl
  have hv : p.s₁ ≤ v := by
    by_contra! hh
    have he := hc.earlier ht hc.time le_rfl hh.le (Or.inl rfl)
    have hn := mul_nonneg (half_pos h.early.good.rate).le (abs_nonneg (X p π u-X p π v))
    linarith only [hl,he,hn,h.total_ge hw,h.allowance,h.early.old,
      Nat.cast_nonneg (α := ℝ) r.p.N]
  obtain ⟨s,_,hp,hs⟩ := hc.bridge h ht hv
  have ha := hp.sum (μ := μ) h hw
  have hh : All r π s v := by
    by_contra hn
    rw [ite_eq_right hn] at ha
    unfold coeff at hs
    linarith only [hs,ha,hl,h.allowance]
  intro j hj
  obtain ⟨σ,hσ,h₁,h₂,h₃⟩ := hh j hj
  exact ⟨σ,hσ,hp.left.trans h₁,h₂.trans hp.right,h₃⟩

open ReportMarks (Data)

theorem all_of_comparison {z z' : Data} {t₀ : ℤ} {P₀ ZY : ℝ} (h : Sized p r)
    (hw : z'.2 ∈ r.S) (ht : p.Tested μ o z'.2) (he : p.f.g.top p.f.c < 0)
    (hv : Valid o t₀ 0 π)
    (hc : Comparison μ o z z' t₀ p.f.g p.f.c p.f.d p.f.b p.f.A P₀ ZY p.B₀ 0 π)
    (hl : threshold p r μ o z'.2 ≤ value μ o z' t₀ p.f.d p.f.b p.f.A ZY 0 π) :
    All r π p.s₁ (p.f.g.top p.f.c) := by
  rcases hc with hc|⟨u,v,hc,hP,hR,hv'⟩
  · exact ((threshold_one h hw ht).not_ge (hl.trans hc.2)).elim
  apply (cross_of_contact h.early he hv hc).force h hw ht
  unfold InnerBox.Frame.score
  linarith only [hl,hv',hR,(abs_le.mp hP).2]

end LPP.TerminalRoute
