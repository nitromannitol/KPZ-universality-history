module

public import LPP.ReportMartingale.Charged
public import LPP.Finer.Regular
public import LPP.Finer.Gap
import Mathlib.Tactic.Linarith

/-! # The six current controls in the upper-density estimate -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.ReportMartingale
open ReportGrid Stationary ReportAges ReportRadius Frequency InnerBox
open Reports ReportLaw ReportMarks TestLayers BlockDensity

/-- The center and side tests may have different constants. -/
structure Controls where
  b₀ : ℝ
  γ : ℝ
  R : ℝ
  ρ : ℝ
  center : ℝ
  side : ℝ

namespace Controls

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p K δ η : ℝ}
  {ν : ProbabilityMeasure State} {n k i : ℕ} {P : Finset ℕ} {G : ℕ → Grid}
  {g : Grid} {σ : State} {f : Frame} {H : ℕ → Cell → Set ArrayEnv}

def offset (R : ℝ) (a : Fin 6) : ℝ :=
  if a = 2 then R else if a = 3 then -R else if a = 4 then 2*R else -(2*R)

theorem offset_covers {u R : ℝ} (h : |u| = R ∨ |u| = 2*R) :
    ∃ a : Fin 6, a ≠ 0 ∧ a ≠ 1 ∧ offset R a = u := by
  rcases le_total 0 u with hu|hu
  · rw [abs_of_nonneg hu] at h
    rcases h with h|h
    · exact ⟨2,by decide,by decide,h.symm⟩
    exact ⟨4,by decide,by decide,h.symm⟩
  rw [abs_of_nonpos hu] at h
  rcases h with h|h
  · exact ⟨3,by decide,by decide,by change -R = u; linarith⟩
  exact ⟨5,by decide,by decide,by change -(2*R) = u; linarith⟩

variable (d : Controls)

/-- Entry zero is the complement of the strip event. Entry one tests the
center. The remaining entries control the two pairs of side windows. -/
def events (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)
    (G : ℕ → Grid) (H : ℕ → Cell → Set ArrayEnv) (a : Fin 6) :=
  if a = 0 then Finer.missed H
  else if a = 1 then PieceTest.miss μ p d.b₀ d.γ d.center (d.R+3) d.ρ G (Finer.shifted G 0)
  else PieceTest.miss μ p d.b₀ d.γ d.side 3 d.ρ G (Finer.shifted G (offset d.R a))

theorem measurable (hm : ∀ i c, MeasurableSet (H i c)) (a : Fin 6) (i : ℕ) (c : Cell) :
    MeasurableSet (d.events μ p G H a i c) := by
  unfold events
  split
  · exact (hm i c).compl
  split <;> exact (PieceTest.reads_miss ..).1

theorem rare (h₀ : Rare μ ν g n k K 10 (levelFailure μ G P 1 δ (Finer.missed H)))
    (hc : Rare μ ν g n k K 10 (levelFailure μ G P 1 δ
      (PieceTest.miss μ p d.b₀ d.γ d.center (d.R+3) d.ρ G (Finer.shifted G 0))))
    (hs : ∀ u : ℝ, Rare μ ν g n k K 10 (levelFailure μ G P 1 δ
      (PieceTest.miss μ p d.b₀ d.γ d.side 3 d.ρ G (Finer.shifted G u))))
    (a : Fin 6) : Rare μ ν g n k K 10 (levelFailure μ G P 1 δ (d.events μ p G H a)) := by
  unfold events
  split
  · exact h₀
  split
  · exact hc
  exact hs _

structure Fits (f : Frame) (i : ℕ) : Prop where
  slope : f.b₀ = d.b₀
  tilt : f.γ = d.γ
  radius : f.R = d.R
  time : d.ρ*2^i ≤ f.m
  center : d.center ≤ f.C₁
  side : d.side ≤ f.C₀

theorem apply_current (hf : f.Good) (h : Finer.Match μ p G i f) (hd : d.Fits f i)
    (hc : (G i).locate (chosen k σ) = f.c)
    (ht : σ ∈ current G k Finset.univ (d.events μ p G H) i) :
    f.Completion μ none (actual 0 σ).2 ∧
    Walk.Regular μ none (actual 0 σ).2 f.X f.d f.b f.A f.b₀ f.γ f.C₁ 2 f.m
      (f.g.bottom f.c) (f.g.top f.c) ∧ (actual 0 σ).2 ∈ H i f.c := by
  have hv (a : Fin 6) := ht a (Finset.mem_univ _)
  simp only [hc,events] at hv
  have hm := hv 0
  simp only [↓reduceIte,Finer.missed,mem_compl_iff,not_not] at hm
  suffices h : f.Completion μ none (actual 0 σ).2 ∧
      Walk.Regular μ none (actual 0 σ).2 f.X f.d f.b f.A f.b₀ f.γ f.C₁ 2 f.m
        (f.g.bottom f.c) (f.g.top f.c) from ⟨h.1,h.2,hm⟩
  apply h.tests hf hd.time hd.center hd.side (by rw [hd.radius])
  · rw [hd.slope,hd.tilt]
    exact hv 1
  intro u hu
  rw [hd.radius] at hu
  obtain ⟨a,ha,ha',rfl⟩ := offset_covers hu
  rw [hd.slope,hd.tilt]
  simpa only [ha,ha',↓reduceIte] using hv a

end Controls
end LPP.ReportMartingale
