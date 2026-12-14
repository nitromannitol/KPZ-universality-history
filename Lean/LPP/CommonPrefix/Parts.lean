module

public import LPP.CommonPrefix.Single
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Clipping the table of seven intervals to a given path -/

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

/-- Left and right endpoints may be lateral contacts. At the right
we also allow the three named cuts used for comparisons. -/
structure Portion (p : Plan) (o : Option Site) (π : Trace) (u v : ℤ) : Prop where
  path : Valid o u v π
  left : p.bottom ≤ u
  time : u ≤ v
  right : v ≤ p.s₁
  start : |p.f.X (vertex π u)| ≤ p.f.g.D+1
  enters : u = p.bottom ∨ p.f.g.D-1 ≤ |p.f.X (vertex π u)|
  ends : v = p.s₀ ∨ v = p.t₃ ∨ v = p.s₁ ∨ p.f.g.D-1 ≤ |p.f.X (vertex π v)|

def First (p : Plan) (π : Trace) (u v : ℤ) :=
  Earns p.f π u v p.t₁ p.t₂ p.α p.β p.y₀

def Second (p : Plan) (π : Trace) (u v : ℤ) :=
  Earns p.f π u v p.s₀ p.f.l p.α p.β p.y₁

def Third (p : Plan) (π : Trace) (u v : ℤ) (i : Bool) :=
  Earns p.f π u v p.f.r p.t₃ p.α p.β (p.y₂ i)

theorem Portion.edges (h : p.Portion o π u v) (hg : p.Sized)
    (ha : p.bottom ≤ a) (hb : b ≤ p.t₃) (hc : b ≤ p.s₀ ∨ p.s₀ ≤ a) :
    Edges p.f π u v a b := by
  have := hg.times
  constructor
  · intro hu
    rw [mem_Ioo] at hu
    exact h.enters.resolve_left (by omega)
  intro hv
  rw [mem_Ioo] at hv
  exact ((h.ends.resolve_left (by omega)).resolve_left (by omega)).resolve_left (by omega)

theorem Portion.shorten (h : p.Portion o π u p.s₁) (ht : u ≤ p.t₃) (hg : p.Sized) :
    p.Portion o π u p.t₃ :=
  ⟨h.path.sub le_rfl hg.times.2.2.2.2.2.2.1.le,h.left,ht,hg.times.2.2.2.2.2.2.1.le,
    h.start,h.enters,Or.inr (Or.inl rfl)⟩

theorem Tested.first_three (h : p.Tested μ o ω) (hπ : p.Portion o π u v)
    (hM : 0 ≤ M) (hm : p.First π u v → p.f₀ ω ≤ M) :
    Piece p.f μ o ω π u v p.bottom p.s₀ 3 (p.C+(1+M)+p.C) := by
  have hg := h.size
  have ht := hg.times
  have hC : 0 ≤ p.C := by linarith only [hg.constant]
  have h₁ := h.initial.piece hg h.candidate (Or.inl (by omega)) hC hπ.path
  have h₂ := h.reward₀.single (μ := μ) hg h.candidate (Or.inl (by omega)) hπ.path
    (hπ.edges hg (by omega) (by omega) (Or.inl (by omega))) hM hm
  have h₃ := h.first.piece hg h.candidate (Or.inl (by omega)) hC hπ.path
  exact (h₁.join h₂ hg.good (by omega) (by omega) (by decide)).join h₃ hg.good
    (by omega) (by omega) (by decide)

variable {Q : ℝ}

def core (p : Plan) (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv) (u v : ℤ) :=
  if u < p.f.r ∧ p.f.l < v then p.f.beta μ o ω else 0

theorem Tested.center (h : p.Tested μ o ω) (hπ : p.Portion o π u v) :
    Piece p.f μ o ω π u v p.f.l p.f.r 1 (p.core μ o ω u v+p.C) := by
  unfold core
  split
  · obtain ⟨ξ,hc,hf⟩ := h.completion
    have ht := h.size.times
    exact middle h.size.good h.candidate hc hf h.size.above hπ.path
      (hπ.edges h.size (by omega) (by omega) (Or.inr (by omega)))
  have hC : 0 ≤ 0+p.C := by linarith only [h.size.constant]
  refine ⟨hC,?_⟩
  intro s t hs hst ht h₁ h₂ _ _
  obtain rfl : s = t := by omega
  exact zero h.size.good hC

theorem Tested.all_seven (h : p.Tested μ o ω) (hπ : p.Portion o π u v)
    (hM : 0 ≤ M) (hm : p.First π u v → p.f₀ ω ≤ M)
    (hN : 0 ≤ N) (hn : p.Second π u v → p.f₁ ω ≤ N)
    (hQ : 0 ≤ Q) (hq : ∀ i, p.Third π u v i → p.f₂ ω i ≤ Q) :
    Piece p.f μ o ω π u v p.bottom p.s₁ 7
      (p.C+(1+M)+p.C+(1+N)+(p.core μ o ω u v+p.C)+(1+Q)+1) := by
  have hg := h.size
  have ht := hg.times
  have h₁ := h.first_three hπ hM hm
  have h₂ := h.reward₁.single (μ := μ) hg h.candidate (Or.inl le_rfl) hπ.path
    (hπ.edges hg (by omega) (by omega) (Or.inr le_rfl)) hN hn
  have h₃ := h.center hπ
  have h₄ := h.paired hπ.path (hπ.edges hg (by omega) le_rfl (Or.inr (by omega))) hQ hq
  have h₅ := h.last.piece hg h.candidate (Or.inr (by omega)) zero_le_one hπ.path
  have g₂ := h₁.join h₂ hg.good (by omega) (by omega) (by decide)
  have g₃ := g₂.join h₃ hg.good (by omega) (by omega) (by decide)
  have g₄ := g₃.join h₄ hg.good (by omega) (by omega) (by decide)
  exact g₄.join h₅ hg.good (by omega) (by omega) (by decide)

end Plan
end LPP.CommonPrefix
