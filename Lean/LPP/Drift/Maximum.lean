module

public import LPP.Drift.Initial
public import LPP.StationaryOutput.Rates
public import LPP.InputSlab.Proposition
public import LPP.ParabolicPoint.Geometry
public import LPP.Evolution.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Maxima on the lattice and the continuum, pp. 151–152 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.Drift
open Landscape Profile Stationary TightGrid StationaryOutput Contact Shape
open ProfileIdentify (Curve Law)
open ReportRatio (D)

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b m h y : ℝ}
    {N : ℕ} {k : ℕ → ℕ} {W : Law}

open StartLaw (Feasible array start)
open InputSlab (slab)
open Evolution (Localized out score input)
open FieldLimit (approaches_snap)
open LimitCut (snap layer_snap)

def location (N : ℕ) (v β h y : ℝ) :=
  ((terminal N v β h y:ℝ) - v*⌊(N:ℝ)*h⌋)/space N β

def response (N : ℕ) (v α β d b h y : ℝ) (s : State) :=
  output N α d b ⌊(N:ℝ)*h⌋ (terminal N v β h y) s

def pair (N : ℕ) (v α β d b h m : ℝ) (s : State) : Curve × Sheet :=
  (initial N α β d m s,slab N v α β d b h (array s))

def test (p : Curve × Sheet) (x y : ℝ) := p.1 x + p.2 (x,y)

def Good (N : ℕ) (v α β d b h m y R : ℝ) (s : State) : Prop :=
  let p := pair N v α β d b h m s
  let Y := location N v β h y
  let O := response N v α β d b h y s
  (∃ x ∈ Icc (-R) R, test p x Y = O) ∧
    ∀ i : ℤ, Feasible ⌊(N:ℝ)*h⌋ (terminal N v β h y) i →
      test p (i/space N β) Y ≤ O

theorem test_continuous : Continuous (fun t : (Curve × Sheet) × ℝ × ℝ =>
    test t.1 t.2.1 t.2.2) := by
  unfold test
  fun_prop

theorem test_limit {p : ℕ → Curve × Sheet} {P : Curve × Sheet}
    {x z : ℕ → ℝ} {u : ℝ} (hp : Tendsto p atTop (𝓝 P)) (hx : Tendsto x atTop (𝓝 u))
    (hz : Tendsto z atTop (𝓝 y)) :
    Tendsto (fun n => test (p n) (x n) (z n)) atTop (𝓝 (test P u y)) :=
  ((continuous_fst.continuousAt.tendsto.comp hp).eval hx).add
    ((continuous_snd.continuousAt.tendsto.comp hp).eval (hx.prodMk_nhds hz))

theorem feasible (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) (hβ : 0 < β)
    (hh : 0 < h) (x y : ℝ) (hk : Tendsto k atTop atTop) :
    ∀ᶠ n in atTop, Feasible ⌊(k n:ℝ)*h⌋ (terminal (k n) v β h y) ⌊space (k n) β*x⌋ := by
  have ht := ParabolicPoint.aligned hμ hv hk hβ hh
    (approaches_snap hk hβ v (0,x)) (approaches_snap hk hβ v (h,y))
  filter_upwards [ht] with n hn
  simpa only [Feasible,terminal_site,LimitCut.snap,mul_zero,zero_add,Int.floor_zero] using hn.2.1

theorem snapped (hk : Tendsto k atTop atTop) (hβ : 0 < β) (x : ℝ) :
    Tendsto (fun n => (⌊space (k n) β*x⌋:ℝ) / space (k n) β) atTop (𝓝 x) :=
  (tendsto_pi_nhds.mp (ProfileCompare.points_limit (space_tendsto hk hβ)
    (fun _ : Unit => x))) ()

theorem response_limit {s : ℕ → State} {M : Landscape.Field} {f : Curve} {R : ℝ}
    (hμ : ConditionB μ) (hv : v ∈ Ioo (0:ℝ) 1) (hβ : 0 < β) (hh : 0 < h)
    (hk : Tendsto k atTop atTop) (hl : Localized hh f M)
    (hg : ∀ n, Good (k n) v α β d b h m y R (s n))
    (hp : Tendsto (fun n => pair (k n) v α β d b h m (s n)) atTop (𝓝 (f,slice hh M))) :
    Tendsto (fun n => response (k n) v α β d b h y (s n)) atTop (𝓝 (out hh f M y)) := by
  choose x hx he using fun n => (hg n).1
  obtain ⟨⟨u,hu⟩,hb⟩ := hl.exists_max y
  have hy : Tendsto (fun n => location (k n) v β h y) atTop (𝓝 y) :=
    (terminal_tendsto hβ v h y).comp hk
  have hu' := test_limit hp (snapped hk hβ u) hy
  change Tendsto _ _ (𝓝 (score hh f M u y)) at hu'
  rw [hl.out_apply]
  apply tendsto_of_subseq_tendsto
  intro j hj
  obtain ⟨z,_,t,ht,hz⟩ := isCompact_Icc.tendsto_subseq (x:=x ∘ j) (fun n => hx _)
  have hρ := hj.comp ht.tendsto_atTop
  have hq := test_limit (hp.comp hρ) hz (hy.comp hρ)
  have heq : score hh f M z y = Evolution.value hh f M y := by
    refine le_antisymm (hb z) ?_
    rw [← hu]
    refine le_of_tendsto_of_tendsto (hu'.comp hρ) hq ?_
    filter_upwards [hρ.eventually (feasible hμ hv hβ hh u y hk)] with n hn
    exact ((hg (j (t n))).2 _ hn).trans_eq (he _).symm
  refine ⟨t,?_⟩
  rw [← heq]
  exact hq.congr' (Eventually.of_forall fun n => he (j (t n)))

end LPP.Drift
