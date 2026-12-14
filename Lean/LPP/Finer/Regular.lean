module

public import LPP.Finer.Scale
public import LPP.InnerBox.Proposition
public import LPP.PieceTest.Regularity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Reading the centered and shifted tests at the current level -/

@[expose] public section
noncomputable section
open Set MeasureTheory

namespace LPP.Finer
open InnerBox ReportGrid BlockDensity Frequency Walk Layer

def shifted (G : ℕ → Grid) (u : ℝ) (i : ℕ) (c : Cell) :=
  (G i).intercept c + u * (G i).W

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p C B u ρ : ℝ}
    {G : ℕ → Grid} {f : Frame} {i : ℕ} {ω : ArrayEnv}

structure Match (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (G : ℕ → Grid) (i : ℕ) (f : Frame) : Prop where
  grid : f.g = G i
  v : f.g.v = velocity μ p
  width : (f.g.W:ℝ) = W μ p i
  cost : f.A = F μ p i
  slope : f.d = Shape.slope μ p
  price : f.b = Shape.price μ p

theorem Match.regular (h : Match μ p G i f) (hf : f.Good) (ht : ρ*2^i ≤ f.m)
    (hm : ω ∉ PieceTest.miss μ p f.b₀ f.γ C B ρ G (shifted G u) i f.c)
    (o : Option Site) :
    Regular μ o ω (fun z => f.X z - u) f.d f.b f.A f.b₀ f.γ C B f.m
      (f.g.bottom f.c) (f.g.top f.c) := by
  simp only [PieceTest.miss,mem_ofPred,not_not] at hm
  specialize hm o
  rw [shifted,← h.grid,← h.v,← h.width,← h.cost,← h.slope,← h.price] at hm
  have he : x f.g.v (f.g.intercept f.c + u * f.g.W) f.g.W = fun z => f.X z-u := by
    funext z
    rw [f.X_eq,x,x,sub_add_eq_sub_sub,sub_div,mul_div_cancel_right₀ _ hf.grid.W_pos.ne']
  rw [he] at hm
  have hT := hf.grid.time
  unfold Grid.bottom Grid.top
  constructor
  · intro s t hl hs hu
    exact hm.upper s t (by omega) hs (by omega)
  intro x y hl hu hy
  exact hm.lower x y (by omega) (by omega) (ht.trans hy)

omit [IsProbabilityMeasure μ] in
theorem restrict {X : Site → ℝ} {C' B' : ℝ} {a b l r : ℤ} {o : Option Site}
    (h : Regular μ o ω X f.d f.b f.A f.b₀ f.γ C B f.m a b) (ha : a ≤ l) (hb : r ≤ b)
    (hC : C ≤ C') (hB : B' ≤ B) :
    Regular μ o ω X f.d f.b f.A f.b₀ f.γ C' B' f.m l r := by
  constructor
  · intro s t hl hs ht π hπ u hu w hw
    exact (h.upper s t (ha.trans hl) hs (ht.trans hb) π hπ u hu w hw).trans
      (add_le_add (sub_le_sub hC le_rfl) le_rfl)
  intro x y hl hr ht hx hy
  obtain ⟨π,hπ,hx',hy',he⟩ :=
    h.lower x y (ha.trans hl) (hr.trans hb) ht (hx.trans hB) (hy.trans hB)
  exact ⟨π,hπ,hx',hy',(neg_le_neg hC).trans he⟩

theorem Match.tests {C' : ℝ} (h : Match μ p G i f) (hf : f.Good)
    (ht : ρ*2^i ≤ f.m) (hC : C ≤ f.C₁) (hC' : C' ≤ f.C₀) (hB : f.R+3 ≤ B)
    (hm : ω ∉ PieceTest.miss μ p f.b₀ f.γ C B ρ G (shifted G 0) i f.c)
    (hs : ∀ u : ℝ, |u| = f.R ∨ |u| = 2*f.R →
      ω ∉ PieceTest.miss μ p f.b₀ f.γ C' 3 ρ G (shifted G u) i f.c)
    (o : Option Site) :
    f.Completion μ o ω ∧
    Regular μ o ω f.X f.d f.b f.A f.b₀ f.γ f.C₁ 2 f.m (f.g.bottom f.c) (f.g.top f.c) := by
  have hc := h.regular hf ht hm o
  simp only [sub_zero] at hc
  refine ⟨⟨restrict hc hf.times.1.le hf.times.2.2.2.2 hC hB,fun u hu => ?_⟩,
    restrict hc le_rfl le_rfl hC (by linarith only [hf.pos,hB])⟩
  exact restrict (h.regular hf ht (hs u hu) o) hf.times.1.le hf.times.2.2.2.2 hC' le_rfl

end LPP.Finer
