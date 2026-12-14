module

public import LPP.Finer.Select
public import LPP.Finer.Radius
import Mathlib.Tactic.Linarith

/-! # Uniform constants for the finite list of radii -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Finer
open BlockDensity Priced LocalKernel Layer LowerTail Directional Contact Slab Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ α B ε : ℝ}

theorem uniform_plan (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁)
    (hα : α ∈ Ioo (0:ℝ) 1) (hB : 1 ≤ B) (hε : 0 < ε) (N : ℕ) :
    ∃ (C : ℝ) (T₀ : ℤ), 0 < C ∧ 0 < T₀ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ {H : ℤ} (hH : 0 < H), T₀ ≤ H → IsRecord μ p hH α B →
      ∀ n : ℕ, 1 ≤ n → n ≤ N → ∀ (s : ℤ) (c : ℝ), ∃ (P : Plan) (L : ℝ),
        P.Ready ∧ P.s = s ∧ P.H = H ∧ P.v = fraction (ρ μ p) ∧ P.c = c ∧
        P.w = width μ p hH ∧ P.D = (n:ℝ) ∧
        (iid μ).real {ω | ¬ P.Captured ω} ≤ ε ∧ P.Certified μ (Shape.slope μ p) (price μ p) L ∧
        (P.m:ℝ)*P.G.card*L ≤ C/costScale μ p hH := by
  choose C T hC hT h using fun n : ℕ =>
    select_plan hμ hp₀ hI hα hB (le_max_left (1:ℝ) (n:ℝ)) hε
  have hn : (Finset.range (N+1)).Nonempty := ⟨0,Finset.mem_range.mpr (by omega)⟩
  obtain ⟨i,_,hi⟩ := Finset.exists_max_image _ C hn
  obtain ⟨j,_,hj⟩ := Finset.exists_max_image _ T hn
  refine ⟨C i,T j,hC i,hT j,?_⟩
  intro p hp H hH h₀ hrec n hn₀ hn' s c
  have hm : n ∈ Finset.range (N+1) := Finset.mem_range.mpr (by omega)
  obtain ⟨P,L,hr,hs,ht,hv,hc,hw,hd,hcap,hcert,hcost⟩ :=
    h n p hp hH ((hj n hm).trans h₀) hrec s c
  rw [max_eq_right (show (1:ℝ) ≤ n by exact_mod_cast hn₀)] at hd
  exact ⟨P,L,hr,hs,ht,hv,hc,hw,hd,hcap,hcert,hcost.trans
    (div_le_div_of_nonneg_right (hi n hm) (costScale_pos hμ (hp₀.trans_le hp.1) hH).le)⟩

end LPP.Finer

