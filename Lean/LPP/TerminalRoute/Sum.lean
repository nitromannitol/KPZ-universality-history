module

public import LPP.TerminalRoute.Reward
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Loss of a missed reward over the whole suffix -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

def spent (r : Targets.Frame) (ω : ArrayEnv) (π : Trace) (u v : ℤ) (j : ℕ) : ℝ :=
  if ∃ σ : ℝ, |σ| = 1 ∧ Pays r π u v j σ then free r ω j (-1)+1/((r.p.N:ℝ)+1) else 0

theorem Part.sum (h : Sized p r) (hw : ω ∈ r.S) (hp : Portion p π u v) (hj : j ≤ r.p.N) :
    Part p r μ ω π u v (r.p.start 0) (r.p.stop j) (2*j+1)
      ((2*(j:ℝ)+1) + ∑ i ∈ Finset.range (j+1), spent r ω π u v i) := by
  have hrew (j : ℕ) (hj : j ≤ r.p.N) : Part p r μ ω π u v (r.p.start j) (r.p.stop j) 1
      (1+spent r ω π u v j) := by
    have hm : 0 ≤ spent r ω π u v j := by
      unfold spent
      split
      · exact add_nonneg ((by linarith only [h.suffix.floor] : 0 ≤ r.F₀).trans
          (free_ge hw hj (by norm_num : |(-1:ℝ)| = 1))) (by positivity)
      exact le_rfl
    exact Part.reward (μ := μ) h hw hp hj hm (fun σ hσ he => by
      rw [spent,ite_eq_left ⟨σ,hσ,he⟩]; exact free_le hw hj hσ)
  induction j with
  | zero => simpa using hrew 0 hj
  | succ j ih =>
    have ht := h.suffix.time
    have h₁ := ((ht.start_mono.monotone (Nat.zero_le j)).trans (ht.reward_lt j).le)
    have h₂ := ht.link_lt j
    have h₃ := ht.reward_lt (j+1)
    have he := ((ih (by omega)).join (Part.link h hw hp hj) h h₁ h₂.le (by omega)).join
      (hrew _ hj) h (h₁.trans h₂.le) h₃.le (by omega)
    rw [Finset.sum_range_succ,show 2*(j+1)+1 = 2*j+1+1+1 by omega]
    convert he using 1
    push_cast
    ring

theorem spent_le (h : Sized p r) (hw : ω ∈ r.S) (π : Trace) (u v : ℤ) :
    (∑ i ∈ Finset.range (r.p.N+1), spent r ω π u v i) ≤
      r.totalFree (-1) ω + 1 - (if All r π u v then 0 else r.F₀) := by
  let f := fun i => free r ω i (-1)+1/((r.p.N:ℝ)+1) - spent r ω π u v i
  have he : ∑ i ∈ Finset.range (r.p.N+1), f i =
      r.totalFree (-1) ω + 1 - ∑ i ∈ Finset.range (r.p.N+1), spent r ω π u v i := by
    unfold f
    rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_const,Finset.card_range,
      nsmul_eq_mul,Nat.cast_succ,mul_one_div,div_self (by positivity)]
    rfl
  have hp (i : ℕ) (hi : i ≤ r.p.N) : r.F₀ ≤ free r ω i (-1)+1/((r.p.N:ℝ)+1) :=
    (free_ge hw hi (by norm_num)).trans (le_add_of_nonneg_right (by positivity))
  have hn (i : ℕ) (hi : i ∈ Finset.range (r.p.N+1)) : 0 ≤ f i := by
    unfold f spent
    split
    · simp
    rw [sub_zero]
    exact le_trans (by linarith only [h.suffix.floor] : 0 ≤ r.F₀)
      (hp i (Nat.le_of_lt_succ (Finset.mem_range.mp hi)))
  rw [le_sub_comm,← he]
  split
  · exact Finset.sum_nonneg hn
  next hno =>
    unfold All at hno
    obtain ⟨j,hj⟩ := not_forall.mp hno
    obtain ⟨hj,hno⟩ := not_imp.mp hj
    refine le_trans ?_ (Finset.single_le_sum hn (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)))
    simpa only [f,spent,ite_eq_right hno,sub_zero] using hp j hj

theorem Portion.sum (hp : Portion p π u v) (h : Sized p r) (hw : ω ∈ r.S) :
    p.f.score μ none ω u v π ≤ r.totalFree (-1) ω + 2*r.p.N + 2 -
      (if All r π u v then 0 else r.F₀) + (2*(r.p.N:ℝ)+1)*r.ξ*|X p π u| := by
  have he := (Part.sum (μ := μ) h hw hp le_rfl).upper u v le_rfl hp.time le_rfl
    (h.begin.le.trans hp.left) (hp.right.trans h.finish.ge) (.inl rfl) (.inl rfl)
  have hu := he.trans (sub_le_self _ (mul_nonneg (sub_nonneg.mpr h.small) (abs_nonneg _)))
  push_cast at hu
  linarith only [hu,spent_le h hw π u v]

end LPP.TerminalRoute
