module

public import LPP.Profile.GreenBasic
import Mathlib.Tactic.Linarith

/-!
# Outputs of a two-site experiment, p. 54

On a compact box, a missing affine term is represented by choosing a
sufficiently low intercept. This avoids infinite values even when all
maximizing paths use the same input site.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology
open scoped NNReal Interval

namespace LPP.Profile

def horizontalLine (F J : ℝ × ℝ → ℝ) (a b c : ℝ) : ℝ :=
  lineIntegral (fun t => F (t,c)) (fun t => J (t,c)) a b

def verticalLine (F J : ℝ × ℝ → ℝ) (c d a : ℝ) : ℝ :=
  lineIntegral (fun t => F (a,t)) (fun t => J (a,t)) c d

def roof (r p q : ℝ) (z : ℝ × ℝ) : ℝ := max r (max (z.1+p) (z.2+q))

def MaxOutput (J : ℝ × ℝ → ℝ) : Prop :=
  ∀ a b c d : ℝ, a ≤ b → c ≤ d → ∃ r p q : ℝ,
    ∀ u ∈ Icc a b, ∀ v ∈ Icc c d, J (u,v) = roof r p q (u,v)

variable {F J : ℝ × ℝ → ℝ}

theorem lipschitz_roof (r p q : ℝ) : LipschitzWith 1 (roof r p q) := by
  have hx : LipschitzWith 1 (fun z : ℝ × ℝ => z.1 + p) := by
    simpa using LipschitzWith.prod_fst.add (LipschitzWith.const p)
  have hy : LipschitzWith 1 (fun z : ℝ × ℝ => z.2 + q) := by
    simpa using LipschitzWith.prod_snd.add (LipschitzWith.const q)
  simpa using! (LipschitzWith.const r).max (hx.max hy)

theorem MaxOutput.lipschitz (hj : MaxOutput J) : LipschitzWith 1 J := by
  rintro ⟨u,v⟩ ⟨u',v'⟩
  obtain ⟨r,p,q,h⟩ := hj _ _ _ _ (min_le_max (a := u) (b := u'))
    (min_le_max (a := v) (b := v'))
  rw [h _ left_mem_uIcc _ left_mem_uIcc, h _ right_mem_uIcc _ right_mem_uIcc]
  exact lipschitz_roof r p q _ _

theorem MaxOutput.const (k : ℝ) : MaxOutput (fun _ => k) := by
  intro a b c d _ _
  refine ⟨k, k-b, k-d, fun u hu v hv => ?_⟩
  exact (max_eq_left (max_le (by linarith only [hu.2]) (by linarith only [hv.2]))).symm

theorem MaxOutput.fst : MaxOutput Prod.fst := by
  intro a b c d _ _
  refine ⟨a, 0, a-d, fun u hu v hv => ?_⟩
  simp only [roof, add_zero, max_eq_left (show v + (a-d) ≤ u by linarith only [hu.1,hv.2]),
    max_eq_right hu.1]

theorem MaxOutput.snd : MaxOutput Prod.snd := by
  intro a b c d _ _
  refine ⟨c, c-b, 0, fun u hu v hv => ?_⟩
  simp only [roof, add_zero, max_eq_right (show u + (c-b) ≤ v by linarith only [hu.2,hv.1]),
    max_eq_right hv.1]

theorem MaxOutput.add_const (hj : MaxOutput J) (k : ℝ) : MaxOutput (fun z => J z + k) := by
  intro a b c d hab hcd
  obtain ⟨r,p,q,h⟩ := hj _ _ _ _ hab hcd
  refine ⟨r+k,p+k,q+k,fun u hu v hv => ?_⟩
  dsimp only
  rw [h u hu v hv]
  simp [roof, ← max_add_add_right, add_assoc]

theorem MaxOutput.const_add (hj : MaxOutput J) (k : ℝ) : MaxOutput (fun z => k + J z) := by
  simpa only [add_comm k] using hj.add_const k

theorem MaxOutput.max_output (hf : MaxOutput F) (hj : MaxOutput J) :
    MaxOutput (fun z => max (F z) (J z)) := by
  intro a b c d hab hcd
  obtain ⟨r,p,q,h⟩ := hf _ _ _ _ hab hcd
  obtain ⟨r',p',q',h'⟩ := hj _ _ _ _ hab hcd
  refine ⟨max r r',max p p',max q q',fun u hu v hv => ?_⟩
  dsimp only
  rw [h u hu v hv, h' u hu v hv]
  simp only [roof, ← max_add_add_left]
  ac_rfl

def foldTriangle (z : ℝ × ℝ) : ℝ × ℝ := (max z.1 z.2,z.2)

theorem lipschitz_foldTriangle : LipschitzWith 1 foldTriangle := by
  simpa using! ((LipschitzWith.prod_fst (α := ℝ) (β := ℝ)).max
    LipschitzWith.prod_snd).prodMk LipschitzWith.prod_snd

theorem MaxOutput.fold (hj : MaxOutput J) : MaxOutput (J ∘ foldTriangle) := by
  intro a b c d hab hcd
  obtain ⟨r,p,q,h⟩ := hj a _ _ _ (hab.trans (le_max_left b d)) hcd
  refine ⟨r,p,max p q,fun u hu v hv => ?_⟩
  have hv' : max u v ∈ Icc a (max b d) :=
    ⟨hu.1.trans (le_max_left ..), max_le_max hu.2 hv.2⟩
  simp only [Function.comp_apply, foldTriangle, h _ hv' _ hv, roof,
    ← max_add_add_left, ← max_add_add_right, max_assoc]

end LPP.Profile
