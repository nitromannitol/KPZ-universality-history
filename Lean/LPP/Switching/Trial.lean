module

public import LPP.Switching.Independent
public import LPP.Switching.Measure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Cutting out a stretch and resampling the future -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped Classical ENNReal

namespace LPP.Switching
open Landscape ParabolicBox Evolution HeightChange TwoSided EdgeTests
open StripLaw (Family Coupled zones)
open LocalChange (joint)

variable {h r ε a b Δ : ℝ} {hh : 0 < h} {S : Finset ℝ}
    {W : ProbabilityMeasure Curve} {ν : ProbabilityMeasure Landscape.Field}
    {Q Q' : ProbabilityMeasure (Family S)}

namespace Grid
variable (g : Grid S r a b)
    {O : Finset ℝ} {L U : ℝ → ℝ}

def tailTest (hh : 0 < h) (O : Finset ℝ) (L U : ℝ → ℝ)
    (i : ℕ) (e : Bool) (u z : ℝ) : Set (Sample S) :=
  {w | g.run O L U (g.N-i) i e (levels hh r u z w)}

def select (hh : 0 < h) (O : Finset ℝ) (L U : ℝ → ℝ)
    (i j : ℕ) (e : Bool) (u z : ℝ) : Set (Sample S) :=
  {w | g.first O L U i j e (g.feed hh i j e u z w).1}

def finish (hh : 0 < h) (O : Finset ℝ) (L U : ℝ → ℝ)
    (i j : ℕ) (e : Bool) : Set (Feed S × Sample S) :=
  {p | g.first O L U i j e p.1.1 ∧
    p.2 ∈ g.tailTest hh O L U (j+1) (!e) (g.endpoint j e) p.1.2}

def trial (hh : 0 < h) (O : Finset ℝ) (L U : ℝ → ℝ)
    (i j : ℕ) (e : Bool) (u z : ℝ) : Set (Sample S × Sample S) :=
  Prod.map (g.feed hh i j e u z) id ⁻¹' g.finish hh O L U i j e

theorem measurable_select (hh : 0 < h) (hr : 0 ≤ r) (O : Finset ℝ)
    (L U : ℝ → ℝ) (i j : ℕ) (e : Bool) (u z : ℝ) :
    MeasurableSet (g.select hh O L U i j e u z) :=
  (g.measurable_first O L U i j e).preimage (g.measurable_feed hh hr i j e u z).fst

theorem measurable_finish (hh : 0 < h) (hr : 0 ≤ r) (O : Finset ℝ)
    (L U : ℝ → ℝ) (i j : ℕ) (e : Bool) : MeasurableSet (g.finish hh O L U i j e) :=
  ((g.measurable_first O L U i j e).preimage measurable_fst.fst).inter
    ((g.measurable_run O L U (g.N-(j+1)) (j+1) (!e)).preimage
      ((measurable_levels hh hr (g.endpoint j e)).comp
        (measurable_fst.snd.prodMk measurable_snd)))

theorem measurable_trial (hh : 0 < h) (hr : 0 ≤ r) (O : Finset ℝ)
    (L U : ℝ → ℝ) (i j : ℕ) (e : Bool) (u z : ℝ) :
    MeasurableSet (g.trial hh O L U i j e u z) :=
  (g.measurable_finish hh hr O L U i j e).preimage
    ((g.measurable_feed hh hr i j e u z).prodMap measurable_id)

theorem trial_iff (hh : 0 < h) (O : Finset ℝ) (L U : ℝ → ℝ) {i j : ℕ} (hij : i ≤ j)
    (hj : j ≤ g.N) (e : Bool) (u z : ℝ) (w : Sample S) :
    (w,w) ∈ g.trial hh O L U i j e u z ↔
      g.first O L U i j e (levels hh r u z w e) ∧
      g.run O L U (g.N-(j+1)) (j+1) (!e) (levels hh r u z w) := by
  have he : levels hh r (g.endpoint j e) (g.feed hh i j e u z w).2 w = levels hh r u z w := by
    funext c t
    simp only [feed,levels]
    ring
  change (g.first _ _ _ _ _ _ (g.feed hh i j e u z w).1 ∧
    g.run _ _ _ _ _ _ (levels _ _ _ (g.feed hh i j e u z w).2 w)) ↔ _
  rw [he,g.first_feed hh hij hj e u z w]

theorem fresh_trial (hW : IsBrownian W) (hQ : Coupled ν hh r ε Q) (hr : 1 ≤ r)
    (O : Finset ℝ) (L U : ℝ → ℝ) {i j : ℕ} (hij : i ≤ j)
    (hj : j ≤ g.N) {e : Bool} {u : ℝ} (hu : g.Starts i e u) (z : ℝ) :
    (joint W Q).real {w | (w,w) ∈ g.trial hh O L U i j e u z} =
      ((joint W Q).prod (joint W Q)).real (g.trial hh O L U i j e u z) := by
  obtain ⟨h₁,h₂,h₃⟩ := g.cut_bounds hr hij hj hu
  have h₄ := (h₁.trans (g.mono hij hj)).trans h₂
  refine independent_diagonal (measurable_piece ..) (measurable_piece ..)
    (cut_independent hW hQ hr h₄ h₃) (g.measurable_trial hh (by linarith) O L U i j e u z) ?_
  intro w v
  simp only [trial,mem_preimage,Prod.map_apply,id_eq,finish,tailTest,mem_ofPred_eq,
    g.feed_piece hh hr hij hj hu,g.run_piece hh hr O L U (!e) (fun h => g.next_starts h e)]

end Grid

end LPP.Switching
