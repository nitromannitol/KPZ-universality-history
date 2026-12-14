module

public import LPP.Burke.Reverse
public import LPP.Profile.AncestorComposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Staggered coordinates for the discrete LPP update -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile

def shift : ℤ → ℕ → ℤ
  | _,0 => 0
  | e,n+1 => shift (1-e) n + e

theorem shift_even (e : ℤ) (m : ℕ) : shift e (2*m) = (m:ℤ) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [Nat.mul_succ,shift,shift,sub_sub_cancel,ih]
    push_cast
    ring

def tape (e : ℤ) (w : Stack) : Stack := fun t => reindex (shift e t) (w t)

theorem tape_preserving (e : ℤ) : MeasurePreserving (tape e) stack stack := by
  have hi (t : ℕ) : MeasurePreserving (reindex (shift e t)) noise noise := by
    have := isProbabilityMeasure_expMeasure zero_lt_one
    exact reindex_preserving (shift e t) _
  have he := Measure.infinitePi_map_pi (fun _ : ℕ => noise)
    (f:=fun i => reindex (shift e i)) (fun i => (hi i).measurable)
  simp_rw [fun i => (hi i).map_eq] at he
  exact ⟨by unfold tape reindex; fun_prop,he⟩

theorem run_Qs (e : ℤ) (n : ℕ) (f : Row) (w : Stack) (i : ℤ) :
    run e n f (tape e w) i = Qs w n f (i+shift e n) - 2*n := by
  induction n generalizing e f w i with
  | zero => simp [run,shift]
  | succ n ih =>
    let w' : Stack := fun t k => w (t+1) (k+e)
    have he : skip (tape e w) = tape (1-e) w' := by
      funext t k
      simp only [skip,tape,w',reindex,shift,add_assoc]
    have hf : advance e f (tape e w 0) = fun k => update (w 0) f (k+e) + (-2) := by
      funext k
      simp [advance,update,tape,reindex,shift,sub_eq_add_neg]
    rw [run,he,ih,hf,Qs_add_const,Qs_cons,shift]
    unfold w'
    simp only [Qs_spatial (fun t => w (t+1)) n (update (w 0) f) (i+shift (1-e) n) e,
      Nat.cast_add,Nat.cast_one,add_assoc]
    ring

/-- The output at layer 2m, in coordinates centered about the diagonal. -/
def centered (m : ℕ) (f : Row) (w : Stack) : Row :=
  fun i => Qs w (2*m) f (i+m) - 2*((2*m:ℕ):ℝ)

theorem run_even (e : ℤ) (m : ℕ) (f : Row) (w : Stack) :
    run e (2*m) f (tape e w) = centered m f w := by
  funext i
  rw [run_Qs,shift_even]
  rfl

theorem act_even (m : ℕ) (f : Row) {G : Row → ℝ≥0∞} (hG : Measurable G) :
    act 0 (2*m) G f = ∫⁻ w, G (centered m f w) ∂stack := by
  have hm : Measurable (fun w => G (run 0 (2*m) f w)) :=
    hG.comp (measurable_run measurable_const measurable_id 0 (2*m))
  have hh := (tape_preserving 0).lintegral_comp hm
  simp_rw [run_even] at hh
  exact hh.symm

theorem reversal (m : ℕ) {F : Row → Row → ℝ≥0∞}
    (hF : Measurable (Function.uncurry F)) :
    (∫⁻ f, ∫⁻ w, F f (centered m f w) ∂stack ∂prior) =
    ∫⁻ f, ∫⁻ w, F (-(centered m f w)) (-f) ∂stack ∂prior := by
  have he := detailed 0 (2*m) hF
  rw [ite_eq_left (even_two_mul m)] at he
  refine Eq.trans (lintegral_congr ?_) (he.trans (lintegral_congr ?_))
  · intro f
    exact (act_even m f (G:=F f) (hF.comp (measurable_const.prodMk measurable_id))).symm
  · intro f
    exact act_even m f (G:=fun y => F (-y) (-f))
      (hF.comp (measurable_neg.prodMk measurable_const))

end LPP.Burke
