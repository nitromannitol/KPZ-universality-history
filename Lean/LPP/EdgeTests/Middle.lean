module

public import LPP.EdgeTests.Regions
public import LPP.EdgeTests.Measurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The three observable groups for a pair of cuts -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.EdgeTests
open Landscape ParabolicBox Evolution HeightChange TwoSided
open StripLaw (Family Coupled zones)
open LocalChange (joint truncated)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
    {h r ε u v : ℝ} {hh : 0 < h} {S : Finset ℝ} {O : Finset ↥S} {x a b y : S}
    {Q : ProbabilityMeasure (Family S)}

def middle (hh : 0 < h) (r : ℝ) (O : Finset ↥S) (a b : S) (u v : ℝ)
    (w : Sample S) : Data O :=
  ((output hh r a w - B w u,B w v - output hh r b w),
    fun i => output hh r i.val w - output hh r a w)

def left (hh : 0 < h) (r : ℝ) (x : S) (u : ℝ) (e : Bool) (w : Sample S) :=
  B w u - B w x - (if e then d hh r x w else 0)

def right (hh : 0 < h) (r : ℝ) (y : S) (v : ℝ) (e : Bool) (w : Sample S) :=
  B w y - B w v + (if e then d hh r y w else 0)

@[fun_prop] theorem measurable_middle (hh : 0 < h) (hr : 0 ≤ r) (O : Finset ↥S)
    (a b : S) (u v : ℝ) : Measurable (middle hh r O a b u v) := by
  unfold middle
  fun_prop

@[fun_prop] theorem measurable_left (hh : 0 < h) (hr : 0 ≤ r) (x : S) (u : ℝ)
    (e : Bool) : Measurable (left hh r x u e) := by
  unfold left
  cases e <;> simp <;> fun_prop

@[fun_prop] theorem measurable_right (hh : 0 < h) (hr : 0 ≤ r) (y : S) (v : ℝ)
    (e : Bool) : Measurable (right hh r y v e) := by
  unfold right
  cases e <;> simp <;> fun_prop

theorem left_piece (hh : 0 < h) (hw : Window r O x a b y)
    (hc : Cuts r x a b y u v) (e : Bool) (w : Sample S) :
    left hh r x u e (piece (x-r) u {x} w) = left hh r x u e w := by
  have hr : 0 ≤ r := zero_le_one.trans hw.radius
  have hu : (x:ℝ) ≤ u := by linarith only [hr,hc.xu]
  rw [left,left,piece_d (u := x-r) hh hr (show x ∈ ({x} : Set ↥S) from rfl)
    (by linarith only [hr]) hc.xu,
    piece_B (u := x-r) (v := u) (i := u) (j := x) {x} ⟨by linarith only [hr,hu],le_rfl⟩ ⟨sub_le_self _ hr,hu⟩]

theorem right_piece (hh : 0 < h) (hw : Window r O x a b y)
    (hc : Cuts r x a b y u v) (e : Bool) (w : Sample S) :
    right hh r y v e (piece v (y+r) {y} w) = right hh r y v e w := by
  have hr : 0 ≤ r := zero_le_one.trans hw.radius
  have hv : v ≤ (y:ℝ) := by linarith only [hr,hc.vy]
  rw [right,right,piece_d (v := y+r) hh hr (show y ∈ ({y} : Set ↥S) from rfl)
    hc.vy (by linarith only [hr]),
    piece_B (u := v) (v := y+r) (i := y) (j := v) {y} ⟨hv,le_add_of_nonneg_right hr⟩ ⟨le_rfl,by linarith only [hr,hv]⟩]

theorem middle_piece (hh : 0 < h) (hw : Window r O x a b y)
    (hc : Cuts r x a b y u v) (w : Sample S) :
    middle hh r O a b u v (piece u v (O:Set ↥S) w) = middle hh r O a b u v w := by
  have hr : 0 ≤ r := zero_le_one.trans hw.radius
  have hlo (i : S) (hi : i ∈ O) : u ≤ (i:ℝ)-r/2 := by
    linarith only [hc.ua,(hw.inside i hi).1]
  have hhi (i : S) (hi : i ∈ O) : (i:ℝ)+r/2 ≤ v := by
    linarith only [hc.bv,(hw.inside i hi).2]
  have hi (i : S) (hi : i ∈ O) : (i:ℝ) ∈ Icc u v := by
    constructor <;> linarith only [hr,hlo i hi,hhi i hi]
  have huv := (hi a hw.start).1.trans (hi a hw.start).2
  have he (i : S) (h : i ∈ O) :=
    piece_d hh hr (show i ∈ (O:Set ↥S) from h) (hlo i h) (hhi i h) w
  have hb := piece_B (O:Set ↥S) (hi b hw.finish) (show v ∈ Icc u v from ⟨huv,le_rfl⟩) w
  have ha := piece_B (O:Set ↥S) (hi a hw.start) (show u ∈ Icc u v from ⟨le_rfl,huv⟩) w
  apply Prod.ext
  · apply Prod.ext
    · simp only [middle,output,he a hw.start]
      linarith only [ha]
    simp only [middle,output,he b hw.finish]
    linarith only [hb]
  funext i
  simp only [middle,output,he a hw.start,he i.val i.property]
  linarith only [piece_B (O:Set ↥S) (hi i.val i.property) (hi a hw.start) w]

theorem observe_split (hh : 0 < h) (r : ℝ) (O : Finset ↥S) (x a b y : S)
    (u v : ℝ) (e : Bool) (w : Sample S) :
    observe hh r O x a b y e w =
      ((left hh r x u e w + (middle hh r O a b u v w).1.1,
        right hh r y v e w + (middle hh r O a b u v w).1.2),
          (middle hh r O a b u v w).2) := by
  refine Prod.ext ?_ rfl
  apply Prod.ext <;> cases e <;> simp [LPP.EdgeTests.left,LPP.EdgeTests.right,middle,observe,output] <;> ring

end LPP.EdgeTests
