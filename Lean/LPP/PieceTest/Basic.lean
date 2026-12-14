module

public import LPP.Walk.Pairs
public import LPP.TestPieces.Rounding
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Short and long inputs to one piece of the central test -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.PieceTest
open BlockDensity ProbabilityTheory Layer LowerTail Directional Slab
open Real (log)
open Stationary Ancestors Walk TestPieces
open scoped Classical

/-- At length at most H, either end may be prescribed. -/
def Ends (μ : Measure ℝ) (ω : ArrayEnv) (V : Site → ℝ) (d b A B H D : ℝ) (l r : ℤ) :=
  ∀ s t : ℤ, l ≤ s → s ≤ t → t ≤ r → (t:ℝ)-s ≤ H →
    ∀ a : Site, (layer a = s ∨ layer a = t) → |V a| ≤ B →
      Small μ none ω V d b A s t a D

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ω : ArrayEnv}
    {p v c θ R Z K A W B M D H : ℝ} {l U : ℤ} {hU : 0 < U}

theorem bridges (hk : Comparable A W (costScale μ p hU) (width μ p hU) K)
    (hu : UniformPairs μ p hU l c R θ Z ω) (hw : WindowCommunicates μ p hU l c R)
    (hZ : 1 ≤ Z) (hR : K*(B+2) ≤ R) (hM : (U:ℝ)/R ≤ M) (hm : 1 ≤ M) (hB : 0 ≤ B)
    (hW : 1 ≤ W) (hH : M ≤ H) (hD : D ≤ 1)
    (h : Ends μ ω (x (velocity μ p) c W) (Shape.slope μ p) (Shape.price μ p)
      A B H D l (l+U)) :
    Bridges μ ω (x (velocity μ p) c W) (Shape.slope μ p) (Shape.price μ p)
      A B M (K*Z) l (l+U) := by
  refine ⟨hB,hm,one_le_mul_of_one_le_of_one_le hk.one hZ,?_,?_,?_⟩
  · intro t
    obtain ⟨i,hi⟩ := rounding_x hk.width (j₀:=0) (θ:=1)
      (by simpa [decay] using (one_div_le_one_div_of_le zero_lt_one hW)) (velocity μ p) c t 0
    exact ⟨site i t,layer_site ..,by simpa [decay] using hi⟩
  · exact fun s t hl ht hr he a ha hx =>
      (h s t hl ht hr (he.trans hH) a ha hx).mono hD
  exact fun _ _ => across_pairs hk hu hw (zero_le_one.trans hZ) hR hM (zero_lt_one.trans_le hm)

variable {σ σ' : State} {X Y d η r G F : ℝ}

theorem both_ends
    (hk : Comparable A W (costScale μ p hU) (width μ p hU) K)
    (hb : ShortSetup μ p hU l c X Y d θ η R r G σ)
    (hf : ShortSetup μ p hU (-(l+U)) (-c) X Y d θ η R r G σ')
    (he : environment σ' = halfTurn 0 (environment σ))
    (hw : ∀ z, environment σ z ∈ Icc (0:ℝ) 1)
    (hR : K*B ≤ R) (hH : H/U ≤ r) (h₁ : Y*(r+G)^η ≤ F) (h₂ : G+G ≤ F)
    (hD : K*F+1/A ≤ D) :
    Ends μ (environment σ) (x (velocity μ p) c W) (Shape.slope μ p) (Shape.price μ p)
      A B H D l (l+U) := by
  intro s t hl ht hr hτ a ha hx
  have hF := (add_nonneg hb.drift.1 hb.drift.1).trans h₂
  have hU' : 0 < (U:ℝ) := Int.cast_pos.mpr hU
  have ha' : |coord μ p hU c a| ≤ R :=
    (hk.x_le _ _ _).trans ((mul_le_mul_of_nonneg_left hx (zero_le_one.trans hk.one)).trans hR)
  have hh := (div_le_div_of_nonneg_right hτ hU'.le).trans hH
  rcases ha with ha|ha
  · subst s
    have hi : |coord μ p hU (-c) (-a)| ≤ R := by
      rw [coord,x_neg,abs_neg]
      exact ha'
    have hj : ((layer (-a):ℝ)-↑(-t:ℤ))/U ≤ r := by
      rw [layer_neg,Int.cast_neg,Int.cast_neg,neg_sub_neg]
      exact hh
    have hm := hf.terminal (s:=-t) (by omega) (by rw [layer_neg]; omega)
      (by rw [layer_neg]; omega) hj hi h₁ h₂
    have hw' : ∀ z, environment σ' z ∈ Icc (0:ℝ) 1 := by
      rw [he]
      exact fun z => hw (0-z)
    have hh' := ((hm.rescale hk hF).turn (by rw [layer_neg]; omega) rfl hk.cost hw').mono hD
    have ht' : halfTurn 0 (environment σ') = environment σ := by
      rw [he]
      funext z
      simp [halfTurn]
    simpa only [ht',layer_neg,neg_neg] using hh'
  subst t
  exact ((hb.terminal hl ht hr hh ha' h₁ h₂).rescale hk hF).mono
    ((le_add_of_nonneg_right (one_div_nonneg.mpr hk.cost.le)).trans hD)

end LPP.PieceTest
