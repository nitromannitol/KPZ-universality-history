module

public import LPP.CommonPrefix.Confine
public import LPP.Rectangles.Additive
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The scaled additive rectangle on the communicating window -/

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

open ReportMarks (Data)
variable {z : Data} {t₀ : ℤ} {x y : Site} {P₀ : ℝ} {i : Bool}

def cut (p : Plan) (s : ℤ) (w : ℝ) (i : ℤ) := p.Window w (site i s)

/-- The second function gives the relative output heights. -/
def Matrix (p : Plan) (μ : Measure ℝ) (ω : ArrayEnv) (s t : ℤ)
    (w : ℝ) (A B : ℤ → ℝ) : Prop :=
  ∀ i j, p.cut s w i → p.cut t w j →
    (∃ π : Trace, Valid none s t π ∧ π s = i ∧ π t = j ∧
      A i+B j ≤ p.f.score μ none ω s t π) ∧
    ∀ π : Trace, Valid none s t π → π s = i → π t = j →
      p.f.score μ none ω s t π ≤ A i+B j

variable {w : ℝ} {A B : ℤ → ℝ} {m n : ℤ} {I J : Finset ℤ}

theorem leg_le (hl : p.Leg μ none ω (site m s) (site n t) M) :
    site m s ≤ site n t := by
  obtain ⟨π,hπ,_⟩ := hl
  obtain ⟨τ,_⟩ := hπ.valid.path hπ.time
  simpa only [hπ.vertex_first,hπ.vertex_last] using τ.le

theorem matrix_of_additive (hg : p.Sized)
    (hc : ∀ i j, p.cut s w i → p.cut t w j → site i s ≤ site j t)
    (hi : ∀ i, p.cut s w i → i ∈ I) (hj : ∀ j, p.cut t w j → j ∈ J)
    (h : Rectangles.AdditiveOn ω p.f.d p.f.b s t I J) (μ : Measure ℝ) :
    ∃ A B, p.Matrix μ ω s t w A B := by
  obtain ⟨A,B,h⟩ := h
  refine ⟨fun i => A i/p.f.A,fun j => B j/p.f.A,?_⟩
  intro i j h₁ h₂
  have ha := hc i j h₁ h₂
  have he := h i (hi i h₁) j (hj j h₂) ha
  rw [← add_div,← he]
  constructor
  · obtain ⟨π,hπ⟩ := exists_arrival_geodesic ω ha
    have hπ' := (π.isGeodesic_iff_arrival ω).mpr hπ
    have hu := Walk.energy_station μ ω p.f.d p.f.b p.f.A π
    have hv := Walk.station_valid π
    have hfirst := station_first π le_rfl
    have hlast := station_last π le_rfl
    simp only [layer_site] at hu hv hfirst hlast
    exact ⟨station π,hv,hfirst,hlast,le_of_eq ((congrArg (· / p.f.A)
      (K_eq_geodesic_score ω p.f.d p.f.b ha hπ')).trans hu.symm)⟩
  intro π hπ ha' hb'
  have ht : s ≤ t := by simpa only [layer_site] using layer_mono ha
  obtain ⟨τ,_,hτ⟩ := hπ.ordinary ht μ ω p.f.d p.f.b p.f.A
  rw [Frame.score,hτ]
  have hk := centeredArrival_le_K ω p.f.d p.f.b τ
  subst i j
  exact div_le_div_of_nonneg_right hk hg.cost.le

theorem Matrix.option (h : p.Matrix μ ω s t w A B) (hg : p.Sized)
    (ho : Candidate p.f.g p.f.c o) (ht : t ≤ p.f.l ∨ p.f.r ≤ s)
    (hm : p.cut s w m) (hn : p.cut t w n) :
    (∃ π : Trace, Valid o s t π ∧ π s = m ∧ π t = n ∧
      A m+B n ≤ p.f.score μ o ω s t π) ∧
    ∀ π : Trace, Valid o s t π → π s = m → π t = n →
      p.f.score μ o ω s t π ≤ A m+B n := by
  have hc := clean hg.good ho ht
  simpa only [hc.valid,Frame.score,hc.energy] using h m n hm hn

end Plan
end LPP.CommonPrefix
