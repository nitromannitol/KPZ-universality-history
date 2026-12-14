module

public import LPP.Layer.Kernel
import Mathlib.Tactic.Linarith

/-! # Priced input and output lists, §7.3, p. 91 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer

/-- Only the values of P and Q at the listed stations enter the prices. -/
structure Prices where
  input : Finset ℤ
  output : Finset ℤ
  input_ne : input.Nonempty
  output_ne : output.Nonempty
  P : ℤ → ℝ
  Q : ℤ → ℝ

/-- A real representative for a finite maximum. The empty case is
excluded whenever a value is interpreted on the real line. -/
def best {ι : Type*} (S : Finset ι) (f : ι → ℝ) : ℝ := by
  classical
  exact if h : S.Nonempty then S.sup' h f else 0

theorem best_eq {ι : Type*} {S : Finset ι} (h : S.Nonempty) (f : ι → ℝ) :
    best S f = S.sup' h f := by simp [best,h]

namespace Prices

variable (D : Prices) (s t : ℤ) (d q A : ℝ) (ω : Site → ℝ)

/-- Centering takes both maxima before restricting to communicating pairs. -/
def m : ℝ := best D.input D.P + best D.output D.Q

def pairs : Finset (ℤ × ℤ) :=
  (D.input ×ˢ D.output).filter fun z => site z.1 s ≤ site z.2 t

def Feasible : Prop := (D.pairs s t).Nonempty

def All : Prop := ∀ i ∈ D.input, ∀ j ∈ D.output, site i s ≤ site j t

/-- The real summand is evaluated only on the filtered set of pairs. -/
def entry (z : ℤ × ℤ) : ℝ :=
  if h : site z.1 s ≤ site z.2 t then D.P z.1 + K ω d q h + D.Q z.2 else 0

def Vreal : ℝ := best (D.pairs s t) (D.entry s t d q ω)

def Yreal : ℝ := (D.Vreal s t d q ω - D.m)/A

open scoped Classical in
def V : WithBot ℝ :=
  if D.Feasible s t then ↑(D.Vreal s t d q ω) else ⊥

open scoped Classical in
def Y : WithBot ℝ :=
  if D.Feasible s t then ↑(D.Yreal s t d q A ω) else ⊥

/-- An event on the real line never contains the value minus infinity. -/
def hit (E : Set ℝ) : Set (Site → ℝ) :=
  {η | D.Feasible s t ∧ D.Yreal s t d q A η ∈ E}

variable {D s t} {i j : ℤ}

@[simp] theorem mem_pairs :
    (i,j) ∈ D.pairs s t ↔ i ∈ D.input ∧ j ∈ D.output ∧ site i s ≤ site j t := by
  simp [pairs,and_assoc]

theorem feasible_iff :
    D.Feasible s t ↔ ∃ i ∈ D.input, ∃ j ∈ D.output, site i s ≤ site j t := by
  simp only [Feasible,Finset.Nonempty,Prod.exists,mem_pairs]
  exact ⟨fun ⟨i,j,hi,hj,h⟩ => ⟨i,hi,j,hj,h⟩,fun ⟨i,hi,j,hj,h⟩ => ⟨i,j,hi,hj,h⟩⟩

theorem All.feasible (h : D.All s t) : D.Feasible s t := by
  obtain ⟨i,hi⟩ := D.input_ne
  obtain ⟨j,hj⟩ := D.output_ne
  exact feasible_iff.mpr ⟨i,hi,j,hj,h i hi j hj⟩

theorem entry_eq (h : site i s ≤ site j t) :
    D.entry s t d q ω (i,j) = D.P i + K ω d q h + D.Q j := by simp [entry,h]

theorem V_eq (h : D.Feasible s t) : D.V s t d q ω = ↑(D.Vreal s t d q ω) := by
  simp [V,h]

theorem Y_eq (h : D.Feasible s t) : D.Y s t d q A ω = ↑(D.Yreal s t d q A ω) := by
  simp [Y,h]

@[simp] theorem V_eq_bot_iff : D.V s t d q ω = ⊥ ↔ ¬ D.Feasible s t := by
  by_cases h : D.Feasible s t <;> simp [V,h]

@[simp] theorem Y_eq_bot_iff : D.Y s t d q A ω = ⊥ ↔ ¬ D.Feasible s t := by
  by_cases h : D.Feasible s t <;> simp [Y,h]

