module

public import LPP.CommonPrefix.Selection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Measurable backward choices for the two reference paths -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

open Layer LocalKernel RewardTubes
namespace Plan
variable {p : Plan}

open ReportMarks (Data)
variable {z : Data} {t₀ : ℤ} {x y : Site} {P₀ : ℝ} {i : Bool}

/-- The left parent is preferred whenever the two parent heights are equal.
The parent index already incorporates the marked update. -/
def pick (μ : Measure ℝ) (o : Option Site) (t₀ t : ℤ) (j : ℤ) (z : Data) : ℤ :=
  let b := Walk.parent o t j
  let h := profile μ o z t₀ (t-1)
  if h b ≤ h (b-1) then b-1 else b

def back (μ : Measure ℝ) (o : Option Site) (t₀ t j : ℤ) (z : Data) : ℕ → ℤ
  | 0 => j
  | n+1 => pick μ o t₀ (t-n) (back μ o t₀ t j z n) z

def paths (p : Plan) (μ : Measure ℝ) (o : Option Site) (t₀ : ℤ) (z : Data)
    (i : Bool) : Trace := fun t => back μ o t₀ p.s₁ (p.ref i) z (p.s₁-t).toNat

theorem measurable_back (μ : Measure ℝ) (o : Option Site) (t₀ t j : ℤ) (n : ℕ) :
    Measurable (fun z => back μ o t₀ t j z n) := by
  induction n with
  | zero => exact measurable_const
  | succ n ih =>
    have hm : Measurable (fun a : ℤ × Data => pick μ o t₀ (t-n) a.1 a.2) := by
      apply measurable_from_prod_countable_right
      intro b
      dsimp only [pick]
      exact Measurable.ite (measurableSet_le
        ((measurable_pi_apply (Walk.parent o (t-n) b)).comp (measurable_profile μ o t₀ (t-n-1)))
        ((measurable_pi_apply (Walk.parent o (t-n) b-1)).comp (measurable_profile μ o t₀ (t-n-1)))) measurable_const measurable_const
    exact hm.comp (ih.prodMk measurable_id)

theorem measurable_paths (p : Plan) (μ : Measure ℝ) (o : Option Site) (t₀ : ℤ)
    (i : Bool) (t : ℤ) :
    Measurable (fun z => p.paths μ o t₀ z i t) := measurable_back ..

theorem paths_prev (p : Plan) (μ : Measure ℝ) (o : Option Site) (z : Data)
    (t₀ : ℤ) (i : Bool) (ht : t ≤ p.s₁) :
    p.paths μ o t₀ z i (t-1) = pick μ o t₀ t (p.paths μ o t₀ z i t) z := by
  rw [paths,paths,show (p.s₁-(t-1)).toNat = (p.s₁-t).toNat+1 by omega,back,
    show p.s₁ - ((p.s₁-t).toNat : ℤ) = t by omega]

theorem paths_spec (p : Plan) (μ : Measure ℝ) (o : Option Site) (t₀ : ℤ) (z : Data) :
    p.RefPaths μ o z t₀ (p.paths μ o t₀ z) := by
  intro i
  refine ⟨⟨?_,?_⟩,by simp [paths,back]⟩
  · intro t ht
    rw [paths_prev p μ o z t₀ i ht.2]
    simp only [pick]
    split
    · exact .inl rfl
    exact .inr rfl
  intro t ht
  rw [paths_prev p μ o z t₀ i ht.2,optimal μ o z ht.1]
  unfold pick
  dsimp only
  congr 1
  split
  · exact max_eq_left (by assumption)
  exact max_eq_right (le_of_not_ge (by assumption))

end Plan
end LPP.CommonPrefix
