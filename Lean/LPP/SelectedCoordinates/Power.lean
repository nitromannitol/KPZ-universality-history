module

public import LPP.SelectedCoordinates.Signed
public import LPP.Variance.Rate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Summing the separation powers in the displacement bound -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}

variable {ρ : ℝ}

def decay (ρ : ℝ) (j : ℤ) := if 0 < j then (j:ℝ)^(-ρ) else 0

theorem decay_nonneg (ρ : ℝ) (j : ℤ) : 0 ≤ decay ρ j := by
  unfold decay
  split <;> positivity

theorem sum_decay (hρ : ρ ∈ Ioo (0:ℝ) (1/4)) (hn : 0 < n)
    (f : ℤ → ℤ) (hi : Function.Injective f) (hf : ∀ j ∈ stations n, f j ≤ 2*n) :
    ∑ j ∈ stations n, decay ρ (f j) ≤ 4*(n:ℝ)*(n:ℝ)^(-ρ) := by
  have hρ' : ρ < 1 := hρ.2.trans (by norm_num)
  let S := (stations n).filter fun j => 0 < f j
  let a := fun j => (f j - 1).toNat
  have ha (j : ℤ) (hj : j ∈ S) : 0 < f j := (Finset.mem_filter.mp hj).2
  have ha' : Set.InjOn a (S : Set ℤ) := by
    intro i hi' j hj he
    have hi' := ha i hi'
    have hj := ha j hj
    apply hi
    unfold a at he
    omega
  have hsub : S.image a ⊆ Finset.range (2*n) := by
    intro k hk
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hk
    have hh := hf j (Finset.mem_filter.mp hj).1
    rw [Finset.mem_range]
    unfold a
    omega
  calc
    _ = ∑ k ∈ S.image a, ((k+1:ℕ):ℝ)^(-ρ) := by
      unfold decay
      rw [← Finset.sum_filter,Finset.sum_image ha']
      refine Finset.sum_congr rfl fun j hj => ?_
      have hp := ha j hj
      have he : f j = ((a j+1:ℕ):ℤ) := by unfold a; omega
      exact congrArg (fun x : ℝ => x^(-ρ)) (by exact_mod_cast he : (f j:ℝ) = (↑(a j + 1 : ℕ):ℝ))
    _ ≤ ∑ k ∈ Finset.range (2*n), ((k+1:ℕ):ℝ)^(-ρ) :=
      Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => by positivity)
    _ ≤ _ := by
      refine (Variance.sum_rpow_neg_le hρ.1 hρ' _).trans ?_
      push_cast
      rw [sub_eq_add_neg (1:ℝ) ρ,Real.rpow_add (by positivity),Real.rpow_one,
        div_le_iff₀ (by linarith)]
      have he := Real.rpow_le_rpow_of_nonpos (by positivity : (0:ℝ) < n)
        (show (n:ℝ) ≤ 2*n by linarith) (neg_nonpos.mpr hρ.1.le)
      calc
        _ ≤ 2*(n:ℝ)*(n:ℝ)^(-ρ) := mul_le_mul_of_nonneg_left he (by positivity)
        _ = 4*(n:ℝ)*(n:ℝ)^(-ρ)*(1/2) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left (by linarith [hρ.2]) (by positivity)

theorem sum_pair_decay (hρ : ρ ∈ Ioo (0:ℝ) (1/4)) (hn : 0 < n)
    (hl : |l| ≤ (n:ℤ)) :
    (∑ j ∈ stations n, (decay ρ (l-j) + decay ρ (j-l))) ≤
      8*(n:ℝ)*(n:ℝ)^(-ρ) := by
  rw [Finset.sum_add_distrib]
  rw [abs_le] at hl
  have ha := sum_decay hρ hn (fun j => l-j) (by intro i j h; dsimp only at h; omega)
    (by intro j hj; rw [Finset.mem_Ico] at hj; omega)
  have hb := sum_decay hρ hn (fun j => j-l) (by intro i j h; dsimp only at h; omega)
    (by intro j hj; rw [Finset.mem_Ico] at hj; omega)
  exact (add_le_add ha hb).trans_eq (by ring)

end LPP.SelectedCoordinates
