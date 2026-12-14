module

public import LPP.Priced.Uniform
public import LPP.BlockDensity.Condition
import Mathlib.Tactic.Linarith

/-! # Splitting a priced maximum through a strip on an intermediate cut -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Priced
open Layer BlockDensity

def layers (s t : ℤ) := {a : Site | layer a ∈ Ioc s t}

/-- The event uses just the half-open set of counted layers (s,t]. -/
def OnLayers (s t : ℤ) (G : Set ArrayEnv) : Prop := Outside (layers s t)ᶜ G

variable {s m t : ℤ} {G : Set ArrayEnv}

theorem onLayers_iff : OnLayers s t G ↔ MeasurableSet G ∧ ∀ ω η : ArrayEnv,
    (∀ v, layer v ∈ Ioc s t → ω v = η v) → (ω ∈ G ↔ η ∈ G) := by
  simp [OnLayers,Outside,layers]

theorem onLayers_of_scoreEvent (h : ScoreEvent s t G) : OnLayers s t G :=
  onLayers_iff.mpr ⟨h.1,h.congr⟩

theorem OnLayers.outside_right (h : OnLayers s m G) (t : ℤ) : Outside (layers m t) G := by
  obtain ⟨hm,hg⟩ := onLayers_iff.mp h
  exact ⟨hm,fun ω η he => hg ω η fun v hv => he v fun hx => hv.2.not_gt hx.1⟩

theorem OnLayers.outside_left (h : OnLayers m t G) (s : ℤ) : Outside (layers s m) G := by
  obtain ⟨hm,hg⟩ := onLayers_iff.mp h
  exact ⟨hm,fun ω η he => hg ω η fun v hv => he v fun hx => hx.2.not_gt hv.1⟩

namespace Prices

variable (D : Prices) (s m t : ℤ) (S : Finset ℤ) (d q A : ℝ) (ω : ArrayEnv)

def leftList (y : ℤ) := D.input.filter fun i => site i s ≤ site y m
def rightList (y : ℤ) := D.output.filter fun j => site y m ≤ site j t

open scoped Classical in
/-- Middle stations that can be visited by a full priced path. -/
def eligible := S.filter fun y =>
  (D.leftList s m y).Nonempty ∧ (D.rightList m t y).Nonempty

def leftValue (y : ℤ) : ℝ :=
  best (D.leftList s m y) fun i =>
    if h : site i s ≤ site y m then D.P i + K ω d q h else 0

def rightValue (y : ℤ) : ℝ :=
  best (D.rightList m t y) fun j =>
    if h : site y m ≤ site j t then K ω d q h + D.Q j else 0

def stripV : ℝ := best (D.eligible s m t S) fun y =>
  D.leftValue s m d q ω y + D.rightValue m t d q ω y

def stripYreal : ℝ := (D.stripV s m t S d q ω-D.m)/A

open scoped Classical in
def stripY : WithBot ℝ :=
  if (D.eligible s m t S).Nonempty then ↑(D.stripYreal s m t S d q A ω) else ⊥

def stripHit (E : Set ℝ) : Set ArrayEnv :=
  {η | (D.eligible s m t S).Nonempty ∧ D.stripYreal s m t S d q A η ∈ E}

variable {D s m t S} {y i j : ℤ}

@[simp] theorem mem_eligible :
    y ∈ D.eligible s m t S ↔ y ∈ S ∧ (D.leftList s m y).Nonempty ∧
      (D.rightList m t y).Nonempty := by simp [eligible]

theorem mem_stripHit_iff (E : Set ℝ) :
    ω ∈ D.stripHit s m t S d q A E ↔
      D.stripY s m t S d q A ω ∈ (fun r : ℝ => (r : WithBot ℝ)) '' E := by
  by_cases h : (D.eligible s m t S).Nonempty <;> simp [stripHit,stripY,h]

