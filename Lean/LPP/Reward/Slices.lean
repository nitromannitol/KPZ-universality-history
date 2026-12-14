module

public import LPP.Reward.Add
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform estimates on the slices of a reward interval, p. 104 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit
open scoped Classical


variable {a b z w : Site} {s H : ℤ} {v c W d q A C B γ D : ℝ}
    {ω : ArrayEnv} {n : ℕ}

/-- Each hypothesis is local to a single slice, including the two end cuts. -/
def SliceBound (ω : ArrayEnv) (s H : ℤ) (v c W d q A C B γ : ℝ) : Prop :=
  ∀ {a b : Site} (π : Path a b), s ≤ layer a → layer b ≤ s+H →
    π.centeredArrival ω d q/A ≤ C - B*diam v W π + γ*|x v c W a|

theorem cost_append (hB : 0 ≤ B) (π : Path a z) (τ : Path z b) :
    (π.append τ).centeredArrival ω d q/A + B*diam v W (π.append τ) ≤
      (π.centeredArrival ω d q/A + B*diam v W π) +
      (τ.centeredArrival ω d q/A + B*diam v W τ) := by
  rw [Path.centeredArrival_append,add_div]
  linarith only [mul_le_mul_of_nonneg_left (diam_append v W π τ) hB]

theorem slices_aux (_hH : 0 < H) (hC : 0 ≤ C) (hB : 0 ≤ B) (hg : 0 ≤ γ) (hD : 0 ≤ D)
    (hs : ∀ i < n, SliceBound ω (cutTime s H i) H v c W d q A C B γ)
    (π : Path a b) (ha : s ≤ layer a) (hb : layer b ≤ cutTime s H n)
    (hx : ∀ u, π.Visits u → |x v c W u| ≤ D) :
    π.centeredArrival ω d q/A + B*diam v W π ≤ n*(C + γ*D) := by
  induction n generalizing b with
  | zero =>
    rw [cutTime_zero] at hb
    have he : a = b := by
      have hl := π.le.1
      have hr := π.le.2
      unfold layer at ha hb
      ext <;> omega
    subst b
    have hd : diam v W π ≤ 0 := by
      have hv (u : Site) (hu : π.Visits u) : u = a := by
        obtain ⟨l,r,_⟩ := hu
        exact le_antisymm r.le l.le
      exact diam_le v c W π fun u hu z hz => by rw [hv u hu,hv z hz,sub_self,abs_zero]
    rw [Path.eq_nil π] at hd ⊢
    simpa [Path.centeredArrival] using mul_nonpos_of_nonneg_of_nonpos hB hd
  | succ n ih =>
    have hprev {y : Site} := ih (b:=y) (fun i hi => hs i (by omega))
    have hlast : SliceBound ω (cutTime s H n) H v c W d q A C B γ := hs n (by omega)
    rw [cutTime_succ] at hb
    rw [Nat.cast_succ,add_mul,one_mul]
    by_cases h₁ : layer b ≤ cutTime s H n
    · exact (hprev π h₁ hx).trans (le_add_of_nonneg_right (by positivity))
    by_cases h₂ : cutTime s H n ≤ layer a
    · refine le_trans ?_ (le_add_of_nonneg_left (by positivity))
      linarith only [hlast π h₂ hb,mul_le_mul_of_nonneg_left (hx a π.visits_start) hg]
    obtain ⟨α,β,he⟩ := visits_station π (le_of_not_ge h₂) (le_of_not_ge h₁)
    rw [he] at hx ⊢
    refine (cost_append hB α β).trans (add_le_add (hprev α (by rw [layer_site])
      (fun u hu => hx _ (visits_append_iff.mpr (.inl hu)))) ?_)
    have h₃ := hx _ (visits_append_iff.mpr (.inr β.visits_start))
    linarith only [hlast β (by rw [layer_site]) hb,mul_le_mul_of_nonneg_left h₃ hg]

/-- Visiting one core controls the sum of all starting-coordinate terms. -/
theorem slices (hH : 0 < H) (hC : 0 ≤ C) (hB : 0 ≤ B) (hg : 0 ≤ γ)
    (hs : ∀ i < n, SliceBound ω (cutTime s H i) H v c W d q A C B γ)
    (π : Path a b) (ha : s ≤ layer a) (hb : layer b ≤ cutTime s H n)
    (hw : π.Visits w) (hd : |x v c W w| ≤ D) :
    π.centeredArrival ω d q/A ≤ n*C + D*(n*γ) - (B-n*γ)*diam v W π := by
  have hD := (abs_nonneg _).trans hd
  have hh := slices_aux hH hC hB hg (add_nonneg hD (diam_nonneg v W π)) hs π ha hb
    (fun _ hu => near_anchor hw hd hu)
  linarith only [hh]

end LPP.Reward
