module

public import LPP.Priced.StripBasic
public import LPP.BlockDensity.Tube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A priced maximum constrained to a deterministic set of sites, §7.4 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.LocalKernel
open Layer Priced BlockDensity
open scoped Classical



/-- The spatial strip includes both endpoints of the restricted path. -/
def tube (v c W D : ℝ) : Set Site := {z | |x v c W z| ≤ D}

def Stays (U : Set Site) {a b : Site} (π : Path a b) : Prop :=
  ∀ ⦃z : Site⦄, π.Visits z → z ∈ U

variable {U V : Set Site} {a b z : Site} {π : Path a b} {τ : Path b z}

theorem Stays.mono (h : Stays U π) (hu : U ⊆ V) : Stays V π := fun _ hv => hu (h hv)

theorem stays_append : Stays U (π.append τ) ↔ Stays U π ∧ Stays U τ := by
  have he (u : Site) : (π.append τ).Visits u ↔ π.Visits u ∨ τ.Visits u := by
    have h : b ∈ insert z τ.departureSites := τ.visits_iff_mem_insert.mp τ.visits_start
    simp only [Path.visits_iff_mem_insert,Path.departureSites_append,Finset.mem_insert,
      Finset.mem_union] at h ⊢
    by_cases h' : u = b
    · subst u
      tauto
    tauto
  exact ⟨fun h => ⟨fun u hu => h ((he u).mpr (.inl hu)),fun u hu => h ((he u).mpr (.inr hu))⟩,
    fun ⟨h₁,h₂⟩ u hu => ((he u).mp hu).elim (fun e => h₁ e) (fun e => h₂ e)⟩

def scores (X : Prices) (s t : ℤ) (U : Set Site) (d q : ℝ) (ω : ArrayEnv) : Set ℝ :=
  {y | ∃ i ∈ X.input, ∃ j ∈ X.output, ∃ π : Path (site i s) (site j t),
    Stays U π ∧ y = X.P i + π.centeredArrival ω d q + X.Q j}

/-- The real representative is used only when a path exists. -/
def value (X : Prices) (s t : ℤ) (U : Set Site) (d q : ℝ) (ω : ArrayEnv) : ℝ :=
  sSup (scores X s t U d q ω)

def Reach (X : Prices) (s t : ℤ) (U : Set Site) : Prop :=
  ∃ i ∈ X.input, ∃ j ∈ X.output, ∃ π : Path (site i s) (site j t), Stays U π

/-- An optimizer of the restricted problem in U stays inside V. -/
def InnerHit (X : Prices) (s t : ℤ) (U V : Set Site) (d q : ℝ) (E : Set ℝ) : Set ArrayEnv :=
  {ω | value X s t U d q ω ∈ E ∧ value X s t U d q ω ∈ scores X s t (U ∩ V) d q ω}

variable {s t i j : ℤ} {X : Prices} {d q : ℝ} {ω : ArrayEnv}

theorem scores_finite (X : Prices) (s t : ℤ) (U : Set Site) (d q : ℝ) (ω : ArrayEnv) :
    (scores X s t U d q ω).Finite := by
  let J := Σ i : ↥X.input, Σ j : ↥X.output, Path (site i s) (site j t)
  refine (Set.finite_range (fun u : J =>
    X.P u.1 + u.2.2.centeredArrival ω d q + X.Q u.2.1)).subset ?_
  rintro y ⟨i,hi,j,hj,π,_,rfl⟩
  exact ⟨⟨⟨i,hi⟩,⟨j,hj⟩,π⟩,rfl⟩

theorem le_value (d q : ℝ) (ω : ArrayEnv) (hi : i ∈ X.input) (hj : j ∈ X.output)
    {π : Path (site i s) (site j t)} (hπ : Stays U π) :
    X.P i + π.centeredArrival ω d q + X.Q j ≤ value X s t U d q ω :=
  le_csSup (scores_finite ..).bddAbove ⟨i,hi,j,hj,π,hπ,rfl⟩

theorem Reach.attained (h : Reach X s t U) (d q : ℝ) (ω : ArrayEnv) :
    value X s t U d q ω ∈ scores X s t U d q ω := by
  obtain ⟨i,hi,j,hj,π,hπ⟩ := h
  exact Set.Nonempty.csSup_mem ⟨_,i,hi,j,hj,π,hπ,rfl⟩ (scores_finite ..)

theorem value_le (h : Reach X s t U) {y : ℝ}
    (h' : ∀ i ∈ X.input, ∀ j ∈ X.output, ∀ π : Path (site i s) (site j t),
      Stays U π → X.P i + π.centeredArrival ω d q + X.Q j ≤ y) :
    value X s t U d q ω ≤ y := by
  obtain ⟨i,hi,j,hj,π,hπ,he⟩ := h.attained d q ω
  exact he.le.trans (h' i hi j hj π hπ)

theorem innerHit_iff {E : Set ℝ} :
    ω ∈ InnerHit X s t U V d q E ↔
    ∃ i ∈ X.input, ∃ j ∈ X.output, ∃ π : Path (site i s) (site j t),
      Stays (U ∩ V) π ∧ X.P i + π.centeredArrival ω d q + X.Q j ∈ E ∧
      ∀ k ∈ X.input, ∀ l ∈ X.output, ∀ τ : Path (site k s) (site l t),
        Stays U τ → X.P k + τ.centeredArrival ω d q + X.Q l ≤
          X.P i + π.centeredArrival ω d q + X.Q j := by
  constructor
  · rintro ⟨he,i,hi,j,hj,π,hπ,hv⟩
    exact ⟨i,hi,j,hj,π,hπ,hv ▸ he,fun _ hk _ hl _ hτ =>
      (le_value d q ω hk hl hτ).trans hv.le⟩
  rintro ⟨i,hi,j,hj,π,hπ,he,hmax⟩
  have h₁ := hπ.mono inter_subset_left
  have hv := le_antisymm (value_le ⟨i,hi,j,hj,π,h₁⟩ hmax) (le_value d q ω hi hj h₁)
  exact ⟨hv.symm ▸ he,i,hi,j,hj,π,hπ,hv⟩

end LPP.LocalKernel