theorem left_le (hi : i ∈ D.input) (h : site i s ≤ site y m) :
    D.P i + K ω d q h ≤ D.leftValue s m d q ω y := by
  have hm : i ∈ D.leftList s m y := Finset.mem_filter.mpr ⟨hi,h⟩
  rw [leftValue,best_eq (show (D.leftList s m y).Nonempty from ⟨_,hm⟩)]
  exact (show _ = (if h : site i s ≤ site y m then D.P i + K ω d q h else 0)
    from (dite_eq_left h).symm).le.trans (Finset.le_sup'
      (fun i => if h : site i s ≤ site y m then D.P i + K ω d q h else 0) hm)

theorem right_le (hj : j ∈ D.output) (h : site y m ≤ site j t) :
    K ω d q h + D.Q j ≤ D.rightValue m t d q ω y := by
  have hm : j ∈ D.rightList m t y := Finset.mem_filter.mpr ⟨hj,h⟩
  rw [rightValue,best_eq (show (D.rightList m t y).Nonempty from ⟨_,hm⟩)]
  exact (show _ = (if h : site y m ≤ site j t then K ω d q h + D.Q j else 0)
    from (dite_eq_left h).symm).le.trans (Finset.le_sup'
      (fun j => if h : site y m ≤ site j t then K ω d q h + D.Q j else 0) hm)

theorem left_attained (h : (D.leftList s m y).Nonempty) :
    ∃ i ∈ D.input, ∃ hi : site i s ≤ site y m,
      D.leftValue s m d q ω y = D.P i + K ω d q hi := by
  rw [leftValue,best_eq h]
  obtain ⟨i,hi,he⟩ := Finset.exists_mem_eq_sup' h fun i =>
    if hh : site i s ≤ site y m then D.P i + K ω d q hh else 0
  obtain ⟨hi,hh⟩ := Finset.mem_filter.mp hi
  exact ⟨i,hi,hh,he.trans (dite_eq_left hh)⟩

theorem right_attained (h : (D.rightList m t y).Nonempty) :
    ∃ j ∈ D.output, ∃ hj : site y m ≤ site j t,
      D.rightValue m t d q ω y = K ω d q hj + D.Q j := by
  rw [rightValue,best_eq h]
  obtain ⟨j,hj,he⟩ := Finset.exists_mem_eq_sup' h fun j =>
    if hh : site y m ≤ site j t then K ω d q hh + D.Q j else 0
  obtain ⟨hj,hh⟩ := Finset.mem_filter.mp hj
  exact ⟨j,hj,hh,he.trans (dite_eq_left hh)⟩

theorem middle_le (hy : y ∈ D.eligible s m t S) :
    D.leftValue s m d q ω y + D.rightValue m t d q ω y ≤ D.stripV s m t S d q ω := by
  rw [stripV,best_eq (show (D.eligible s m t S).Nonempty from ⟨_,hy⟩)]
  exact Finset.le_sup' (fun y => D.leftValue s m d q ω y + D.rightValue m t d q ω y) hy

theorem strip_attained (h : (D.eligible s m t S).Nonempty) :
    ∃ y ∈ D.eligible s m t S, D.stripV s m t S d q ω =
      D.leftValue s m d q ω y + D.rightValue m t d q ω y := by
  rw [stripV,best_eq h]
  exact Finset.exists_mem_eq_sup' h (fun y => D.leftValue s m d q ω y + D.rightValue m t d q ω y)

theorem stripV_le (h : (D.eligible s m t S).Nonempty) :
    D.stripV s m t S d q ω ≤ D.Vreal s t d q ω := by
  obtain ⟨y,hy,he⟩ := strip_attained d q ω h
  obtain ⟨_,hl,hr⟩ := mem_eligible.mp hy
  obtain ⟨i,hi,hi',hi''⟩ := left_attained d q ω hl
  obtain ⟨j,hj,hj',hj''⟩ := right_attained d q ω hr
  linarith only [he,hi'',hj'',K_superadditive ω d q hi' hj',
    entry_le_Vreal d q ω hi hj (hi'.trans hj')]

end Prices
end LPP.Priced
