module

public import LPP.Annulus.Track
public import LPP.Directional.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # A recovering prefix witnesses the local geodesic test, p. 111 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

theorem station_deviation {u : Site} {r : ℝ} (hr : 0 < r) :
    |(u.1:ℝ)-fraction r*(layer u:ℝ)| ≤ |(u.1:ℝ)-r*u.2| := by
  have he : (u.1:ℝ)-fraction r*(layer u:ℝ) = ((u.1:ℝ)-r*u.2)/(r+1) := by
    simp only [fraction,layer,Int.cast_add]
    field_simp
    ring
  rw [he,abs_div,abs_of_pos (by positivity : 0 < r+1)]
  exact div_le_self (abs_nonneg _) (by linarith)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p p₀ p₁ r z : ℝ}
    {s : State} {m j : ℤ} {n : ℕ}

theorem track_of_localized (hs : DirectedState μ p s) (hr : 0 < r)
    (hm : 0 < m) (hn : (n:ℤ) ≤ m) (hw : 0 < width μ p hm)
    (hl : Localized p (price μ p) r m j (costScale μ p hm) (width μ p hm) z s) :
    weights s ∈ track 0 n (fraction r) (z*width μ p hm) := by
  let γ := ray s 0
  have hγ : RecoveringPath s γ := recovering_ray hs.1 0
  have h₀ : γ 0 = 0 := rfl
  have ht (k : ℕ) : layer (γ k) = k := by
    simpa only [h₀,sub_zero] using hγ.length k
  obtain ⟨π,hπ,hv⟩ := recovering_prefix_visits hγ n
  have hgeo : π.IsGeodesic (weights s) := by
    refine le_antisymm (π.departure_le _) ?_
    rw [hπ]
    exact passage_le_increment hs.1 π.le
  have h₁ : layer (γ 0) = 0 := by simpa using ht 0
  change weights s ∈ track (γ 0) n (fraction r) (z*width μ p hm)
  refine ⟨γ n,π,by rw [h₁,zero_add,ht],hgeo,?_⟩
  intro k hk
  have he := station_eq_of_visits (hv k hk)
  rw [ht k] at he
  have hb : ∀ i < k, (γ i).2 < m := by
    intro i hi
    have hu := hγ.nonneg i
    rw [h₀,sub_zero] at hu
    have ha : (0:ℤ) ≤ (γ i).1 := hu.1
    have hs' := ht i
    unfold layer at hs'
    omega
  rw [h₁,zero_add,he,h₀,Prod.fst_zero,Int.cast_zero,sub_zero]
  have he' := station_deviation (u:=γ k) hr
  rw [ht k,Int.cast_natCast] at he'
  exact he'.trans ((div_le_iff₀ (Nat.cast_pos.mpr hw : 0 < (width μ p hm:ℝ))).mp
    (hl.2 γ hγ h₀ k hb))

end LPP.Annulus
