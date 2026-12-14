module

public import LPP.TerminalRoute.Sum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The two contact cuts and the prefix charge on their overlap -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

/-- The central score is measured between contact cuts from (10.3). -/
structure Cross (p : CommonPrefix.Plan) (o : Option Site) (π : Trace) (u v : ℤ) : Prop where
  valid : Valid o u v π
  left : p.bottom ≤ u
  time : u ≤ v
  right : v ≤ p.f.g.top p.f.c
  bound : |X p π u| ≤ p.f.g.D+1
  first : u = p.bottom ∨ p.f.g.D-1 ≤ |X p π u|
  last : v = p.f.g.top p.f.c ∨ p.f.g.D-1 ≤ |X p π v|

theorem cross_of_contact (h : p.Sized) (ht : p.f.g.top p.f.c < t)
    (hv : Valid o s t π) (hc : Contact p.f.g p.f.c π s t u v) : Cross p o π u v := by
  have h₂ := (div_le_one h.good.grid.W_pos).mpr h.good.width
  have he : v ≤ p.f.g.top p.f.c := by simpa using hc.exit.2.1
  refine ⟨hv.sub hc.start hc.stop,by simpa [CommonPrefix.Plan.bottom] using hc.entry.1,
    hc.middle,he,?_,?_,?_⟩
  · rcases hc.entry_face with h|h
    · exact h.2.trans (le_add_of_nonneg_right zero_le_one)
    exact h.2.1.trans (add_le_add le_rfl h₂)
  · rcases hc.entry_face with h|h
    · exact Or.inl (by simpa [CommonPrefix.Plan.bottom] using h.1)
    exact Or.inr ((sub_le_self _ zero_le_one).trans h.1.le)
  rcases hc.exit_face (he.trans_lt ht) with h|h
  · exact Or.inl (by simpa using h.1)
  exact Or.inr ((sub_le_sub le_rfl h₂).trans h.2.le)

def coeff (r : Targets.Frame) := (2*(r.p.N:ℝ)+1)*r.ξ

theorem Sized.coeff_nonneg (h : Sized p r) : 0 ≤ coeff r :=
  mul_nonneg (by positivity) h.suffix.pos.le

theorem Cross.earlier (hc : Cross p o π u v) (ht : p.Tested μ o ω)
    (hs : u ≤ s) (hs' : s ≤ v) (hr : s ≤ p.s₁) (hw : s = v ∨ s = p.s₁) :
    p.B₀ + p.f.score μ o ω u s π ≤ p.total μ o ω + p.B -
      p.f.b₀/2*|X p π u - X p π s| := by
  have hp : p.Portion o π u s := by
    refine ⟨hc.valid.sub le_rfl hs',hc.left,hs,hr,hc.bound,hc.first,?_⟩
    right; right
    rcases hw with rfl|he
    · have ht' := ht.size.times
      exact Or.inr (hc.last.resolve_left (by omega))
    exact Or.inl he
  exact (ht.upper hp).trans (sub_le_self _
    (by split <;> first | exact le_rfl | exact ht.size.F_pos.le))

theorem Cross.later (hc : Cross p o π u v) (h : Sized p r) (ht : p.Tested μ o ω)
    (hs : u ≤ s) (hs' : s ≤ v) (hr : p.s₁ ≤ s) (he : s = u ∨ s = p.s₁) :
    Portion p π s v ∧ p.f.score μ o ω s v π = p.f.score μ none ω s v π := by
  have hg := h.early.times
  have hh := clean h.early.good ht.candidate (Or.inr (by omega : p.f.r ≤ s) :
    v ≤ p.f.l ∨ p.f.r ≤ s)
  refine ⟨⟨hh.valid.mp (hc.valid.sub hs le_rfl),hr,hs',hc.right,?_,hc.last⟩,hh.energy ..⟩
  rcases he with rfl|he
  · exact Or.inr (hc.first.resolve_left (by omega))
  exact Or.inl he

theorem Cross.bridge (hc : Cross p o π u v) (h : Sized p r) (ht : p.Tested μ o ω)
    (hv : p.s₁ ≤ v) :
    ∃ s, u ≤ s ∧ Portion p π s v ∧ p.f.score μ o ω u v π ≤
      p.total μ o ω + p.B + 1 - coeff r*|X p π s| + p.f.score μ none ω s v π := by
  have hu := (mul_le_mul_of_nonneg_left
    (hc.bound.trans (add_le_add h.early.large le_rfl)) h.coeff_nonneg).trans h.fee
  have h₀ : 0 ≤ p.total μ o ω := by
    unfold CommonPrefix.Plan.total
    linarith only [ht.lower₀,ht.lower₁,ht.lower₂ false,h.early.F_pos,
      h.early.good.beta_nonneg μ o ω]
  by_cases hu' : p.s₁ ≤ u
  · obtain ⟨hp,he⟩ := hc.later h ht le_rfl hc.time hu' (Or.inl rfl)
    exact ⟨u,le_rfl,hp,by linarith only [hu,h₀,h.early.B_pos,he]⟩
  have hu' := le_of_not_ge hu'
  obtain ⟨hp,he⟩ := hc.later h ht hu' hv le_rfl (Or.inr rfl)
  refine ⟨p.s₁,hu',hp,?_⟩
  have h₁ := hc.earlier ht hu' hv le_rfl (Or.inr rfl)
  have h₂ : |X p π p.s₁| ≤ |X p π u| + |X p π u - X p π p.s₁| := by
    rw [abs_sub_comm (X p π u),add_comm]
    simpa using (abs_sub_le (X p π p.s₁) (X p π u) 0)
  have h₃ : coeff r ≤ p.f.b₀/2 := by
    unfold coeff
    linarith only [h.tilt,h.early.good.rate]
  have h₄ : p.f.score μ o ω u v π =
      p.f.score μ o ω u p.s₁ π + p.f.score μ o ω p.s₁ v π :=
    Walk.energy_add μ o ω p.f.d p.f.b p.f.A π hu' hv
  linarith only [h₁,he,h₄,hu,h.early.old,
    mul_le_mul_of_nonneg_left h₂ h.coeff_nonneg,
    mul_le_mul_of_nonneg_right h₃ (abs_nonneg (X p π u - X p π p.s₁))]

end LPP.TerminalRoute
