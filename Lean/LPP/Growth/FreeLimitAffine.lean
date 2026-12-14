module
public import LPP.LowerTail.FarFree
public import LPP.Shape.Strict
public import LPP.Support.QuantileAffine
import Mathlib.Probability.Independence.InfinitePi
import Mathlib.Tactic.Ring

/-! Encoding a finite window of row paths as an affine maximum, p. 70. -/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set
open scoped Topology ENNReal

namespace LPP.Growth.FreeLimit
open LowerTail Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {m : ℤ} {p q A : ℝ} {N : ℕ}

open ProbabilityTheory

/-- One independent random variable per site in a finite rectangle. -/
theorem finite_affine {ι : Type*} [Fintype ι] [Nonempty ι]
    (S : Finset Site) (a : ι → Site → ℝ) (b : ι → ℝ)
    {ε : ℝ} (ha : ∀ j v, a j v ∈ Icc (0 : ℝ) ε)
    {X : (Site → ℝ) → ℝ}
    (hX : ∀ ω r, X ω ≤ r ↔ ∀ j, b j + ∑ v ∈ S, a j v * ω v ≤ r) :
    ∃ f : ι → Fin S.card → ℝ, (∀ j i, f j i ∈ Icc (0 : ℝ) ε) ∧
      (iid μ).map X = (Measure.pi (fun _ : Fin S.card => μ)).map (affineMax f b) := by
  let e : Fin S.card ≃ ↥S := (Fintype.equivFinOfCardEq (Fintype.card_coe S)).symm
  let W (i : Fin S.card) (ω : Site → ℝ) := ω (e i)
  have hm (i : Fin S.card) : AEMeasurable (W i) (iid μ) := (measurable_pi_apply _).aemeasurable
  have hi : iIndepFun W (iid μ) := by
    have h : iIndepFun (fun v : Site => fun ω : Site → ℝ => ω v) (iid μ) :=
      iIndepFun_infinitePi (P := fun _ : Site => μ) (X := fun _ => id) (fun _ => measurable_id)
    exact h.precomp (g := fun i => (e i : Site)) (Subtype.val_injective.comp e.injective)
  have hmap (i : Fin S.card) : (iid μ).map (W i) = μ :=
    Measure.infinitePi_map_eval (fun _ : Site => μ) (e i)
  let F (ω : Site → ℝ) (i : Fin S.card) := W i ω
  have hF : Measurable F := Measurable.of_eval fun i => measurable_pi_apply _
  have hlaw : (iid μ).map F = Measure.pi (fun _ : Fin S.card => μ) := by
    rw [show F = (fun ω i => W i ω) from rfl, hi.map_fun_eq_pi_map hm]
    simp_rw [hmap]
  let f (j : ι) (i : Fin S.card) := a j (e i)
  refine ⟨f,fun j i => ha j (e i),?_⟩
  rw [← hlaw, Measure.map_map (Support.continuous_affineMax f b).measurable hF]
  congr 1
  funext ω
  apply eq_of_forall_ge_iff
  intro r
  rw [hX, Function.comp_apply, affineMax_le_iff]
  apply forall_congr'
  intro j
  have hs : ∑ i, f j i * F ω i = ∑ v ∈ S, a j v * ω v :=
    (e.sum_comp (fun v : S => a j v * ω v)).trans (S.sum_attach (fun v => a j v * ω v))
  rw [hs]

def rectangle (m : ℤ) (N : ℕ) : Finset Site :=
  Finset.Icc (0 : ℤ) N ×ˢ Finset.Icc 0 m

theorem rectangle_card (m : ℤ) (N : ℕ) :
    (rectangle m N).card = (N + 1) * (m + 1).toNat := by
  rw [rectangle, Finset.card_product, Int.card_Icc, Int.card_Icc]
  simp

/-- All paths from zero ending in one of the first N+1 columns. -/
def WindowPath (_hm : 0 < m) (N : ℕ) : Type :=
  Σ i : Fin (N + 1), Path (0,0) (i.val, m - 1)

instance (hm : 0 < m) (N : ℕ) : Fintype (WindowPath hm N) :=
  Fintype.ofFinite (Σ i : Fin (N + 1), Path (0,0) (i.val, m - 1))

instance (hm : 0 < m) (N : ℕ) : Nonempty (WindowPath hm N) := by
  have h : ((0,0) : Site) ≤ (((0 : Fin (N+1)).val : ℤ), m-1) :=
    ⟨Int.natCast_nonneg _, by dsimp; omega⟩
  obtain ⟨a⟩ := Path.nonempty_iff.mpr h
  exact ⟨⟨0,a⟩⟩

end LPP.Growth.FreeLimit

