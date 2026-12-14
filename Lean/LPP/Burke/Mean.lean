module

public import LPP.Burke.Moment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # The expectation of the exponential output at a moving lattice site -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid

theorem walk_mean (hp : p ∈ Ioo (0:ℝ) 1) (i : ℤ) :
    Mean (steps hp) (fun x => walk x i) (d p * i) := by
  have := difference_probability hp
  have h (j : ℤ) : Mean (steps hp) (fun x => x j) (d p) :=
    (difference_mean hp).comp (measurePreserving_eval_infinitePi (fun _ : ℤ => difference p) j)
  have hs (s : Finset ℤ) :
      Mean (steps hp) (fun x => ∑ j ∈ s, x j) ((s.card:ℝ) * d p) := by
    refine ⟨integrable_finsetSum _ fun j _ => (h j).integrable,?_⟩
    rw [integral_finsetSum _ fun j _ => (h j).integrable]
    simp [fun j => (h j).eq]
  have he := (hs (Finset.Ioc 0 i)).sub (hs (Finset.Ioc i 0))
  convert he using 1 <;> try rfl
  rw [Int.card_Ioc,Int.card_Ioc]
  have hh : ((i-0).toNat:ℝ) - ((0-i).toNat:ℝ) = i := by
    exact_mod_cast (show (((i-0).toNat:ℤ) - ((0-i).toNat:ℤ)) = i by omega)
  rw [← sub_mul,hh,mul_comm]

theorem step_gain (hp : p ∈ Ioo (0:ℝ) 1) (i : ℤ) :
    Mean ((steps hp).prod noise)
      (fun z => update z.2 (walk z.1) i - walk z.1 i) (1/(1-p)) := by
  have := isProbabilityMeasure_expMeasure hp.1
  have := isProbabilityMeasure_expMeasure (sub_pos.mpr hp.2)
  have := isProbabilityMeasure_expMeasure zero_lt_one
  have := difference_probability hp
  have h := (exponential_mean (sub_pos.mpr hp.2)).comp
    ((measurePreserving_eval_infinitePi (fun _ : ℤ => expMeasure (1-p)) i).comp
      (measurePreserving_snd.comp (rowPair_preserving (join_preserving hp))))
  have he : (fun z : Row × Row => update z.2 (walk z.1) i - walk z.1 i) =
      (fun z => (rowPair join z).2 i) := by
    funext z
    have ht := congrArg Prod.snd (joined (walk z.1) z.2 i)
    rw [inc_walk] at ht
    exact ht.symm
  rw [he]
  exact h

theorem first_mean (hp : p ∈ Ioo (0:ℝ) 1) (e : ℤ) :
    Mean ((steps hp).prod noise) (fun z => advance e (walk z.1) z.2 0)
      (d p * e + 1/(1-p) - 2) := by
  have hh := (((walk_mean hp e).comp (show MeasurePreserving Prod.fst ((steps hp).prod noise) (steps hp) from measurePreserving_fst)).add
    (step_gain hp e)).sub (.const 2)
  simpa only [advance,zero_add,add_sub_cancel] using hh

theorem run_anchored (e : ℤ) (n : ℕ) (f : Row) (a : ℝ) (w : Stack) (i : ℤ) :
    run e n (anchored a (inc f)) w i + f 0 = a + run e n f w i := by
  have h : anchored a (inc f) = fun j => f j + (a - f 0) := by
    funext j
    have he := congrFun (reconstruct f) j
    simp only [anchored] at he ⊢
    linarith
  have hc (d : ℤ) (m : ℕ) (g : Row) (u : Stack) (c : ℝ) :
      run d m (fun j => g j + c) u = fun j => run d m g u j + c := by
    induction m generalizing d g u with
    | zero => rfl
    | succ m ih =>
      have hg : advance d (fun j => g j + c) (u 0) =
          fun j => advance d g (u 0) j + c := by
        funext j
        rw [advance,advance,update_add_const]
        ring
      rw [run,hg,ih]
      rfl
  rw [h,hc]
  ring

theorem run_mean (hp : p ∈ Ioo (0:ℝ) 1) (e : ℤ) (n : ℕ) (i : ℤ) :
    Mean ((steps hp).prod stack) (fun z => run e n (walk z.1) z.2 i)
      (d p * ((i:ℝ) + shift e n) + n/(1-p) - 2*n) := by
  induction n generalizing e with
  | zero =>
    simpa only [run,shift,Int.cast_zero,add_zero,Nat.cast_zero,zero_div,mul_zero,sub_zero]
      using (walk_mean hp i).comp (show MeasurePreserving Prod.fst ((steps hp).prod stack) (steps hp) from measurePreserving_fst)
  | succ n ih =>
    have h₁ := (MeasurePreserving.id (steps hp)).prod head_tail
    have h₂ := (measurePreserving_prodAssoc (steps hp) noise stack).symm MeasurableEquiv.prodAssoc
    have h₃ := (measurePreserving_fst.comp (transfer_preserving hp e)).prod
      (MeasurePreserving.id stack)
    have ha := (first_mean hp e).comp (measurePreserving_fst.comp (h₂.comp h₁))
    have hb := (ih (1-e)).comp (h₃.comp (h₂.comp h₁))
    have hh := hb.add ha
    have he (x : Row) (w : Stack) :
        run e (n+1) (walk x) w i =
        run (1-e) n (walk ((transfer e (x,w 0)).1)) (skip w) i +
          advance e (walk x) (w 0) 0 := by
      have h := run_anchored (1-e) n (advance e (walk x) (w 0)) 0 (skip w) i
      rw [← transfer_inc,inc_walk,show anchored 0 = walk by funext y j; simp [anchored],
        zero_add] at h
      exact h.symm
    simp_rw [he]
    convert hh using 1 <;> try rfl
    rw [shift]
    push_cast
    ring


theorem centered_mean (hp : p ∈ Ioo (0:ℝ) 1) (m : ℕ) (i : ℤ) :
    Mean (sample : Measure Space)
      (fun z => centered m (input p z.1) (layers z.2) i)
      (d p * ((i:ℝ)+m) + (2*m)/(1-p) - 2*(2*m)) := by
  have he := (run_mean hp 0 (2*m) i).comp
    ((unitSteps_preserving hp).prod ((tape_preserving 0).comp layers_preserving))
  simp only [Prod.map_fst,Prod.map_snd,Function.comp_apply,run_even,shift_even,
    Int.cast_natCast,Nat.cast_mul,Nat.cast_ofNat] at he
  exact he

theorem V_mean {n m : ℕ} {h : ℝ} (hn : 0 < n) (hm : ⌊(n:ℝ)*h/2⌋₊ = m)
    (hp : p ∈ Ioo (0:ℝ) 1) (j : ℤ) :
    Mean (sample : Measure Space)
      (fun z => V n h p z.1 z.2 (((j:ℝ)-m) / space n 1))
      ((d p*j + (2*m)/(1-p) - 2*(2*m)) / scale n 2) := by
  have he := (centered_mean hp m (j-m)).div (scale n 2)
  rw [Int.cast_sub,Int.cast_natCast,sub_add_cancel] at he
  simp_rw [V,hm,show (j:ℝ)-m = ((j-(m:ℤ):ℤ):ℝ) by simp,profile_grid hn]
  exact he

end LPP.Burke
