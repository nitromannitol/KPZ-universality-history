module

public import LPP.SelectedCoordinates.Basic
public import LPP.Profile.TranslationVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Ordered weights and summation by parts -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Classical ENNReal NNReal

namespace LPP.SelectedCoordinates
open Stationary Profile

variable {ι : Type*} {n : ℕ} {d : ℝ} {r : ι → ℤ} {j l : ℤ}

abbrev stations (n : ℕ) := Finset.Ico (-(n:ℤ)) n

theorem stations_card (n : ℕ) : ((stations n).card:ℝ) = 2*n := by
  have he : (stations n).card = 2*n := by rw [stations,Int.card_Ico]; omega
  exact_mod_cast he

theorem abs_of_station (hj : j ∈ stations n) : |j| ≤ (n:ℤ) := by
  rw [abs_le]
  exact ⟨(Finset.mem_Ico.mp hj).1,(Finset.mem_Ico.mp hj).2.le⟩

def share (j l : ℤ) : ℝ :=
  ((if l ≤ j then 1 else 0) + (if l < j then 1 else 0))/2

theorem share_mem (j l : ℤ) : share j l ∈ Icc (0:ℝ) 1 := by
  unfold share
  split_ifs <;> constructor <;> norm_num

theorem advance_share (j l : ℤ) (σ : State) :
    advance j (1/2) l σ = share j l * J l σ := by
  unfold advance share
  split_ifs <;> first | omega | subst_vars; ring

theorem share_sub (r j : ℤ) :
    share j r - share j 0 = - (ψ r j + ψ r (j-1))/2 := by
  unfold share ψ
  simp only [show j-1 < r ↔ ¬ r < j from by omega,
    show j-1 < 0 ↔ ¬ (0:ℤ) < j from by omega,
    show j < r ↔ ¬ r ≤ j from by omega,
    show j < 0 ↔ ¬ (0:ℤ) ≤ j from by omega]
  split_ifs <;> first | omega | ring

theorem signed_sum {t : ℤ} (ht : |t| ≤ (n:ℤ)) (z : ℤ → ℝ) :
    ∑ j ∈ stations n, ψ t j * (z (j+1) - z j) = z t - z 0 := by
  have he (w : ℤ) (hw : |w| ≤ (n:ℤ)) :
      ∑ j ∈ stations n, (if j < w then (1:ℝ) else 0) * (z (j+1) - z j) =
        z w - z (-(n:ℤ)) := by
    rw [abs_le] at hw
    simp only [ite_mul,one_mul,zero_mul,← Finset.sum_filter]
    rw [show (stations n).filter (· < w) = Finset.Ico (-(n:ℤ)) w from by
      ext k; simp only [stations,Finset.mem_filter,Finset.mem_Ico]; omega]
    exact sum_Ico_step z hw.1
  simp only [ψ,sub_mul,Finset.sum_sub_distrib,he t ht,he 0 (by simp)]
  ring

theorem step_centered (d : ℝ) (j : ℤ) (σ : State) :
    J j σ - d = Z d (j+1) σ - Z d j σ := by
  unfold J Z pinned pin
  push_cast
  ring

theorem signed_centered {t : ℤ} (ht : |t| ≤ (n:ℤ)) (d : ℝ) (σ : State) :
    ∑ j ∈ stations n, ψ t j * (J j σ - d) = Z d t σ := by
  simp_rw [step_centered,signed_sum ht (fun i => Z d i σ)]
  simp [Z,pinned]


def avg (n : ℕ) (t : ℤ) (f : ℤ → ℝ) := (∑ j ∈ stations n, ψ t j * f j) / n

theorem avg_sub (n : ℕ) (t : ℤ) (f g : ℤ → ℝ) :
    avg n t (fun j => f j - g j) = avg n t f - avg n t g := by
  simp only [avg,mul_sub,Finset.sum_sub_distrib,sub_div]

theorem avg_sum [Fintype ι] (n : ℕ) (t : ℤ) (f : ℤ → ι → ℝ) :
    avg n t (fun j => ∑ b, f j b) = ∑ b, avg n t (fun j => f j b) := by
  unfold avg
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm,Finset.sum_div]

theorem avg_scale (n : ℕ) (t : ℤ) (f : ℤ → ℝ) (c : ℝ) :
    avg n t (fun j => c * f j) = c * avg n t f := by
  simp only [avg,mul_left_comm (ψ t _) c,← Finset.mul_sum,mul_div_assoc]

theorem avg_bound {K : ℝ} {t : ℤ} (_hK : 0 ≤ K) (hn : 0 < n) (f : ℤ → ℝ)
    (hf : ∀ j ∈ stations n, |f j| ≤ K) : |avg n t f| ≤ 2*K := by
  rw [avg,abs_div,abs_of_nonneg (Nat.cast_nonneg n : (0:ℝ) ≤ n),div_le_iff₀ (by positivity)]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_card_nsmul _ _ K ?_).trans_eq ?_)
  · intro j hj
    rw [abs_mul]
    exact (mul_le_mul (abs_ψ t j) (hf j hj) (abs_nonneg _) zero_le_one).trans_eq (one_mul _)
  rw [nsmul_eq_mul,stations_card]
  ring

theorem avg_share (hn : 0 < n) (t l : ℤ) :
    |avg n t (fun j => share j l)| ≤ 2 := by
  simpa using avg_bound (t:=t) zero_le_one hn (fun j => share j l)
    (fun j _ => by rw [abs_of_nonneg (share_mem j l).1]; exact (share_mem j l).2)

end LPP.SelectedCoordinates
