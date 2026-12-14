module

public import LPP.Burke.Balance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Alternating the left and right updates over iid rows -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile

abbrev Stack := ℕ → Row

def stack : Measure Stack := Measure.infinitePi fun _ => noise

instance : IsProbabilityMeasure stack := by unfold stack; infer_instance

def skip (w : Stack) : Stack := fun i => w (i+1)

@[fun_prop] theorem measurable_skip : Measurable skip := by unfold skip; fun_prop

theorem head_tail : MeasurePreserving (fun w : Stack => (w 0,skip w)) stack
    (noise.prod stack) := by
  have hi : iIndepFun (fun i (w : Stack) => w i) stack :=
    iIndepFun_infinitePi (X:=fun _ x => x) (fun _ => measurable_id)
  have hd := hi.indepFun_set {0} (Ioi 0) (by simp) (by fun_prop)
  have hp : IndepFun (fun w : Stack => w 0) skip stack :=
    hd.comp (measurable_pi_apply (⟨0,rfl⟩ : ({0}:Set ℕ)))
      (show Measurable (fun f : (Ioi 0 : Set ℕ) → Row => fun i : ℕ =>
        f ⟨i+1,Nat.succ_pos _⟩) by fun_prop)
  have h₁ : stack.map (fun w => w 0) = noise :=
    Measure.infinitePi_map_eval (fun _ : ℕ => noise) 0
  have h₂ : stack.map skip = stack :=
    Measure.map_infinitePi_infinitePi_of_inj (P:=fun _ : ℕ => noise)
      (show Function.Injective (fun i : ℕ => i+1) from Nat.succ_injective)
  refine ⟨by fun_prop,?_⟩
  rw [hp.map_prod_eq_prod_map_map (measurable_pi_apply 0).aemeasurable
    measurable_skip.aemeasurable,h₁,h₂]

/-- The centered dynamics, with the spatial indexing changing parity at each step. -/
def run : ℤ → ℕ → Row → Stack → Row
  | _,0,f,_ => f
  | e,n+1,f,w => run (1-e) n (advance e f (w 0)) (skip w)

@[fun_prop] lemma measurable_run {Ω : Type*} [MeasurableSpace Ω] {f : Ω → Row}
    {w : Ω → Stack} (hf : Measurable f) (hw : Measurable w) (e : ℤ) (n : ℕ) :
    Measurable (fun z => run e n (f z) (w z)) := by
  induction n generalizing f w e with
  | zero => exact hf
  | succ n ih =>
    exact ih ((measurable_advance e).comp (hf.prodMk ((measurable_pi_apply 0).comp hw)))
      (measurable_skip.comp hw) (1-e)

def act (e : ℤ) (n : ℕ) (G : Row → ℝ≥0∞) (f : Row) :=
  ∫⁻ w, G (run e n f w) ∂stack

theorem measurable_act {Ω : Type*} [MeasurableSpace Ω] {F : Ω → Row → ℝ≥0∞}
    {f : Ω → Row} (hF : Measurable (Function.uncurry F)) (hf : Measurable f) (e : ℤ) (n : ℕ) :
    Measurable (fun z => act e n (F z) (f z)) := by
  have hm : Measurable (fun z : Ω × Stack => F z.1 (run e n (f z.1) z.2)) :=
    hF.comp (measurable_fst.prodMk (measurable_run (hf.comp measurable_fst) measurable_snd e n))
  exact hm.lintegral_prod_right'

theorem act_zero (e : ℤ) (G : Row → ℝ≥0∞) : act e 0 G = G := by
  ext f
  simp [act,run]

theorem act_succ (e : ℤ) (n : ℕ) {G : Row → ℝ≥0∞} (hG : Measurable G) (f : Row) :
    act e (n+1) G f = ∫⁻ u, act (1-e) n G (advance e f u) ∂noise := by
  have hm : Measurable (fun z : Row × Stack => G (run (1-e) n (advance e f z.1) z.2)) :=
    hG.comp (measurable_run ((measurable_advance e).comp (measurable_const.prodMk measurable_fst))
      measurable_snd (1-e) n)
  exact (head_tail.lintegral_comp hm).trans (lintegral_prod _ hm.aemeasurable)

theorem act_last (e : ℤ) (n : ℕ) {G : Row → ℝ≥0∞} (hG : Measurable G) (f : Row) :
    act e (n+1) G f =
      act e n (fun g => ∫⁻ u, G (advance (if Even n then e else 1-e) g u) ∂noise) f := by
  induction n generalizing e f with
  | zero => simp only [act_succ e 0 hG,act_zero,Even.zero,ite_true]
  | succ n ih =>
    have hm (d : ℤ) : Measurable (fun g => ∫⁻ u, G (advance d g u) ∂noise) :=
      (hG.comp (measurable_advance d)).lintegral_prod_right'
    rw [act_succ _ _ hG,act_succ _ _ (hm _)]
    simp_rw [ih (1-e)]
    by_cases h : Even n <;> simp [Nat.even_add_one,h]

end LPP.Burke