theorem mem_hit_iff (E : Set ℝ) :
    ω ∈ D.hit s t d q A E ↔ D.Y s t d q A ω ∈ (fun x : ℝ => (x : WithBot ℝ)) '' E := by
  by_cases h : D.Feasible s t <;> simp [hit,Y,h]

theorem hit_eq_empty (h : ¬ D.Feasible s t) (E : Set ℝ) : D.hit s t d q A E = ∅ := by
  ext ω
  simp [hit,h]

theorem hit_eq_preimage (h : D.Feasible s t) (E : Set ℝ) :
    D.hit s t d q A E = D.Yreal s t d q A ⁻¹' E := by
  ext ω
  simp [hit,h]

theorem price_le_m (hi : i ∈ D.input) (hj : j ∈ D.output) :
    D.P i + D.Q j ≤ D.m := by
  rw [m,best_eq D.input_ne,best_eq D.output_ne]
  exact add_le_add (Finset.le_sup' D.P hi) (Finset.le_sup' D.Q hj)

theorem m_attained (D : Prices) :
    ∃ i ∈ D.input, ∃ j ∈ D.output, D.m = D.P i + D.Q j := by
  obtain ⟨i,hi,he⟩ := Finset.exists_mem_eq_sup' D.input_ne D.P
  obtain ⟨j,hj,hf⟩ := Finset.exists_mem_eq_sup' D.output_ne D.Q
  exact ⟨i,hi,j,hj,by rw [m,best_eq D.input_ne,best_eq D.output_ne,he,hf]⟩

theorem entry_le_Vreal (hi : i ∈ D.input) (hj : j ∈ D.output) (h : site i s ≤ site j t) :
    D.P i + K ω d q h + D.Q j ≤ D.Vreal s t d q ω := by
  have hm := mem_pairs.mpr ⟨hi,hj,h⟩
  rw [← entry_eq d q ω h,Vreal,best_eq (show (D.pairs s t).Nonempty from ⟨_,hm⟩)]
  exact Finset.le_sup' _ hm

theorem Vreal_attained (hf : D.Feasible s t) :
    ∃ i ∈ D.input, ∃ j ∈ D.output, ∃ h : site i s ≤ site j t,
      D.Vreal s t d q ω = D.P i + K ω d q h + D.Q j := by
  obtain ⟨⟨i,j⟩,hij,he⟩ := Finset.exists_mem_eq_sup' hf (D.entry s t d q ω)
  obtain ⟨hi,hj,h⟩ := mem_pairs.mp hij
  exact ⟨i,hi,j,hj,h,by rw [Vreal,best_eq hf,he,entry_eq _ _ _ h]⟩

theorem Vreal_le (hf : D.Feasible s t) {r : ℝ}
    (h : ∀ i ∈ D.input, ∀ j ∈ D.output, ∀ hij : site i s ≤ site j t,
      D.P i + K ω d q hij + D.Q j ≤ r) : D.Vreal s t d q ω ≤ r := by
  obtain ⟨i,hi,j,hj,hij,he⟩ := Vreal_attained d q ω hf
  exact he.le.trans (h i hi j hj hij)

/-- The maximizing pair for the prices works for all weight arrays. -/
theorem All.exists_lower (h : D.All s t) (hA : 0 < A) :
    ∃ i ∈ D.input, ∃ j ∈ D.output, ∃ hij : site i s ≤ site j t,
      ∀ η, K η d q hij / A ≤ D.Yreal s t d q A η := by
  obtain ⟨i,hi,j,hj,he⟩ := D.m_attained
  have hij := h i hi j hj
  refine ⟨i,hi,j,hj,hij,?_⟩
  intro η
  rw [Yreal,he]
  apply div_le_div_of_nonneg_right _ hA.le
  linarith only [entry_le_Vreal d q η hi hj hij]

theorem Yreal_le (hf : D.Feasible s t) (hA : 0 < A) {r : ℝ}
    (h : ∀ i ∈ D.input, ∀ j ∈ D.output, ∀ hij : site i s ≤ site j t,
      K ω d q hij ≤ r*A) : D.Yreal s t d q A ω ≤ r := by
  rw [Yreal,div_le_iff₀ hA,sub_le_iff_le_add]
  apply Vreal_le d q ω hf
  intro i hi j hj hij
  linarith only [price_le_m hi hj,h i hi j hj hij]

end Prices
end LPP.Priced
