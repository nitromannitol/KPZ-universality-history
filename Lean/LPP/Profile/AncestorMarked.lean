module

public import LPP.Profile.AncestorCurl
public import LPP.Profile.AncestorComposition
public import LPP.Profile.Marked

/-!
# Determinants for the marked experiment, (4.5) and (4.10)

Specialize the finite-cone identities to the marked input. The output
determinant is a signed difference of the two possible marked-pair
indicators. A lift on the sites to the left does not affect this formula.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

theorem marked_twoSite (h w : Row) (x : ℤ) (a : ℝ) :
    TwoSite (marked h w x a) x := by
  intro u v k
  by_cases hk : k = x
  · subst k
    simp
  by_cases hk' : k = x+1
  · subst k
    simp
  simp only [marked, ite_eq_right hk, ite_eq_right hk', add_zero]

theorem modified_twoSite (s : ℕ) (x : ℤ) (a : ℝ) (σ : State) :
    TwoSite (fun u v => modified s x a u v σ) x :=
  marked_twoSite _ _ _ _

theorem markedOutput_maxOutput (s : ℕ) (x : ℤ) (a : ℝ) (σ : State) (i : ℤ) :
    MaxOutput (fun y => markedOutput s x a y.1 y.2 σ i) :=
  (modified_twoSite s x a σ).maxOutput (later s σ) s i

variable (s : ℕ) (x : ℤ) (a : ℝ) (σ : State)
  (μ ν : Measure ℝ) [SFinite ν] [NullSingletonClass μ] [NullSingletonClass ν]

private theorem marked_indicator (i j : ℤ) (z : ℝ × ℝ) :
    {y : ℝ × ℝ | MarkedPair s x i j a y.1 y.2 σ}.indicator (fun _ => (1:ℝ)) z =
    (if markedAncestor s x i a z.1 z.2 σ = x ∧ markedAncestor s x j a z.1 z.2 σ = x+1 then
       1 else 0) := by
  split
  · rename_i hp
    exact indicator_of_mem hp _
  · rename_i hp
    exact indicator_of_notMem hp _

theorem ae_curl_markedOutput :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, ∀ i j : ℤ,
      curl (fun y => markedOutput s x a y.1 y.2 σ i)
        (fun y => markedOutput s x a y.1 y.2 σ j) z =
      {y : ℝ × ℝ | MarkedPair s x i j a y.1 y.2 σ}.indicator (fun _ => (1:ℝ)) z -
      {y : ℝ × ℝ | MarkedPair s x j i a y.1 y.2 σ}.indicator (fun _ => (1:ℝ)) z := by
  filter_upwards [(modified_twoSite s x a σ).ae_curl (later s σ) s μ ν] with z hz
  intro i j
  rw [marked_indicator, marked_indicator]
  exact hz i j

theorem ae_curl_markedOutput_of_le :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, ∀ i j : ℤ, i ≤ j →
      curl (fun y => markedOutput s x a y.1 y.2 σ i)
        (fun y => markedOutput s x a y.1 y.2 σ j) z =
      {y : ℝ × ℝ | MarkedPair s x i j a y.1 y.2 σ}.indicator (fun _ => (1:ℝ)) z := by
  filter_upwards [(modified_twoSite s x a σ).ae_curl_of_le (later s σ) s μ ν] with z hz
  intro i j hij
  rw [marked_indicator]
  exact hz i j hij

end LPP.Profile
