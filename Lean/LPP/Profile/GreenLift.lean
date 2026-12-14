module

public import LPP.Profile.GreenTriangle
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Tactic.Linarith

/-!
# Lifted translation and the horizontal-then-vertical replacement, pp. 53–54

The two added weights may be absorbed into the functions F and J.
Both integrals are oriented, including for a decreasing input segment.
For zero lift the equality requires only a continuous test.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology
open scoped NNReal Interval

namespace LPP.Profile

def liftCurve (p q a t : ℝ) : ℝ × ℝ := (max (p+a) t, max t q)

def liftedLine (F J : ℝ × ℝ → ℝ) (p q a : ℝ) : ℝ :=
  lineIntegral (F ∘ liftCurve p q a) (J ∘ liftCurve p q a) p (q+a)

def replacementLine (F J : ℝ × ℝ → ℝ) (p q a : ℝ) : ℝ :=
  horizontalLine F J (p+a) (max p q+a) (max p q) +
    verticalLine F J (max p q) (q+a) (max p q+a)

theorem lipschitz_liftCurve (p q a : ℝ) : LipschitzWith 1 (liftCurve p q a) := by
  simpa using! ((LipschitzWith.const (p+a)).max (LipschitzWith.id (α := ℝ))).prodMk
    (LipschitzWith.id.max (LipschitzWith.const q))

variable {L M : ℝ≥0} {F J : ℝ × ℝ → ℝ} {p q a : ℝ}

/-- If the original second height is lower, the path can be traversed
backwards. The first coordinate stays constant in either orientation. -/
theorem replacement_of_ge (F J : ℝ × ℝ → ℝ) (hpq : q ≤ p) (ha : 0 ≤ a) :
    replacementLine F J p q a = liftedLine F J p q a := by
  have he (t : ℝ) (ht : t ∈ uIoo p (q+a)) : liftCurve p q a t = (p+a,t) := by
    have h₁ : t ≤ p+a := ht.2.le.trans (max_le (by linarith) (by linarith))
    have h₂ : q ≤ t := (le_min hpq (by linarith : q ≤ q+a)).trans ht.1.le
    simp [liftCurve, max_eq_left h₁, max_eq_left h₂]
  simp only [replacementLine, max_eq_left hpq, horizontalLine, lineIntegral_self, zero_add]
  exact lineIntegral_congr (fun t ht => congrArg F (he t ht).symm)
    (fun t ht => congrArg J (he t ht).symm)

theorem lineIntegral_clipped {f g : ℝ → ℝ} (hf : Continuous f) (hg : LipschitzWith L g)
    {b c : ℝ} (hab : a ≤ b) (hac : a ≤ c) :
    lineIntegral (fun t => f (max c t)) (fun t => g (max c t)) a b =
      lineIntegral f g c (max c b) := by
  have hzero (d : ℝ) (had : a ≤ d) (hdc : d ≤ c) :
      lineIntegral (fun t => f (max c t)) (fun t => g (max c t)) a d = 0 := by
    refine (lineIntegral_congr (G := fun _ => f c) (K := fun _ => g c) ?_ ?_).trans
      (lineIntegral_const _ _ _ _) <;> rw [uIoo_of_le had] <;> intro t ht <;>
      simp only [max_eq_left (ht.2.le.trans hdc)]
  rcases le_total b c with hbc | hcb
  · rw [max_eq_left hbc, hzero b hab hbc, lineIntegral_self]
  rw [max_eq_right hcb]
  have hl := (LipschitzWith.const c).max (LipschitzWith.id (α := ℝ))
  have h := lineIntegral_add (hf.comp hl.continuous) (hg.comp hl) a c b
  simp only [Function.comp_def, id_eq] at h
  rw [← h, hzero c hac le_rfl, zero_add]
  apply lineIntegral_congr <;> rw [uIoo_of_le hcb] <;> intro t ht <;>
    simp only [max_eq_right ht.1.le]

def elbowLine (F J : ℝ × ℝ → ℝ) (l b c : ℝ) : ℝ :=
  lineIntegral (fun t => F (max l t,t)) (fun t => J (max l t,t)) b c

/-- Cancel the common initial horizontal portion. -/
theorem replacement_difference (hf : Continuous F) (hj : LipschitzWith M J)
    (hpq : p ≤ q) (ha : 0 ≤ a) :
    replacementLine F J p q a - liftedLine F J p q a =
      horizontalLine F J (max (p+a) q) (q+a) q + verticalLine F J q (q+a) (q+a) -
        elbowLine F J (max (p+a) q) q (q+a) := by
  have hs := lineIntegral_add (hf.comp (lipschitz_liftCurve p q a).continuous)
    (hj.comp (lipschitz_liftCurve p q a)) p q (q+a)
  have h₁ : lineIntegral (F ∘ liftCurve p q a) (J ∘ liftCurve p q a) p q =
      horizontalLine F J (p+a) (max (p+a) q) q := by
    have hc : Continuous (fun t => F (t,q)) := hf.comp (by fun_prop)
    refine Eq.trans ?_ (lineIntegral_clipped hc (lipschitz_horizontal hj q) hpq
      (show p ≤ p+a by linarith))
    apply lineIntegral_congr <;> rw [uIoo_of_le hpq] <;> intro t ht <;>
      simp only [Function.comp_apply, liftCurve, max_eq_right ht.2.le]
  have h₂ : lineIntegral (F ∘ liftCurve p q a) (J ∘ liftCurve p q a) q (q+a) =
      elbowLine F J (max (p+a) q) q (q+a) := by
    apply lineIntegral_congr <;> rw [uIoo_of_le (show q ≤ q+a by linarith)] <;>
      intro t ht <;>
        simp only [Function.comp_apply, liftCurve, max_eq_left ht.1.le, max_assoc,
          max_eq_right ht.1.le]
  have hh := lineIntegral_add (hf.comp (show Continuous (fun t => (t,q)) by fun_prop))
    (lipschitz_horizontal hj q) (p+a) (max (p+a) q) (q+a)
  change horizontalLine F J (p+a) (max (p+a) q) q +
    horizontalLine F J (max (p+a) q) (q+a) q = horizontalLine F J (p+a) (q+a) q at hh
  rw [replacementLine, max_eq_right hpq, liftedLine, ← hs, h₁, h₂, ← hh]
  ring

