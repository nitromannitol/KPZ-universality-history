module

public import LPP.Burke.Profiles
public import LPP.Profile.ArrivalBasic
public import LPP.Layer.SpatialTurn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Exact variational formula on the even layers of the exponential model -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid LowerTail

variable {n m k : ℕ} {i j : ℤ} {h : ℝ}

theorem feasible (hi : i ∈ Icc (j-k) j) : site i 0 ≤ site j k := by
  simpa only [zero_add,neg_le_neg_iff] using (arrival_reachable (n:=k) 0).mpr hi

theorem route_arrival (ω : Site → ℝ) (hi : i ∈ Icc (j-k) j) :
    routeWeight (layers ω) k j i = arrival ω (feasible hi) := by
  let σ : Stationary.State := fun v => (0,halfTurn 0 ω v)
  have hw : (fun t : ℕ => W ((0:ℤ)+t+1) σ) = layers ω := by
    funext t x
    simp [W,Stationary.weights,σ,halfTurn,layers]
  have ht := routeWeight_eq_passage_from σ 0 hi
  rw [hw] at ht
  have he := Layer.arrival_halfTurn (halfTurn 0 ω) (feasible hi)
  rw [show halfTurn 0 (halfTurn 0 ω) = ω by funext x; simp [halfTurn]] at he
  simp only [zero_add] at ht
  exact ht.trans he.symm

theorem H_grid (hn : 0 < n) (p : ℝ) (z : Seeds) (i : ℤ) :
    H n p z (i / space n 1) = input p z i / scale n 2 :=
  profile_grid hn _ i

theorem V_grid (hn : 0 < n) (hm : ⌊(n:ℝ)*h/2⌋₊ = m)
    (p : ℝ) (z : Seeds) (ω : Site → ℝ) (j : ℤ) :
    V n h p z ω (((j:ℝ)-m) / space n 1) =
      (Qs (layers ω) (2*m) (input p z) j - 2*((2*m:ℕ):ℝ)) / scale n 2 := by
  rw [V,hm,show (j:ℝ)-m = ((j-(m:ℤ):ℤ):ℝ) by simp,profile_grid hn,centered,
    sub_add_cancel]

theorem route_grid (hn : 0 < n) (hk : 0 < k) (p : ℝ) (z : Seeds)
    (ω : Site → ℝ) (hi : i ∈ Icc (j-k) j) :
    H n p z (i / space n 1) +
      value n 2 0 2 ω (site i 0) (site j k) =
        (routeWeight (layers ω) k j i + input p z i - 2*k) / scale n 2 := by
  have ht : layer (site i 0) < layer (site j k) := by simp [hk]
  rw [H_grid hn,value_eq _ _ _ _ _ ht (feasible hi),Layer.K,route_arrival ω hi]
  simp only [layer_site,Int.cast_natCast,Int.cast_zero]
  ring

/-- All feasible origins are dominated, and the leftmost maximizer attains equality. -/
theorem variational (hn : 0 < n) (hm : ⌊(n:ℝ)*h/2⌋₊ = m) (hm₀ : 0 < m)
    (p : ℝ) (z : Seeds) (ω : Site → ℝ) (j : ℤ) :
    IsGreatest ((fun i : ℤ => H n p z (i / space n 1) +
      value n 2 0 2 ω (site i 0) (site j (2*m))) '' Icc (j-2*m) j)
      (V n h p z ω (((j:ℝ)-m) / space n 1)) := by
  have hk : 0 < 2*m := by omega
  rw [V_grid hn hm,show (2:ℤ)*m = ((2*m:ℕ):ℤ) by norm_cast]
  constructor
  · have ha := ancestor_mem (layers ω) (2*m) (input p z) j
    exact ⟨_,ha,(route_grid hn hk p z ω ha).trans (by rw [ancestor_attains])⟩
  · rintro _ ⟨i,hi,rfl⟩
    simp only [route_grid hn hk p z ω hi]
    exact div_le_div_of_nonneg_right
      (sub_le_sub (routeWeight_le _ _ hi) le_rfl) (scale_pos hn (by norm_num)).le

end LPP.Burke
