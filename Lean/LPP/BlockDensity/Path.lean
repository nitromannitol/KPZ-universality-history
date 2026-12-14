module

public import LPP.BlockDensity.Track
public import LPP.BlockDensity.Active
import Mathlib.Tactic.Linarith

/-! # Fixed-block density bound under deterministic tube constraints -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.BlockDensity
open Layer

/-- The k counted layers after the initial cut r. -/
def block (r : ℤ) (k : ℕ) : Set Site := {v | r < layer v ∧ layer v ≤ r+k}

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {a b : Site}
  {k : ℕ} {r : ℤ} {S : Set Site} {ω η : ArrayEnv}

/-- A segment uses only the unrevealed sites inside the block. -/
def Inside (S : Set Site) (r : ℤ) (k : ℕ) (π : Path a b) : Prop :=
  ∀ l : ℤ, r < l → l ≤ r+k → site (station π l) l ∈ S

theorem Inside.sites_mem {π : Path a b} (h : Inside S r k π) (j : Fin k) :
    sites r (station π r) (steps π r k) j ∈ S := by
  rw [sites_steps]
  exact h _ (by omega) (by omega)

/-- With the weights outside S fixed, all changes of this path's
score come from the k counted layers. -/
theorem subtract_segment (hS : S ⊆ block r k) (d q : ℝ)
    (π : Path a b) (ha : layer a ≤ r) (hb : r+k ≤ layer b)
    (he : ∀ v, v ∉ S → ω v = η v) :
    π.centeredArrival ω d q - (∑ i, ω (sites r (station π r) (steps π r k) i)) =
    π.centeredArrival η d q - (∑ i, η (sites r (station π r) (steps π r k) i)) := by
  let J := Finset.Ioc (layer a) (layer b)
  let I := Finset.Ioc r (r+k)
  have hi : I ⊆ J := Finset.Ioc_subset_Ioc ha hb
  have hf : (∑ l ∈ J \ I, ω (site (station π l) l)) =
      ∑ l ∈ J \ I, η (site (station π l) l) := by
    apply Finset.sum_congr rfl
    intro l hl
    apply he
    intro hv
    exact (Finset.mem_sdiff.mp hl).2 (Finset.mem_Ioc.mpr (by
      simpa only [block,mem_ofPred,layer_site] using hS hv))
  rw [Finset.sum_sdiff_eq_sub hi,Finset.sum_sdiff_eq_sub hi] at hf
  rw [centeredArrival_sum,centeredArrival_sum,sites_sum,sites_sum]
  unfold J I at hf
  linarith only [hf]

variable {G H : Set ArrayEnv} {A : ℝ} {E : Set ℝ}

/-- The event can exclude infeasible samples. Its selected path can
depend on all weights, and the available starts are counted only at
the first cut of the block. -/
theorem path_density (hμ : ConditionB μ) (hk : Regular μ k)
    (hS : S ⊆ block r k) (I : Finset ℤ) (d q : ℝ) (hA : 0 < A)
    (hE : MeasurableSet E) (hG : Outside S G) (hH : MeasurableSet H)
    (V : ArrayEnv → ℝ)
    (h : ∀ ω ∈ H, V ω ∈ E ∧
      ∃ a b : Site, ∃ π : Path a b, layer a ≤ r ∧ r+k ≤ layer b ∧
        station π r ∈ I ∧ Inside S r k π ∧
        ∀ η ∈ H, (∀ v, v ∉ S → ω v = η v) →
          A * V ω - π.centeredArrival ω d q ≤ A * V η - π.centeredArrival η d q) :
    iid μ (G ∩ H) ≤ ENNReal.ofReal (bound μ k * 2^k * I.card * A) * volume E * iid μ G := by
  let ι := (Fin k → Bool) × I
  let u := fun j : ι => sites r j.2.val j.1
  have hcard : (Fintype.card ι:ℝ) = 2^k * (I.card:ℝ) := by
    simp [ι]
  rw [mul_assoc (bound μ k) (2^k) _,← hcard]
  refine active_density hμ hk u (fun _ => sites_injective ..) hA hE hG hH V ?_
  intro ω hω
  obtain ⟨hv,a,b,π,ha,hb,hi,hs,hp⟩ := h ω hω
  refine ⟨hv,⟨steps π r k,station π r,hi⟩,hs.sites_mem,?_⟩
  intro η hη he
  dsimp only [u]
  linarith only [subtract_segment hS d q π ha hb he,hp η hη he]

end LPP.BlockDensity
