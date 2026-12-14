module

public import LPP.TerminalRoute.Link
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Forcing every connection on a single side -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical

namespace LPP.TerminalRoute
open Layer LocalKernel BlockDensity RewardTubes CommonPrefix BoundaryData
open Walk (Trace Valid vertex energy)

variable {μ : Measure ℝ} {o : Option Site} {p : CommonPrefix.Plan} {r : Targets.Frame}
    {π : Trace} {ω : ArrayEnv} {j k : ℕ} {σ : ℝ} {s t u v a b d : ℤ}

theorem lock {N : ℕ} {B : ℝ} {a : ℕ → ℝ} {R : ℕ → Prop} (hN : 0 < (N:ℝ)) (hB : 0 < B)
    (h : ∀ j < N, (R j ∧ a j ≤ 20*B/N) ∨ a j < -200*B)
    (h₁ : -180*B ≤ ∑ i ∈ Finset.range N, a i) : ∀ j < N, R j := by
  let c := 20*B/N
  have hc : 0 < c := by unfold c; positivity
  have he (i : ℕ) (hi : i ∈ Finset.range N) : 0 ≤ c-a i := by
    rcases h i (Finset.mem_range.mp hi) with h|h
    · exact sub_nonneg.mpr h.2
    linarith only [h,hB,hc]
  intro j hj
  rcases h j hj with h|h
  · exact h.1
  have hs := Finset.single_le_sum (f := fun i => c-a i) he (Finset.mem_range.mpr hj)
  rw [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_range,nsmul_eq_mul] at hs
  have hh : (N:ℝ)*c = 20*B := by
    unfold c
    rw [mul_comm,div_mul_cancel₀ _ hN.ne']
  linarith only [hs,hh,h₁,hc,h]

theorem forced_links (h : Sized p r) (hw : ω ∈ r.S)
    (hp : Portion p π p.s₁ (p.f.g.top p.f.c)) (δ : ℕ → ℝ)
    (hd : ∀ j ≤ r.p.N, |δ j| = 1 ∧ Pays r π p.s₁ (p.f.g.top p.f.c) j (δ j))
    (he : r.totalFree (-1) ω - 25*r.B ≤ p.B+p.f.score μ none ω p.s₁ (p.f.g.top p.f.c) π+p.B₀) :
    ∀ j < r.p.N, Linked r π j (δ j) (δ (j+1)) := by
  refine lock (a := linkScore p r μ ω π) (Nat.cast_pos.mpr h.suffix.time.count)
    (lt_of_lt_of_le zero_lt_two h.suffix.budget) ?_ ?_
  · intro j hj
    exact link_le h hw hp hj (hd _ hj.le).1 (hd _ hj).1 (hd _ hj.le).2 (hd _ hj).2
  have hs := split_energy h μ ω π r.p.N
  rw [h.begin,h.finish] at hs
  have hr : (∑ j ∈ Finset.range (r.p.N+1), rewardScore p r μ ω π j) ≤ r.totalFree (-1) ω+1 := by
    calc
      _ ≤ ∑ j ∈ Finset.range (r.p.N+1), (free r ω j (-1) + 1/((r.p.N:ℝ)+1)) := by
        apply Finset.sum_le_sum
        intro j hj
        have hj' := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
        exact reward_le h hw hp hj' (hd _ hj').1 (hd _ hj').2
      _ = _ := by
        rw [Finset.sum_add_distrib,Finset.sum_const,Finset.card_range,nsmul_eq_mul,
          Nat.cast_succ,mul_one_div,div_self (by positivity)]
        rfl
  linarith only [hs,he,hr,h.cost,h.suffix.budget,h.early.room.2,h.early.constant]

def Uses (p : CommonPrefix.Plan) (r : Targets.Frame) (π : Trace) (σ : ℝ) :=
  ∀ t ∈ Icc p.s₁ (p.f.g.top p.f.c), vertex π t ∈ r.p.route σ

theorem force_route (h : Sized p r) (hw : ω ∈ r.S)
    (hp : Portion p π p.s₁ (p.f.g.top p.f.c))
    (ha : All r π p.s₁ (p.f.g.top p.f.c))
    (he : r.totalFree (-1) ω - 25*r.B ≤ p.B+p.f.score μ none ω p.s₁ (p.f.g.top p.f.c) π+p.B₀) :
    ∃ σ : ℝ, |σ| = 1 ∧ Uses p r π σ := by
  unfold All at ha
  choose! δ hd he' using ha
  have hl := forced_links h hw hp δ (fun i hi => ⟨hd i hi,he' i hi⟩) he
  have hc (i : ℕ) (hi : i ≤ r.p.N) : δ 0 = δ i := by
    induction i with
    | zero => rfl
    | succ i ih => exact (ih (by omega)).trans (hl i hi).1
  refine ⟨δ 0,hd 0 (Nat.zero_le _),?_⟩
  intro t _
  constructor
  · intro j hj ht
    rw [Walk.layer_vertex] at ht
    rw [hc j hj]
    exact (he' j hj).2.2 t ht
  intro j hj ht
  rw [Walk.layer_vertex] at ht
  rw [hc j hj.le]
  exact (hl j hj).2 t ht

end LPP.TerminalRoute
