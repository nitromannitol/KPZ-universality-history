module

public import LPP.Burke.Run
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Reversal of any even number of integrated exponential steps -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile

private theorem act_swap (e : ℤ) (n : ℕ) (f : Row) {G : Row → Row → ℝ≥0∞}
    (hG : Measurable (Function.uncurry G)) :
    (∫⁻ u, act e n (G u) f ∂noise) = act e n (fun y => ∫⁻ u, G u y ∂noise) f := by
  have hm : Measurable (fun z : Row × Stack => G z.1 (run e n f z.2)) :=
    hG.comp (measurable_fst.prodMk (measurable_run measurable_const measurable_snd e n))
  exact lintegral_lintegral_swap (f:=fun u w => G u (run e n f w)) hm.aemeasurable

theorem detailed (e : ℤ) (n : ℕ) {F : Row → Row → ℝ≥0∞}
    (hF : Measurable (Function.uncurry F)) :
    (∫⁻ f, act e n (F f) f ∂prior) =
    ∫⁻ f, act (if Even n then e else 1-e) n (fun y => F (-y) (-f)) f ∂prior := by
  induction n generalizing e F with
  | zero =>
    simp_rw [act_zero]
    exact (prior_neg.lintegral_comp (hF.comp (measurable_id.prodMk measurable_id))).symm
  | succ n ih =>
    let d := 1-e
    let r := if Even n then d else 1-d
    have hr : (if Even (n+1) then e else 1-e) = r := by
      by_cases hn : Even n <;> simp [Nat.even_add_one,hn,d,r]
    have hd : (if Even n then r else 1-r) = d := by
      by_cases hn : Even n <;> simp [hn,r]
    rw [hr]
    let G (f g : Row) := act d n (F f) g
    have hG : Measurable (Function.uncurry G) :=
      measurable_act (F:=fun z : Row × Row => F z.1)
        (hF.comp (measurable_fst.fst.prodMk measurable_snd)) measurable_snd d n
    let H (u f y : Row) := F (-(advance d (-f) u)) y
    have hH (u : Row) : Measurable (Function.uncurry (H u)) :=
      hF.comp (((measurable_advance d).comp
        (measurable_fst.neg.prodMk measurable_const)).neg.prodMk measurable_snd)
    have hm : Measurable (fun z : Row × Row => G (-(advance d (-z.2) z.1)) z.2) :=
      hG.comp (((measurable_advance d).comp
        (measurable_snd.neg.prodMk measurable_fst)).neg.prodMk measurable_snd)
    let J (u f y : Row) := F (-(advance d y u)) (-f)
    have hJ : Measurable (fun z : Row × Row => act r n (J z.1 z.2) z.2) :=
      measurable_act (F:=fun z : Row × Row => J z.1 z.2)
        (hF.comp (((measurable_advance d).comp
          (measurable_snd.prodMk measurable_fst.fst)).neg.prodMk measurable_fst.snd.neg))
        measurable_snd r n
    calc
      _ = ∫⁻ f, ∫⁻ u, G f (advance e f u) ∂noise ∂prior := by
        exact lintegral_congr fun f => act_succ e n (show Measurable (F f) from hF.comp (measurable_const.prodMk measurable_id)) f
      _ = ∫⁻ f, ∫⁻ u, G (-(advance d f u)) (-f) ∂noise ∂prior := one_step e hG
      _ = ∫⁻ f, ∫⁻ u, G (-(advance d (-f) u)) f ∂noise ∂prior := by
        have hp : Measurable (fun f : Row => ∫⁻ u, G (-(advance d (-f) u)) f ∂noise) :=
          (hm.comp measurable_swap).lintegral_prod_right'
        refine Eq.trans ?_ (prior_neg.lintegral_comp hp)
        simp
      _ = ∫⁻ u, ∫⁻ f, act d n (H u f) f ∂prior ∂noise :=
        lintegral_lintegral_swap (f:=fun f u => G (-(advance d (-f) u)) f)
          (hm.comp measurable_swap).aemeasurable
      _ = ∫⁻ u, ∫⁻ f, act r n (J u f) f ∂prior ∂noise := by
        refine lintegral_congr fun u => ?_
        have he := ih d (hH u)
        simpa only [H,J,neg_neg,r] using he
      _ = ∫⁻ f, ∫⁻ u, act r n (J u f) f ∂noise ∂prior :=
        lintegral_lintegral_swap (f:=fun u f => act r n (J u f) f) hJ.aemeasurable
      _ = _ := by
        refine lintegral_congr fun f => ?_
        have hj : Measurable (Function.uncurry (fun u => J u f)) :=
          hF.comp (((measurable_advance d).comp measurable_swap).neg.prodMk measurable_const)
        have hneg : Measurable (fun y : Row => F (-y) (-f)) :=
          hF.comp (measurable_neg.prodMk measurable_const)
        rw [act_last r n hneg,hd]
        exact act_swap r n f hj

end LPP.Burke
