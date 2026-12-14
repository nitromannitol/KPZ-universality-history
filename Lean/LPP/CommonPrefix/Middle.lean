module

public import LPP.CommonPrefix.Estimate
public import LPP.Walk.Clean
public import LPP.ReportGrid.Nested
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The inner interval, including partial traversals -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

/-- A cut strictly inside an interval must lie near a lateral face. -/
def Edges (f : Frame) (π : Trace) (u v a b : ℤ) : Prop :=
  (u ∈ Ioo a b → f.g.D-1 ≤ |f.X (vertex π u)|) ∧
  (v ∈ Ioo a b → f.g.D-1 ≤ |f.X (vertex π v)|)

theorem endpoints (h : Edges f π u v a b) (hst : s < t) (h₁ : a ≤ s) (h₂ : t ≤ b)
    (h₃ : s = u ∨ s = a) (h₄ : t = v ∨ t = b) :
    (s = a ∨ f.g.D-1 ≤ |f.X (vertex π s)|) ∧
    (t = b ∨ f.g.D-1 ≤ |f.X (vertex π t)|) := by
  constructor
  · by_cases h' : s = a
    · exact Or.inl h'
    have := h₃.resolve_right h'
    subst s
    exact Or.inr (h.1 ⟨by omega,by omega⟩)
  by_cases h' : t = b
  · exact Or.inl h'
  have := h₄.resolve_right h'
  subst t
  exact Or.inr (h.2 ⟨by omega,by omega⟩)

theorem zero (hg : f.Good) (hM : 0 ≤ M) :
    Estimate f 1 M (f.X (vertex π s)) (f.X (vertex π s)) (f.score μ o ω s s π) := by
  apply Estimate.one hg
  simpa [Frame.score,energy,Walk.arrival] using
    add_nonneg hM (mul_nonneg hg.tilt.1 (abs_nonneg (f.X (vertex π s))))

theorem clean (hg : f.Good) (ho : Candidate f.g f.c o) (h : t ≤ f.l ∨ f.r ≤ s) :
    Walk.Clean o s t := by
  intro z hz ht
  have h₁ := (hg.marks (ho z hz)).1.1
  have h₂ := hg.margin
  rw [mem_Icc] at h₁
  rw [mem_Ioc] at ht
  unfold Frame.lo Frame.hi at h₁
  omega

theorem away (hg : f.Good)
    (h : s = f.l ∨ s = f.r ∨ f.g.D-1 ≤ |f.X (vertex π s)|) :
    vertex π s ∉ f.large := by
  rintro ⟨ht,hx⟩
  rw [Walk.layer_vertex,mem_Icc] at ht
  have hh := hg.times
  rcases h with h|h|h
  · omega
  · omega
  linarith only [hg.wide,hg.twenty,h,hx]

theorem middle (hg : f.Good) (ho : Candidate f.g f.c o) (hc : f.Completion μ o ξ)
    (hf : f.Filling ξ ω) (hC : f.C₂ ≤ M)
    (hπ : Valid o u v π) (he : Edges f π u v f.l f.r) :
    Piece f μ o ω π u v f.l f.r 1 (f.beta μ o ω+M) := by
  have hM : 0 ≤ M := by
    have := hg.center
    have := hg.tilt.1
    have := hg.rate
    have := hg.twenty
    exact le_trans (by unfold Frame.C₂; positivity) hC
  have hn := add_nonneg (hg.beta_nonneg μ o ω) hM
  refine ⟨hn,?_⟩
  intro s t hs hst ht h₁ h₂ h₃ h₄
  rcases hst.eq_or_lt with rfl|hlt
  · exact zero hg hn
  obtain ⟨h₅,h₆⟩ := endpoints he hlt h₁ h₂ h₃ h₄
  apply Estimate.one hg
  exact (hc.upper hg ho hf (hπ.sub hs ht) h₁ hlt.le h₂
    (away hg (h₅.imp_right Or.inr)) (away hg (Or.inr h₆))).trans
    (add_le_add (sub_le_sub (add_le_add le_rfl hC) le_rfl) le_rfl)

end LPP.CommonPrefix
