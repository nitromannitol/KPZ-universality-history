module

public import LPP.ThreeBrownian.Exchange
public import LPP.ThreeBrownian.Test
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Testing collisions of the outward Brownian paths -/

@[expose] public section
noncomputable section
open Set MeasureTheory ProbabilityTheory Filter
open scoped Topology ENNReal

namespace LPP.ThreeBrownian

open Evolution TwoSided BrownianSupport

variable {W : ProbabilityMeasure Curve} {a b x t d ε : ℝ}

def pos (x d s : ℝ) (z : Trio Curve) : Trio ℝ :=
  ((z.1.1 s-z.1.1 x-2*d,z.1.2 s-z.1.2 x+2*d),z.2 s-z.2 x)

def gap (i : Bool) (p : Trio ℝ) : ℝ := if i then p.1.2-p.2 else p.2-p.1.1

def orderedEvent (x d : ℝ) : Set (Trio Curve) :=
  {z | ∀ s ∈ Icc (x-1) (x+1), ∀ i : Bool, d ≤ gap i (pos x d s z)}

theorem continuous_pos (x d s : ℝ) : Continuous (pos x d s) := by
  unfold pos
  fun_prop

theorem continuous_gap (i : Bool) : Continuous (gap i) := by
  unfold gap
  split <;> fun_prop

theorem closed_orderedEvent (x d : ℝ) : IsClosed (orderedEvent x d) := by
  simp only [orderedEvent,ofPred_forall]
  exact isClosed_iInter fun s => isClosed_iInter fun _ => isClosed_iInter fun i =>
    isClosed_le continuous_const ((continuous_gap i).comp (continuous_pos ..))

def signProduct (x d : ℝ) (z : Trio Curve) : ℝ :=
  alt d (pos x d (x+1) z) * alt d (pos x d (x-1) z)

theorem signProduct_integrable (W : ProbabilityMeasure Curve) (x d : ℝ) :
    Integrable (signProduct x d) (law W) := by
  have hc : Continuous (signProduct x d) :=
    ((continuous_alt d).comp (continuous_pos ..)).mul ((continuous_alt d).comp (continuous_pos ..))
  refine (integrable_const (1:ℝ)).mono' hc.aestronglyMeasurable (.of_forall fun z => ?_)
  rw [Real.norm_eq_abs]
  exact abs_prod (abs_alt ..) (abs_alt ..)

theorem signProduct_ordered {z : Trio Curve} (hd : 0 < d) (h : z ∈ orderedEvent x d) :
    signProduct x d z = 1 := by
  have ht (s : ℝ) (hs : s ∈ Icc (x-1) (x+1)) : alt d (pos x d s z) = 1 :=
    alt_one hd (h s hs false) (h s hs true)
  rw [signProduct,ht _ ⟨by linarith,le_rfl⟩,ht _ ⟨le_rfl,by linarith⟩,one_mul]

abbrev Index (x : ℝ) := Ioo (x-1) (x+1) × Bool

def detect (x d ε : ℝ) (k : Index x) : Set (Trio Curve) :=
  {z | |gap k.2 (pos x d k.1 z)| < ε*d}

theorem detect_open (x d ε : ℝ) (k : Index x) : IsOpen (detect x d ε k) :=
  isOpen_lt (((continuous_gap _).comp (continuous_pos ..)).abs) continuous_const

theorem signProduct_undetected {z : Trio Curve} (hd : 0 < d) (he : 0 < ε)
    (h : ∀ k, z ∉ detect x d ε k) : 0 ≤ signProduct x d z := by
  have hg (i : Bool) : 0 ≤ gap i (pos x d (x+1) z) ∧ 0 ≤ gap i (pos x d (x-1) z) := by
    let f := fun s => gap i (pos x d s z)
    have hc : Continuous f := (continuous_gap i).comp (by unfold pos; fun_prop)
    have hp : 0 < f x := by
      cases i <;> simp [f,gap,pos] <;> linarith
    have hn : ∀ s ∈ Ioo (x-1) (x+1), f s ≠ 0 := by
      intro s hs hf
      apply h (⟨s,hs⟩,i)
      change |f s| < ε*d
      rw [hf,abs_zero]
      exact mul_pos he hd
    constructor
    · by_contra! hh
      obtain ⟨s,hs,hf⟩ := intermediate_value_Ioo' (show x ≤ x+1 by linarith)
        hc.continuousOn (show 0 ∈ Ioo (f (x+1)) (f x) from ⟨hh,hp⟩)
      exact hn s ⟨by linarith [hs.1],hs.2⟩ hf
    · by_contra! hh
      obtain ⟨s,hs,hf⟩ := intermediate_value_Ioo (show x-1 ≤ x by linarith)
        hc.continuousOn (show 0 ∈ Ioo (f (x-1)) (f x) from ⟨hh,hp⟩)
      exact hn s ⟨hs.1,by linarith [hs.2]⟩ hf
  exact mul_nonneg (alt_nonneg hd (sub_nonneg.mp (hg false).1) (sub_nonneg.mp (hg true).1))
    (alt_nonneg hd (sub_nonneg.mp (hg false).2) (sub_nonneg.mp (hg true).2))

def reflect (x : ℝ) (k : Index x) :=
  if x ≤ (k.1:ℝ) then swap k.1 (x+1) k.2 else swap (x-1) k.1 k.2

theorem reflect_preserving (hW : IsBrownian W) (x : ℝ) (k : Index x) :
    MeasurePreserving (reflect x k) (law W) (law W) := by
  unfold reflect
  split
  · exact swap_preserving hW k.1.property.2 _
  exact swap_preserving hW k.1.property.1 _

theorem pos_fixed {s : ℝ} (h : clip a b s = clip a b x) (d : ℝ) (i : Bool) (z : Trio Curve) :
    pos x d s (swap a b i z) = pos x d s z := by
  cases i <;> simp [swap,pos,blend_fixed h]

theorem detect_earlier (d ε : ℝ) (i j : Index x) (ht : |(j.1:ℝ)-x| ≤ |(i.1:ℝ)-x|) (z : Trio Curve) :
    reflect x i z ∈ detect x d ε j ↔ z ∈ detect x d ε j := by
  simp only [detect,mem_ofPred_eq,reflect]
  split
  next hi =>
    rw [abs_of_nonneg (sub_nonneg.mpr hi)] at ht
    have h : (j.1:ℝ) ≤ i.1 := by linarith [(abs_le.mp ht).2]
    rw [pos_fixed (by rw [clip,clip,max_eq_left h,max_eq_left hi])]
  next hi =>
    have hi := le_of_not_ge hi
    rw [abs_of_nonpos (sub_nonpos.mpr hi)] at ht
    have h : (i.1:ℝ) ≤ j.1 := by linarith [(abs_le.mp ht).1]
    rw [pos_fixed (by rw [clip,clip,min_eq_left (h.trans (le_max_right ..)),
      min_eq_left (hi.trans (le_max_right ..))])]

end LPP.ThreeBrownian

