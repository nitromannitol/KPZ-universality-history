module

public import LPP.CommonPrefix.Result
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Matching the two experiments at every descendant of the given cell -/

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

open Refinements (View)
variable [IsProbabilityMeasure μ] {p' : Plan} {w : Site} {z' : Data}
    {P₀' δ q : ℝ} {V : View} {Z : ArrayEnv → Data} {g : Grid} {d : Cell}

theorem Compared.matches (h : p.Compared p' μ w (Z ω) z' t₀ V P₀ P₀' δ q)
    (hZ : Measurable Z) (hg : g.Valid) (hw : g.Period w)
    (hx : g.cell d ⊆ p.f.g.cell p.f.c)
    (hy : ∀ x ∈ g.cell d, x+w ∈ p'.f.g.cell p'.f.c) :
    (p.readout μ t₀ hZ).Matches V μ δ q g d w ω z' := by
  have hc : Candidate p.f.g p.f.c none := by simp [Candidate]
  have ha (x : Site) (hs : x ∈ g.sites d) : Candidate p.f.g p.f.c (some x) := by
    simpa [Candidate] using hx (hg.mem_sites.mp hs)
  refine ⟨(h.compares none hc).accepts hZ (h.decides none hc),?_,?_,?_⟩
  · intro hb
    change _ ↔ p.point μ t₀ (Z ω) ∈ g.cell d
    constructor
    · rintro ⟨y,hs,hm⟩
      have hs' : y-w ∈ g.cell d := (hw.cell hg d (y-w)).mp (by
        rw [sub_add_cancel]
        exact hg.mem_sites.mp hs)
      have he := (h.ordinary hb (hx hs') (hy _ hs')).mp (by simpa using hm)
      exact he.symm ▸ hs'
    intro hs
    exact ⟨_,hg.mem_sites.mpr ((hw.cell hg _ _).mpr hs),
      (h.ordinary hb (hx hs) (hy _ hs)).mpr rfl⟩
  · exact fun x hs => (h.compares _ (ha x hs)).accepts hZ (h.decides _ (ha x hs))
  exact fun _ hs hb => h.success hb (hx (hg.mem_sites.mp hs)) (hy _ (hg.mem_sites.mp hs))

theorem Compared.descendant {c : Cell}
    (h : p.Compared (p.move c) μ (p.offset c) (Z ω) z' t₀ V P₀ P₀' δ q)
    (hZ : Measurable Z) (hg : g.Valid) (hr : g.Refines p.f.g)
    (hp : p.f.g.Principal) (hd : g.ancestor p.f.g d = p.f.c) :
    (p.readout μ t₀ hZ).Matches V μ δ q g d (p.offset c) ω z' := by
  have hv := (h.compares none (by simp [Candidate])).left.tested.size.good.grid
  have hw : p.f.g.Period (p.offset c) := hp.period hv _ _
  have hx := hr.cell_subset hg hv d
  rw [hd] at hx
  apply h.matches hZ hg (hr.period hw) hx
  intro x hu
  have he := (hw.cell hv _ _).mpr (hx hu)
  rw [offset,hp.shift hv] at he
  exact he

end Plan
end LPP.CommonPrefix
