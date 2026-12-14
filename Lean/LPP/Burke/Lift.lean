module

public import LPP.Burke.Profiles
public import LPP.ProfileMeasure.Spread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Lebesgue lifting commutes with interpolation of exponential profiles -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid Landscape
open ProfileMeasure (Pair add lifts continuous_lifts)

def pair (n m : ℕ) (f : Row) (w : Stack) : Pair :=
  (profile n f,profile n (centered m f w))

theorem measurable_pair (n m : ℕ) : Measurable (Function.uncurry (pair n m)) :=
  ((measurable_profile n).comp measurable_fst).prodMk
    ((measurable_profile n).comp (measurable_centered measurable_fst measurable_snd m))

theorem profile_add {n : ℕ} (hn : 0 < n) (f : Row) (a : ℝ) :
    profile n (fun i => f i + scale n 2 * a) = add (profile n f) a := by
  have hs : 0 < scale n 2 := by unfold scale; positivity
  ext x
  change blend (space n 1 * x) (fun i => f i + scale n 2 * a) / scale n 2 =
    blend (space n 1 * x) f / scale n 2 + a
  unfold blend
  field_simp
  ring

theorem profile_neg (n : ℕ) (f : Row) : profile n (-f) = - profile n f := by
  ext x
  change blend (space n 1 * x) (-f) / scale n 2 = -(blend (space n 1 * x) f / scale n 2)
  simp only [blend, Pi.neg_apply]
  ring

theorem pair_anchored {n : ℕ} (hn : 0 < n) (m : ℕ) (a : ℝ) (x : Row) (w : Stack) :
    pair n m (anchored (scale n 2*a) x) w = lifts (pair n m (walk x) w,a) := by
  rw [show anchored (scale n 2*a) x = (fun i => walk x i + scale n 2*a)
      by funext i; exact add_comm ..]
  have he : centered m (fun i => walk x i + scale n 2*a) w =
      fun i => centered m (walk x) w i + scale n 2*a := by
    funext i
    simp only [centered,Qs_add_const]
    ring
  exact Prod.ext (profile_add hn _ _) (by
    change profile n (centered m (fun i => walk x i + scale n 2*a) w) =
      add (profile n (centered m (walk x) w)) a
    rw [he,profile_add hn])

theorem pairLaw_eq (n : ℕ) (h : ℝ) (hp : p ∈ Ioo (0:ℝ) 1) :
    (pairLaw n h p : Measure Pair) = ((steps hp).prod stack).map
      (fun z => pair n ⌊(n:ℝ)*h/2⌋₊ (walk z.1) z.2) := by
  have law := (unitSteps_preserving hp).prod layers_preserving
  have hm : Measurable (fun z : Row × Stack => pair n ⌊(n:ℝ)*h/2⌋₊ (walk z.1) z.2) :=
    (measurable_pair n _).comp ((measurable_walk.comp measurable_fst).prodMk measurable_snd)
  rw [pairLaw,ProbabilityMeasure.toMeasure_map,← law.map_eq,Measure.map_map hm law.measurable]
  rfl

theorem spread_at (n : ℕ) (h : ℝ) (hn : 0 < n) {G : Pair → ℝ≥0∞}
    (hG : Measurable G) (a : ℝ) :
    (∫⁻ q, G (lifts (q,a)) ∂(pairLaw n h (1/2):Measure Pair)) =
      ∫⁻ x, ∫⁻ w, G (pair n ⌊(n:ℝ)*h/2⌋₊ (anchored (scale n 2*a) x) w)
        ∂stack ∂symmetric := by
  let m := ⌊(n:ℝ)*h/2⌋₊
  have hl : Measurable (fun q : Pair => G (lifts (q,a))) :=
    hG.comp (continuous_lifts.measurable.comp (measurable_id.prodMk measurable_const))
  have hm : Measurable (fun z : Row × Stack => pair n m (walk z.1) z.2) :=
    (measurable_pair n m).comp ((measurable_walk.comp measurable_fst).prodMk measurable_snd)
  rw [pairLaw_eq n h symmetric_rate,lintegral_map hl hm]
  simp_rw [pair_anchored hn]
  exact lintegral_prod _ (hl.comp hm).aemeasurable

end LPP.Burke
