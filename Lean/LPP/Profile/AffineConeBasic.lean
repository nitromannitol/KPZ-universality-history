module

public import LPP.Profile.TranslationLaw

/-!
# Tests of an affine output and its backward cones, p. 58

At depth m the only random inputs to the affine evolution are the
weights in the next m layers. The test can use repeated coordinates,
and its support need not contain station zero.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Profile
open Stationary

variable {ι : Type*}

/-- Test of the deterministic affine input after the last m updates. -/
def affineTest (d : ℝ) (m : ℕ) (i : ι → ℤ) (T : (ι → ℝ) → ℝ) (r : ℤ) (σ : State) : ℝ :=
  T (fun l => Qs (later m σ) m (fun z : ℤ => d*z) (i l + r))

/-- The corresponding test of the stationary output at layer zero. -/
def stationaryTest (i : ι → ℤ) (T : (ι → ℝ) → ℝ) (r : ℤ) (σ : State) : ℝ :=
  T (fun l => H 0 σ (i l + r))

variable {T : (ι → ℝ) → ℝ}

@[fun_prop] theorem measurable_affineTest (d : ℝ) (m : ℕ) (i : ι → ℤ)
    (hT : Measurable T) (r : ℤ) : Measurable (affineTest d m i T r) := by
  have hq : Measurable (fun σ => Qs (later m σ) m (fun z : ℤ => d*z)) :=
    measurable_Qs_comp (continuous_later m).measurable measurable_const m
  exact hT.comp (Measurable.of_eval fun l => (measurable_pi_apply (i l + r)).comp hq)

@[fun_prop] theorem measurable_stationaryTest (i : ι → ℤ) (hT : Measurable T) (r : ℤ) :
    Measurable (stationaryTest i T r) :=
  hT.comp (Measurable.of_eval fun l => (measurable_pi_apply (i l + r)).comp (measurable_H 0))

/-- The union of all backward weight cones read by the translated test.
Input sites on layer -m carry no random weight in the affine evolution. -/
def affineCone (m : ℕ) (i : ι → ℤ) (r : ℤ) : Set Site :=
  {x | ∃ l : ι, ∃ n : ℕ, n < m ∧ ∃ k ∈ Icc (i l + r - m + n + 1) (i l + r),
    -(site k (-(m:ℤ)+n+1)) = x}

theorem affineCone_disjoint_of_diam (m : ℕ) {i : ι → ℤ} {b r s : ℤ}
    (hi : ∀ l k, |i l - i k| ≤ b) (hrs : (m:ℤ) + b < |r-s|) :
    Disjoint (affineCone m i r) (affineCone m i s) := by
  rw [Set.disjoint_left]
  rintro x ⟨l,n,_,k,hk,rfl⟩ ⟨l',n',_,k',hk',he⟩
  have he' : k' = k := congrArg Prod.fst (neg_injective he)
  have hi' := abs_le.mp (hi l l')
  rw [mem_Icc] at hk hk'
  have h : |r-s| ≤ (m:ℤ) + b := by rw [abs_le]; omega
  exact hrs.not_ge h

theorem affineCone_disjoint (m : ℕ) {i : ι → ℤ} {b r s : ℤ}
    (hi : ∀ l, |i l| ≤ b) (hrs : (m:ℤ) + 2*b < |r-s|) :
    Disjoint (affineCone m i r) (affineCone m i s) := by
  refine affineCone_disjoint_of_diam _ ?_ hrs
  intro l k
  have hl := abs_le.mp (hi l)
  have hk := abs_le.mp (hi k)
  rw [abs_le]
  omega

end LPP.Profile
