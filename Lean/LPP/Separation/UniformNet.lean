module

public import LPP.Approximation.Net
public import LPP.CloseLists.Bound
public import LPP.ApproxScale.Lists
public import LPP.Alternation.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # One margin for finitely many list lengths, p. 100 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Approximation
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation CloseLists ApproxScale
open scoped Classical


variable {D a R : ℝ} {P M : ℕ}

def NetProperty (D a C r : ℝ) (P M : ℕ) : Prop :=
  ∀ F : Finset (Fin (M+1) → ℝ), (∀ f ∈ F, ∀ i, |f i| ≤ D) →
    (∀ f ∈ F, ∀ g ∈ F, ∀ J : Fin (P+2) → Fin (M+1), StrictMono J →
      (∀ i, r ≤ |f (J i) - g (J i)|) →
      (∀ i : Fin (P+1), (f (J i.castSucc) - g (J i.castSucc)) *
        (f (J i.succ) - g (J i.succ)) < 0) → False) →
      ∃ S ⊆ F, (S.card:ℝ) ≤ C*(M:ℝ)^(2*(P+1)) ∧
        ∀ f ∈ F, ∃ g ∈ S, ∀ i, |f i - g i| ≤ a/M

theorem uniform_margin (hD : 0 < D) (ha : 0 < a) (P : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ R : ℝ, ∃ r : ℝ, 0 < r ∧
      ∀ M : ℕ, 0 < M → (M:ℝ) ≤ R → NetProperty D a C r P M := by
  obtain ⟨C,hC,h⟩ := net hD ha P
  have hs {m : ℕ} {r s : ℝ} (he : r ≤ s) (hh : NetProperty D a C s P m) :
      NetProperty D a C r P m := by
    intro F hf ht
    exact hh F hf (fun f hi g hj J hJ hl hn =>
      ht f hi g hj J hJ (fun i => he.trans (hl i)) hn)
  have hu (n : ℕ) : ∃ r : ℝ, 0 < r ∧
      ∀ m : ℕ, 0 < m → m ≤ n → NetProperty D a C r P m := by
    induction n with
    | zero => exact ⟨1,zero_lt_one,fun _ h₁ h₂ => False.elim (by omega)⟩
    | succ n ih =>
      obtain ⟨r,hr,hg⟩ := ih
      obtain ⟨s,hs',hu⟩ := h (n+1) (by omega)
      refine ⟨min r s,lt_min hr hs',fun m hm hmn => ?_⟩
      rcases eq_or_lt_of_le hmn with rfl|hl
      · exact hs (min_le_right ..) hu
      exact hs (min_le_left ..) (hg _ hm (by omega))
  refine ⟨C,hC,fun R => ?_⟩
  obtain ⟨r,hr,hg⟩ := hu ⌈R⌉₊
  exact ⟨r,hr,fun m hm he => hg m hm (Nat.cast_le.mp (he.trans (Nat.le_ceil R)))⟩

end LPP.Approximation
