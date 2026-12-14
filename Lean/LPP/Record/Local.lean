module

public import LPP.Slab.HighTubeBasic
public import LPP.Slab.Localization
public import LPP.Profile.ReflectionBasic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # When two samples give the same centered increment, p. 79 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Record
open Stationary Directional Shape Profile LowerTail Slab

open Landscape Tube

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p q ρ L A : ℝ}
    {T j : ℤ} {s t : State} {w : ℕ}

/-- The update rule together with a full set of directional limits. -/
def RegularSample (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ) (s : State) : Prop :=
  DirectedState μ p s ∧ ∀ x y : Site,
    Tendsto (fun z => passageTo (weights s) x z - passageTo (weights s) y z)
      (contactFilter μ p) (𝓝 (increment s x y))

theorem regular_sample_ae (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    {ν : ProbabilityMeasure State} (hν : RecoveringLaw (iidLaw μ) ν)
    (hd : ∀ᵐ s ∂(ν : Measure State), DirectedState μ p s) :
    ∀ᵐ s ∂(ν : Measure State), RegularSample μ p s :=
  hd.and (stationary_limit hμ hp hν hd)

private theorem above_eq (he : ∀ v : Site, T ≤ v.2 → weights s v = weights t v)
    (i : ℤ) (z : Site) : passageTo (weights s) (i,T) z = passageTo (weights t) (i,T) z := by
  unfold passageTo
  split
  · exact le_antisymm (passage_mono_on _ fun v hv _ => (he v hv.2).le)
      (passage_mono_on _ fun v hv _ => (he v hv.2).ge)
  · rfl

/-- No weights strictly below the terminal row are needed to determine
the increments on that row. -/
theorem terminal_eq (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hs : RegularSample μ p s) (ht : RegularSample μ p t)
    (he : ∀ v : Site, T ≤ v.2 → weights s v = weights t v) (i j : ℤ) :
    increment s (i,T) (j,T) = increment t (i,T) (j,T) := by
  have h := hs.1.ray_tendsto hμ hp 0
  have h₁ := (hs.2 (i,T) (j,T)).comp h
  have h₂ := (ht.2 (i,T) (j,T)).comp h
  simp only [Function.comp_def,above_eq he] at h₁
  exact tendsto_nhds_unique h₁ h₂

/-- Compare a recovering prefix with a second sample on the same sites. -/
theorem prefix_le {γ : ℕ → Site} (hγ : RecoveringPath s γ)
    (ht : ∀ v, Update v t) (n : ℕ)
    (he : ∀ i < n, weights s (γ i) ≤ weights t (γ i)) :
    increment s (γ 0) (γ n) ≤ increment t (γ 0) (γ n) := by
  induction n with
  | zero => simp [increment]
  | succ n ih =>
    rw [← increment_add s _ (γ n),← increment_add t _ (γ n),(hγ n).2]
    exact add_le_add (ih fun i hi => he i (by omega))
      ((he n (by omega)).trans (step_le (ht _) (hγ n).1))

theorem localized_le (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hs : RegularSample μ p s) (ht : RegularSample μ p t)
    (hT : 0 < T) (hw : 0 < w) (hl : Localized p q ρ T j A w L s)
    (he : ∀ v : Site, T ≤ v.2 → weights s v = weights t v)
    (hlo : ∀ v ∈ highRegion T 0 ρ L w, weights s v ≤ weights t v) :
    centered p q 0 (j,T) s ≤ centered p q 0 (j,T) t := by
  let γ := ray s 0
  have hγ : RecoveringPath s γ := recovering_ray hs.1.1 0
  obtain ⟨n,y,hy,hm,_⟩ := recovering_entrance_piece hs.1 hT hγ rfl q
  have htube (i : ℕ) (hi : i < n+1) : γ i ∈ highRegion T 0 ρ L w := by
    have hx := (hl.2 γ hγ rfl i (fun k hk => hm k (hk.trans hi)))
    have hn : 0 ≤ (γ i).2 := by
      obtain ⟨a,_⟩ := ray_prefix hs.1.1 0 i
      exact a.le.2
    refine ⟨hn,hm i hi,?_⟩
    rw [Int.cast_zero,sub_zero]
    exact (div_le_iff₀ (Nat.cast_pos.mpr hw)).mp hx
  have hv := prefix_le hγ ht.1.1 (n+1) fun i hi => hlo _ (htube i hi)
  rw [hy] at hv
  unfold centered
  refine sub_le_sub ?_ le_rfl
  rw [← increment_add s _ (y,T),← increment_add t _ (y,T),terminal_eq hμ hp hs ht he]
  exact add_le_add hv le_rfl

theorem localized_eq (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p)
    (hs : RegularSample μ p s) (ht : RegularSample μ p t)
    (hT : 0 < T) (hw : 0 < w) (hl : Localized p q ρ T j A w L s)
    (hl' : Localized p q ρ T j A w L t)
    (he : ∀ v : Site, T ≤ v.2 → weights s v = weights t v)
    (hlo : ∀ v ∈ highRegion T 0 ρ L w, weights s v = weights t v) :
    centered p q 0 (j,T) s = centered p q 0 (j,T) t :=
  le_antisymm (localized_le hμ hp hs ht hT hw hl he fun v hv => (hlo v hv).le)
    (localized_le hμ hp ht hs hT hw hl' (fun v hv => (he v hv).symm) fun v hv => (hlo v hv).ge)

end LPP.Record