theorem replacement_zero (hf : Continuous F) (hj : LipschitzWith M J) (p q : ℝ) :
    replacementLine F J p q 0 = liftedLine F J p q 0 := by
  rcases le_total q p with h | h
  · exact replacement_of_ge _ _ h le_rfl
  apply sub_eq_zero.mp
  rw [replacement_difference hf hj h le_rfl]
  simp [horizontalLine, verticalLine, elbowLine, max_eq_right h]


/-- Translation of the two marked heights, for example by their weights. -/
def translatePlane (x y : ℝ) (z : ℝ × ℝ) : ℝ × ℝ := (z.1+x,z.2+y)

theorem lipschitz_translatePlane (x y : ℝ) : LipschitzWith 1 (translatePlane x y) := by
  change LipschitzWith 1 (fun z : ℝ × ℝ => z + (x,y))
  simpa using! (LipschitzWith.id (α := ℝ × ℝ)).add (LipschitzWith.const (x,y))

theorem MaxOutput.translate (hj : MaxOutput J) (x y : ℝ) :
    MaxOutput (J ∘ translatePlane x y) := by
  intro a b c d hab hcd
  obtain ⟨r,p,q,h⟩ := hj _ _ _ _ (add_le_add_left hab x) (add_le_add_left hcd y)
  refine ⟨r,x+p,y+q,fun u hu v hv => ?_⟩
  have hu' : u+x ∈ Icc (a+x) (b+x) := ⟨add_le_add_left hu.1 x,add_le_add_left hu.2 x⟩
  have hv' : v+y ∈ Icc (c+y) (d+y) := ⟨add_le_add_left hv.1 y,add_le_add_left hv.2 y⟩
  simp only [Function.comp_apply, translatePlane, h _ hu' _ hv', roof, add_assoc]

theorem curl_translatePlane (F J : ℝ × ℝ → ℝ) (x y u v : ℝ) :
    curl (F ∘ translatePlane x y) (J ∘ translatePlane x y) (u,v) =
      curl F J (u+x,v+y) := by
  have h₁ (G : ℝ × ℝ → ℝ) : du (G ∘ translatePlane x y) (u,v) = du G (u+x,v+y) :=
    deriv_comp_add_const (fun t => G (t,v+y)) x u
  have h₂ (G : ℝ × ℝ → ℝ) : dv (G ∘ translatePlane x y) (u,v) = dv G (u+x,v+y) :=
    deriv_comp_add_const (fun t => G (u+x,t)) y v
  rw [curl, curl, h₁, h₁, h₂, h₂]

theorem horizontalLine_translatePlane (F J : ℝ × ℝ → ℝ) (x y a b c : ℝ) :
    horizontalLine (F ∘ translatePlane x y) (J ∘ translatePlane x y) a b c =
      horizontalLine F J (a+x) (b+x) (c+y) :=
  lineIntegral_shift (fun t => F (t,c+y)) (fun t => J (t,c+y)) a b x

theorem verticalLine_translatePlane (F J : ℝ × ℝ → ℝ) (x y a b c : ℝ) :
    verticalLine (F ∘ translatePlane x y) (J ∘ translatePlane x y) a b c =
      verticalLine F J (a+y) (b+y) (c+x) :=
  lineIntegral_shift (fun t => F (c+x,t)) (fun t => J (c+x,t)) a b y

theorem elbowLine_translatePlane (F J : ℝ × ℝ → ℝ) (x l a b : ℝ) :
    elbowLine (F ∘ translatePlane x x) (J ∘ translatePlane x x) l a b =
      elbowLine F J (l+x) (a+x) (b+x) := by
  have he := lineIntegral_shift (fun t => F (max (l+x) t,t)) (fun t => J (max (l+x) t,t)) a b x
  simpa only [elbowLine, translatePlane, Function.comp_def, max_add_add_right] using he

theorem replacement_green (hf : LipschitzWith L F) (hj : MaxOutput J)
    (hpq : p ≤ q) (ha : 0 ≤ a) :
    replacementLine F J p q a - liftedLine F J p q a =
      ∫ α in max 0 (p+a-q)..a, ∫ β in (0:ℝ)..α, curl F J (q+α,q+β) := by
  have hl : max 0 (p+a-q) ≤ a := max_le ha (by linarith only [hpq])
  have h := green_triangle (hf.comp (lipschitz_translatePlane q q)) (hj.translate q q)
    (le_max_left 0 (p+a-q)) hl
  change horizontalLine _ _ _ _ _ + verticalLine _ _ _ _ _ -
      elbowLine (F ∘ translatePlane q q) (J ∘ translatePlane q q) (max 0 (p+a-q)) 0 a =
      _ at h
  rw [horizontalLine_translatePlane, verticalLine_translatePlane, elbowLine_translatePlane,
    zero_add, ← max_add_add_right, zero_add, sub_add_cancel, max_comm q, add_comm a q] at h
  rw [replacement_difference hf.continuous hj.lipschitz hpq ha, h]
  simp only [curl_translatePlane, add_comm q]

end LPP.Profile
