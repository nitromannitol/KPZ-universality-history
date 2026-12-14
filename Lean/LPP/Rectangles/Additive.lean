module

public import LPP.Rectangles.Basic
public import LPP.Paths.Rectangle
public import LPP.Shape.Expectation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Testing additivity on a finite rectangle of a layer kernel -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Rectangles
open Layer

/-- Additivity on communicating pairs of two station intervals. -/
def AdditiveOn (ω : Site → ℝ) (d q : ℝ) (s t : ℤ) (I J : Finset ℤ) : Prop :=
  ∃ a b : ℤ → ℝ, ∀ i ∈ I, ∀ j ∈ J, ∀ h : site i s ≤ site j t,
    K ω d q h = a i + b j

variable {ω : Site → ℝ} {d q v c W R : ℝ} {s t : ℤ} {I J : Finset ℤ}

theorem additiveOn_iff (hc : ∀ i : (I : Set ℤ), ∀ j : (J : Set ℤ), Communicate s t i j)
    (ω : Site → ℝ) (d q : ℝ) :
    AdditiveOn ω d q s t I J ↔ Rectangle.Additive (kernelOn ω d q hc) := by
  constructor
  · rintro ⟨a,b,h⟩
    refine ⟨fun i => a i,fun j => b j,fun i j => ?_⟩
    rw [kernelOn,← K_site]
    exact h i i.2 j j.2 _
  · rintro ⟨a,b,h⟩
    refine ⟨fun i => if hi : i ∈ I then a ⟨i,hi⟩ else 0,
      fun j => if hj : j ∈ J then b ⟨j,hj⟩ else 0,?_⟩
    intro i hi j hj hij
    simp only [hi,hj,dite_true]
    rw [K_site ω d q (show Communicate s t i j from hc ⟨i,hi⟩ ⟨j,hj⟩)]
    exact h ⟨i,hi⟩ ⟨j,hj⟩

theorem measurableSet_additiveOn (hI : I.Nonempty) (hJ : J.Nonempty)
    (hc : ∀ i : (I : Set ℤ), ∀ j : (J : Set ℤ), Communicate s t i j) (d q : ℝ) :
    MeasurableSet {ω | AdditiveOn ω d q s t I J} := by
  let _ : Nonempty (I : Set ℤ) := hI.to_subtype
  let _ : Nonempty (J : Set ℤ) := hJ.to_subtype
  simp only [additiveOn_iff hc,Rectangle.additive_iff,ofPred_forall]
  repeat' (apply MeasurableSet.iInter; intro)
  exact measurableSet_eq_fun
    (((measurable_kernel d q _).add (measurable_kernel d q _)).sub
      ((measurable_kernel d q _).add (measurable_kernel d q _))) measurable_const

theorem AdditiveOn.maximizer_iff (h : AdditiveOn ω d q s t I J)
    (hc : ∀ i ∈ I, ∀ j ∈ J, site i s ≤ site j t) (P : ℤ → ℝ)
    {i j j' : ℤ} (hi : i ∈ I) (hj : j ∈ J) (hj' : j' ∈ J) :
    (∀ k, ∀ hk : k ∈ I, P k + K ω d q (hc k hk j hj) ≤ P i + K ω d q (hc i hi j hj)) ↔
    (∀ k, ∀ hk : k ∈ I, P k + K ω d q (hc k hk j' hj') ≤ P i + K ω d q (hc i hi j' hj')) := by
  obtain ⟨a,b,h⟩ := h
  apply forall_congr'
  intro k
  apply forall_congr'
  intro hk
  rw [h k hk j hj,h i hi j hj,h k hk j' hj',h i hi j' hj']
  simp only [← add_assoc,add_le_add_iff_right]

/-- Translating both station indices preserves the centered kernel. -/
theorem kernel_translate (ω : Site → ℝ) (d q : ℝ) (u : ℤ)
    {i j : ℤ} (h : Communicate s t i j) (h' : Communicate s t (i+u) (j+u)) :
    kernel (translate (u,-u) ω) d q h = kernel ω d q h' := by
  have he (a b : ℤ) : site a b + (u,-u) = site (a+u) b := by
    ext <;> simp [site]
    omega
  simp only [kernel,arrival_eq_passage,passage_translate,translate,he,Int.cast_add]
  ring

/-- Stations in a fixed section of the layer window. -/
def stations (v c W R : ℝ) (s : ℤ) : Set ℤ :=
  {i | |x v c W (site i s)| ≤ R}

theorem mem_stations_add {i u : ℤ} (hi : i ∈ stations v c W R s) (hW : 0 < W)
    (hu : 0 ≤ u) (hub : (u:ℝ) ≤ W) : i+u ∈ stations v c W (R+1) s := by
  have he : x v c W (site (i+u) s) = x v c W (site i s) + u/W := by
    simp only [x,layer_site]
    simp only [site,Int.cast_add]
    ring
  change |x v c W (site (i+u) s)| ≤ R+1
  rw [he]
  refine (abs_add_le ..).trans (add_le_add hi ?_)
  rw [abs_of_nonneg (div_nonneg (show (0:ℝ) ≤ u by exact_mod_cast hu) hW.le)]
  exact (div_le_one hW).mpr hub

theorem ordered_translates (hI : (I : Set ℤ).OrdConnected)
    {m l n : ℕ} (hm : I.card ≤ m) (hln : l < n)
    {i j : ℤ} (hi : i ∈ I) (hj : j ∈ I) :
    i + (↑(l*m) : ℤ) < j + (↑(n*m) : ℤ) := by
  have hcard : (Finset.Icc j i).card ≤ I.card := by
    exact Finset.card_le_card (fun z hz => hI.out hj hi (Finset.mem_Icc.mp hz))
  rw [Int.card_Icc] at hcard
  have hgap := Nat.mul_le_mul_right m (show l+1 ≤ n from hln)
  rw [Nat.add_mul,Nat.one_mul] at hgap
  omega

end LPP.Rectangles
