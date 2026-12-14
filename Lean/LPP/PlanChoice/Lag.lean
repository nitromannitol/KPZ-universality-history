module

public import LPP.Finer.Nested
public import LPP.ReportRadius.Ordered
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # A uniform lag for hiding a principal descendant -/

@[expose] public section
noncomputable section
open Set MeasureTheory Filter
open scoped Classical Topology

namespace LPP.PlanChoice
open ReportGrid ReportRadius InnerBox

variable {f : Frame} {g : Grid} {c : Cell} {η : ℝ}

/-- Descendant boxes can be indexed by the observed site, without choosing a
representative of the coarser cell. -/
theorem small_locate (hf : f.Good) (hg : g.Valid) (hn : g.Nested f.g)
    (ht : 2*g.T ≤ f.a) (hw : g.D*g.W ≤ (f.g.W:ℝ)/2)
    {x : Site} (hx : x ∈ f.g.cell f.c) :
    g.box (g.locate x) ⊆ f.small ∧ g.cell (g.locate x) ⊆ f.small :=
  Finer.nested_small hf hg hn ((hn.toRefines.locate hg hf.grid x).trans hx) ht hw

/-- One lag suffices for every coarse frame and every cell in the
corresponding principal level. The lower bound on the margin allows
the rounding loss for ⌊ηT⌋. -/
theorem small_lag (D : ℝ) (hη : 0 < η) :
    ∃ m : ℕ, 0 < m ∧ ∀ {μ : Measure ℝ} [IsProbabilityMeasure μ]
      {p : ℝ} {P Q : Finset ℕ} {J l j : ℕ} {R ξ : ℝ},
      Hierarchy μ p P Q J l j D R ξ → ∀ v : ℝ, ∀ i : ℕ, i+m < P.card →
      let G := ordered μ p P J l j D R v
      ∀ f : Frame, f.Good → f.g = G i → η*(G i).T ≤ 2*(f.a:ℝ) →
        2*(G (i+m)).T ≤ f.a ∧ (G (i+m)).D*(G (i+m)).W ≤ ((G i).W:ℝ)/2 ∧
        (∀ c, (G (i+m)).ancestor (G i) c = f.c →
          (G (i+m)).box c ⊆ f.small ∧ (G (i+m)).cell c ⊆ f.small) ∧
        (∀ x ∈ (G i).cell f.c, (G (i+m)).box ((G (i+m)).locate x) ⊆ f.small) := by
  obtain ⟨m,hm,hstep⟩ := descendant_lag D (half_pos hη)
  refine ⟨m,hm,?_⟩
  intro μ _ p P Q J l j R ξ h v i hi G f hf he ha
  obtain ⟨ht,hw⟩ := hstep h v i hi
  have ht' : 2*(G (i+m)).T ≤ f.a := by
    have hu : (⌊η/2*(G i).T⌋:ℝ) ≤ (f.a:ℝ) :=
      (Int.floor_le _).trans (by linarith only [ha])
    exact ht.trans (Int.cast_le.mp hu)
  refine ⟨ht',hw,?_⟩
  have hg : (G (i+m)).Valid := h.valid_at v hi
  have hn : (G (i+m)).Nested f.g := he.symm ▸ h.nested_at v hi (by omega : i < i+m)
  have hw' : (G (i+m)).D*(G (i+m)).W ≤ (f.g.W:ℝ)/2 := by rw [he]; exact hw
  constructor
  · intro c hc
    exact Finer.nested_small hf hg hn (by rw [he]; exact hc) ht' hw'
  intro x hx
  exact (small_locate hf hg hn ht' hw' (x := x) (by rw [he]; exact hx)).1

end LPP.PlanChoice

