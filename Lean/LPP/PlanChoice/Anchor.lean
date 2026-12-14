module

public import LPP.PlanChoice.Frame
public import LPP.PlanChoice.Proposition
public import LPP.BoundaryTest.Band
public import LPP.CommonPrefix.Align
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # One anchor for every translated exterior test at a record level -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open InnerBox ReportGrid LowerTail Slab CommonPrefix

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]
    {p₀ p₁ p α B K z η b₀ γ C₀ R C₁ C B₀ σ L ε m δ D₀ Dmax : ℝ}
    {l₀ l i : ℕ} {T₀ : ℤ} {G : ℕ → Grid} {q : Plan}

/-- The reporting window and its old boundary allowance depend on the
grid multiplier and stay fixed when the band radii vary. -/
def window (l : ℕ) (Lbase : ℝ) := (2:ℝ)^l/2 + 4 + Lbase

theorem window_eq {g : Grid} (hΛ : g.Λ = 2^l) (Lbase : ℝ) :
    BoundaryData.radius g Lbase = window l Lbase := by
  rw [BoundaryData.radius,hΛ,Int.cast_pow,Int.cast_ofNat,window]

theorem window_large {Lbase : ℝ} (h : 0 < Lbase) (l : ℕ) : 1 ≤ window l Lbase := by
  unfold window
  linarith only [h,show (0:ℝ) ≤ 2^l by positivity]

/-- At a fixed grid, the numerical parameters of all the cell plans are
identical. The tests themselves use their translated center. -/
structure Anchor (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (G : ℕ → Grid) (i : ℕ) (q : Plan) (K z η b₀ γ C₀ R C₁ C B₀ σ L ε m δ : ℝ) : Prop where
  base : q.f = gridFrame μ p i (G i) (0,0) η b₀ γ C₀ R C₁
  constant : q.C = C
  old : q.B₀ = B₀
  offset : q.z₀ = z
  chosen : ∀ c, Chosen μ (q.move c) σ (L+1) ε m δ
  bound : 1 ≤ K
  center : q.z₀ ∈ Ioo (0:ℝ) (1/4)
  room : 2*q.C+2*q.f.γ ≤ q.f.b₀*(q.f.g.D-2)
  span : 10*(K+1) ≤ (q.f.g.Λ:ℝ)
  aux : ∀ c, 9/10 ≤ (iid μ).real
    {u | Auxiliary (q.move c).f.X (chosen c).size.good.cuts K q.z₀ u}
  margin : η*(G i).T ≤ 2*(q.f.a:ℝ)
  matched : ∀ c, Finer.Match μ p G i (q.move c).f
  cell : ∀ c, (q.move c).f.c = c
  radius : L ≤ q.f.g.D+2

namespace Anchor

variable (h : Anchor μ p G i q K z η b₀ γ C₀ R C₁ C B₀ σ L ε m δ)
include h

theorem moved (c : Cell) : (q.move c).f = gridFrame μ p i (G i) c η b₀ γ C₀ R C₁ := by
  simp only [Plan.move,h.base]
  rfl

theorem grid (c : Cell) : (q.move c).f.g = G i := (h.matched c).grid

theorem range (c : Cell) : η/2*2^i ≤ (q.move c).f.m := by rw [h.moved]; exact le_rfl

theorem allowance {Lbase Cfull : ℝ} (he : B₀ = BoundaryData.bound Cfull γ (window l Lbase))
    (hΛ : (G i).Λ = 2^l) :
    q.B₀ = BoundaryData.bound Cfull γ (BoundaryData.radius (G i) Lbase) := by
  rw [h.old,he,window_eq hΛ]

end Anchor

/-- All choices are uniform over the record heights. Only the anchor
itself depends on the grid and the label. -/
theorem anchors (hμ : ConditionB μ) (hp₀ : (∫ x, x ∂μ) < p₀)
    (hI : p₀ ≤ p₁) (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B)
    (ha : AuxChoice μ p₀ p₁ α B K z η l₀ T₀) (hl : l₀ ≤ l)
    (hf : FrameBounds l b₀ γ C₀ R C₁ (L+1) C D₀)
    (hL : 1 ≤ L) (hB₀ : 0 ≤ B₀) (hD : D₀ ≤ Dmax)
    (hσ : 0 < σ) (he : 0 < ε) :
    ∃ (m δ : ℝ) (N : ℤ), 0 < m ∧ 0 < δ ∧ 0 < N ∧
      ∀ p ∈ Icc p₀ p₁, ∀ (G : ℕ → Grid) (i : ℕ), N ≤ (2:ℤ)^i →
      IsRecord μ p (dyadic_pos i) α B → (G i).Valid → (G i).T = 2^i →
      (G i).v = Walk.velocity μ p → (G i).W = width μ p (dyadic_pos i) →
      (G i).Λ = 2^l → (G i).D ∈ Icc D₀ Dmax →
      ∃ q : Plan, Anchor μ p G i q K z η b₀ γ C₀ R C₁ C B₀ σ L ε m δ := by
  have hγ : γ ∈ Ioc (0:ℝ) 1 := ⟨hf.tilt.1,by linarith only [hf.tilt.2,hf.rate.2]⟩
  obtain ⟨m,δ,T₁,hm,hδ,hT₁,hs⟩ := choose (L := L+1) hμ hp₀ hI hα hB ha.offset hσ hf.rate.1 hγ
    hf.size hB₀ (zero_le_one.trans (hf.large.trans hD)) (by linarith only [hL]) he
  obtain ⟨T₂,_,hw⟩ := width_large hμ hp₀ hI 2
  refine ⟨m,δ,max T₁ (max T₀ T₂),hm,hδ,hT₁.trans_le (le_max_left ..),?_⟩
  intro p hp G i ht hrec hg hT hv hW hΛ hr
  simp only [max_le_iff] at ht
  have h₀ : T₀ ≤ (G i).T := hT.symm ▸ ht.2.1
  have hvel : |(G i).v| ≤ 1 := by
    have hv' := Directional.fraction_mem (Contact.ρ_pos hμ (hp₀.trans_le hp.1))
    rw [hv,Walk.velocity,abs_of_pos hv'.1]
    exact hv'.2.le
  have hwidth : 2 ≤ ((G i).W:ℝ) := by rw [hW]; exact (hw p hp (dyadic_pos i) ht.2.2).le
  have hfit := hf.fits ha.rate hg hwidth hvel (ha.floor.trans h₀) hT hΛ hr.1 hr.2 hv hW
  obtain ⟨τ,sr,a,β,F₀,Y,hq⟩ := hs p hp (dyadic_pos i) ht.1 hrec
  let f := fun c => gridFrame μ p i (G i) c η b₀ γ C₀ R C₁
  let q := make (f (0,0)) τ sr a β z C B₀ Dmax F₀ Y
  have hplan (c : Cell) : Chosen μ (q.move c) σ (L+1) ε m δ := hq _ (hfit c)
  have hmarg := ha.margin hg h₀
  refine ⟨q,rfl,rfl,rfl,rfl,hplan,ha.size,ha.offset,hf.room_at hr.1,ha.span hl hΛ,?_,
    hmarg.low,match_frame hv hW,fun _ => rfl,?_⟩
  · intro c
    have htest := ha.test p hp (f c) (hfit c).good h₀
    apply htest
    · change IsRecord μ p hg.time α B
      simp only [hT]; exact hrec
    · exact hv
    · change (G i).W = width μ p hg.time
      simp only [hT]; exact hW
    exact hmarg.high
  change L ≤ (G i).D+2
  linarith only [hr.1,hf.room]

end LPP.PlanChoice

