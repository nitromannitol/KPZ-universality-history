module

public import LPP.TerminalRoute.Law
public import LPP.StrictCut.Exterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The actual fresh region and the support of the suffix event -/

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

open Priced RewardTrial

def fresh (p : CommonPrefix.Plan) : Set Site := p.f.g.box p.f.c ∩ layers p.s₁ (top p)

namespace Sized
variable (h : Sized p r)
include h

theorem reward_layers (hj : j ≤ r.p.N) :
    layers (r.p.start j) (r.p.stop j) ⊆ layers p.s₁ (top p) :=
  fun _ hx => ⟨(h.limits hj).1.trans_lt hx.1,hx.2.trans (h.limits hj).2⟩

theorem link_layers (hj : j < r.p.N) :
    layers (r.p.stop j) (r.p.start (j+1)) ⊆ layers p.s₁ (top p) :=
  fun _ hx => ⟨((h.limits hj.le).1.trans (h.suffix.time.reward_lt j).le).trans_lt hx.1,
    hx.2.trans ((h.suffix.time.reward_lt _).le.trans (h.limits hj).2)⟩

theorem mem_fresh {x' : Site} (ht : x' ∈ layers p.s₁ (top p)) (hx : |p.f.X x'| ≤ p.f.g.D) :
    x' ∈ fresh p := by
  have he : p.bottom ≤ p.s₁ := by have := h.early.times; omega
  exact ⟨⟨he.trans_lt ht.1,ht.2,hx⟩,ht⟩

theorem fresh_region : RouteScale.Fresh r.p (fresh p) := by
  constructor
  · intro j hj a ha
    refine h.mem_fresh (h.reward_layers hj ha.2) ?_
    obtain ⟨y,hy,hc⟩ := mem_iUnion₂.mp ha.1
    simp only [Finset.mem_insert,Finset.mem_singleton] at hy
    rcases hy with rfl|rfl
    · linarith only [h.tube hj (by norm_num : |(-1:ℝ)| = 1) hc]
    linarith only [h.tube hj (by norm_num : |(1:ℝ)| = 1) hc]
  intro j hj σ hσ a ha
  refine h.mem_fresh (h.link_layers hj ha.2) ?_
  have hl : |x r.p.v (r.p.linkOrigin σ j) r.p.W a| ≤ r.p.g := ha.1
  have he := h.suffix.space
  rw [Routes.Plan.linkOrigin,x_origin _ _ _ he.width,h.coord] at hl
  linarith only [(abs_sub_abs_le_abs_sub ..).trans hl,he.abs_center hσ j,he.z_max hj.le,h.margin]

theorem reads_S : Reads (layers p.s₁ (top p)) r.S := by
  refine ⟨r.measurable_S,?_⟩
  intro ω η he
  have hr (j : ℕ) (hj : j ≤ r.p.N) : ω ∈ r.reward j ↔ η ∈ r.reward j := by
    have ha : Reads (layers (r.p.start j) (r.p.stop j)) (r.reward j) := Reward.reads_success ..
    exact ha.2 _ _ fun a hm => he _ (h.reward_layers hj hm)
  have hl (j : ℕ) (hj : j < r.p.N) : ω ∈ r.link j ↔ η ∈ r.link j :=
    (r.reads_link j).2 _ _ fun a hm => he _ (h.link_layers hj hm)
  constructor
  · exact fun hx => ⟨fun j hj => (hr j hj).mp (hx.1 j hj),fun j hj => (hl j hj).mp (hx.2 j hj)⟩
  exact fun hx => ⟨fun j hj => (hr j hj).mpr (hx.1 j hj),fun j hj => (hl j hj).mpr (hx.2 j hj)⟩

theorem difference_congr {η : ArrayEnv} (he : ∀ a ∈ layers p.s₁ (top p), ω a = η a)
    (P Q : ℤ → ℝ) : r.difference P Q ω = r.difference P Q η := by
  have hh (σ : ℝ) : r.p.V σ P Q r.d r.q ω = r.p.V σ P Q r.d r.q η := by
    apply Routes.Plan.V_congr
    intro a _ ha
    rw [h.begin,h.finish] at ha
    exact he a ha
  rw [Targets.Frame.difference,Targets.Frame.difference,hh,hh]

end Sized
end LPP.TerminalRoute
