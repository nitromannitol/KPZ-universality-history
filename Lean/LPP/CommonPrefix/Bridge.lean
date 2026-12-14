module

public import LPP.CommonPrefix.Sum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Attaining rewards and joining competitors through the cuts -/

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

variable {x y z : Site}

/-- A feasible journey, with its actual scaled score bounded from below. -/
def Leg (p : Plan) (μ : Measure ℝ) (o : Option Site) (ω : ArrayEnv)
    (x y : Site) (M : ℝ) : Prop :=
  ∃ π, Connects o x y π ∧ M ≤ p.f.score μ o ω (layer x) (layer y) π

theorem Leg.join (h : p.Leg μ o ω x y M) (h' : p.Leg μ o ω y z N) :
    p.Leg μ o ω x z (M+N) := by
  obtain ⟨π,hπ,he⟩ := h
  obtain ⟨τ,hτ,hf⟩ := h'
  refine ⟨_,hπ.splice hτ,?_⟩
  rw [Frame.score,Walk.energy_splice _ _ _ _ _ _ hπ.time hτ.time (hπ.last.trans hτ.first.symm)]
  exact add_le_add he hf

theorem Leg.mark (h : p.Leg μ none ω x y M) (hg : p.Sized)
    (ho : Candidate p.f.g p.f.c o) (ht : layer y ≤ p.f.l ∨ p.f.r ≤ layer x) :
    p.Leg μ o ω x y M := by
  obtain ⟨π,hπ,he⟩ := h
  have hs := clean hg.good ho ht
  refine ⟨π,⟨hπ.time,hs.valid.mpr hπ.valid,hπ.first,hπ.last⟩,?_⟩
  rw [Frame.score,hs.energy]
  exact he

theorem Tested.middle (h : p.Tested μ o ω)
    (hx : layer x = p.f.l) (hy : layer y = p.f.r) (h₁ : |p.f.X x| ≤ 2)
    (h₂ : |p.f.X y| ≤ 2) :
    p.Leg μ o ω x y (p.f.beta μ o ω-p.C) := by
  obtain ⟨ξ,hc,hf⟩ := h.completion
  obtain ⟨π,hπ,_,he⟩ := hc.lower h.size.good hf hx hy h₁ h₂
  exact ⟨π,hπ,(sub_le_sub le_rfl h.size.below).trans he⟩

theorem reward_leg {w : ℝ} (hg : p.Sized) (ho : Candidate p.f.g p.f.c o)
    (ht : b ≤ p.f.l ∨ p.f.r ≤ a)
    (hh : 0 < prize p.f ω a b p.α (p.center a w)) :
    ∃ x y : Site, layer x = a ∧ layer y = b ∧ p.Window w x ∧ p.Window w y ∧
      p.Leg μ o ω x y (prize p.f ω a b p.α (p.center a w)) := by
  let y := p.center a w
  have hn : ∃ x z : Site, ∃ π : Path x z, layer x = a ∧ layer z = b ∧
      Stays (tube p.f.g.v y p.f.g.W p.α) π := by
    by_contra he
    exact (not_le.mpr hh) (freeMax_le hg.good.grid.W_pos le_rfl
      (fun x z π hx hz hp => (he ⟨x,z,π,hx,hz,hp⟩).elim))
  obtain ⟨x,z,π,hx,hz,hp⟩ := hn
  obtain ⟨x',z',τ,hx',hz',hs,he⟩ :=
    freeMax_attained p.f.d p.f.b p.f.A ω hg.good.grid.W_pos hx hz hp
  refine ⟨x',z',hx',hz',hg.tube_window (hs τ.visits_start),
    hg.tube_window (hs τ.visits_end),Leg.mark ?_ hg ho (by rwa [hx',hz'])⟩
  refine ⟨station τ,⟨layer_mono τ.le,Walk.station_valid τ,station_first τ le_rfl,
    station_last τ le_rfl⟩,?_⟩
  exact le_of_eq (he.trans (Walk.energy_station μ ω p.f.d p.f.b p.f.A τ).symm)

/-- These lower bounds on the ordinary intervals are all that is needed
to construct the competitors. The inner connection is supplied by β. -/
structure Links (p : Plan) (μ : Measure ℝ) (ω : ArrayEnv) : Prop where
  initial : ∀ x y, layer x = p.bottom → layer y = p.t₁ → |p.f.X x| ≤ 1 →
    p.Window 0 y → p.Leg μ none ω x y (-p.C)
  first : ∀ x y, layer x = p.t₂ → layer y = p.s₀ → p.Window 0 x → p.Window 0 y →
    p.Leg μ none ω x y (-p.C)
  last : ∀ i x y, layer x = p.t₃ → layer y = p.s₁ → p.Window (p.side i) x →
    p.Window (p.side i) y → p.Leg μ none ω x y (-1)

end Plan
end LPP.CommonPrefix
