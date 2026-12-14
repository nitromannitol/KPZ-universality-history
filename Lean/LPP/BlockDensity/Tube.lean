module

public import LPP.BlockDensity.Prices
import Mathlib.Tactic.Linarith

/-! # Finite lists of allowed paths with arbitrary exterior prices -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped ENNReal

namespace LPP.BlockDensity
open Layer Priced

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {k : ℕ} {r : ℤ}
  {A : ℝ} {E : Set ℝ} {G : Set ArrayEnv} {S : Set Site}

/-- Restrict the maximum to any deterministic family of admissible paths,
for example those staying inside a prescribed tube. The prices may include
the whole exterior of the block. An empty list makes no contribution. -/
theorem tube_density (hμ : ConditionB μ) (hk : Regular μ k)
    {ι : Type*} {a b : ι → Site} (F : Finset ι) (π : ∀ j, Path (a j) (b j))
    (price : ι → ArrayEnv → ℝ)
    (hp : ∀ j ∈ F, Measurable (price j))
    (hout : ∀ j ∈ F, ∀ ω η, (∀ v, v ∉ S → ω v = η v) → price j ω = price j η)
    (hS : S ⊆ block r k) (I : Finset ℤ)
    (hpaths : ∀ j ∈ F, layer (a j) ≤ r ∧ r+k ≤ layer (b j) ∧
      station (π j) r ∈ I ∧ Inside S r k (π j))
    (d q : ℝ) (hA : 0 < A) (hE : MeasurableSet E) (hG : Outside S G) :
    iid μ (G ∩ {ω | F.Nonempty ∧
        best F (fun j => price j ω + (π j).centeredArrival ω d q) / A ∈ E}) ≤
      ENNReal.ofReal (bound μ k * 2^k * I.card * A) * volume E * iid μ G := by
  by_cases h : F.Nonempty
  · let f := fun (ω : ArrayEnv) j => price j ω + (π j).centeredArrival ω d q
    have hm : Measurable (fun ω => F.sup' h (f ω)) :=
      by
        have hfm (j) (hj : j ∈ F) : Measurable (fun ω => f ω j) :=
          (hp j hj).add (((π j).measurable_arrival.sub measurable_const).sub measurable_const)
        convert Finset.measurable_sup' h hfm using 1
        ext ω
        simp
    simp only [h,true_and,best_eq h]
    refine path_density hμ hk hS I d q hA hE hG
      (hE.preimage (hm.div_const A)) (fun ω => F.sup' h (f ω)/A) ?_
    intro ω hω
    obtain ⟨j,hj,he⟩ := Finset.exists_mem_eq_sup' h (f ω)
    obtain ⟨ha,hb,hi,hi'⟩ := hpaths j hj
    refine ⟨hω,_,_,π j,ha,hb,hi,hi',?_⟩
    intro η _ hη
    have hle := Finset.le_sup' (f η) hj
    rw [mul_div_cancel₀ _ hA.ne',mul_div_cancel₀ _ hA.ne',he]
    unfold f at *
    linarith only [hout j hj ω η hη,hle]
  · simp [h]

end LPP.BlockDensity
