module

public import LPP.LastRectangle.Windows

/-! # Deterministic prefix tests using only the counted layers -/

@[expose] public section
noncomputable section
open Set MeasureTheory
open scoped Classical ENNReal

namespace LPP.LastRectangle
open BlockDensity RewardTubes Walk TestPieces CommonPrefix Priced Layer
open Rectangles (AdditiveOn)

variable {μ : Measure ℝ} {p : Plan} {s t i : ℤ} {z : ℝ} {ω : ArrayEnv}

def add (p : Plan) (s t : ℤ) (z : ℝ) : Set ArrayEnv :=
  {ω | (window p s z).Nonempty → (window p t z).Nonempty →
    (∀ i : (window p s z : Set ℤ), ∀ j : (window p t z : Set ℤ), Communicate s t i j) →
      AdditiveOn ω p.f.d p.f.b s t (window p s z) (window p t z)}

def firstAdd (p : Plan) := add p p.t₂ p.s₀ 0

def lower (μ : Measure ℝ) (p : Plan) : Set ArrayEnv :=
  {ω | ∀ i x y, layer x = p.t₃ → layer y = p.s₁ → p.Window (p.side i) x →
    p.Window (p.side i) y → p.Leg μ none ω x y (-1)}

def upper (μ : Measure ℝ) (p : Plan) : Set ArrayEnv :=
  {ω | p.Control μ ω p.t₃ p.s₁ 1 ∧ (p.t₃ ≤ p.s₁ → p.Opposite μ ω)}

def last (μ : Measure ℝ) (p : Plan) : Set ArrayEnv :=
  upper μ p ∩ lower μ p ∩ {ω | ∀ i, ω ∈ add p p.t₃ p.s₁ (p.side i)}

theorem reads_add (p : Plan) (s t : ℤ) (z : ℝ) :
    Reads (layers s t) (add p s t z) := by
  refine reads_imp fun hI => reads_imp fun hJ => reads_imp fun hc =>
    ⟨Rectangles.measurableSet_additiveOn hI hJ hc _ _,?_⟩
  intro ω η he
  simp only [mem_ofPred_eq,Rectangles.AdditiveOn]
  exact exists_congr fun _ => exists_congr fun _ => forall_congr' fun _ =>
    forall_congr' fun _ => forall_congr' fun _ => forall_congr' fun _ =>
    forall_congr' fun h => by rw [K_of_layers _ _ h he]

theorem reads_firstAdd (p : Plan) : Reads (layers p.t₂ p.s₀) (firstAdd p) :=
  reads_add ..

theorem matrix_of_mem (hp : p.Sized) (h : ω ∈ add p s t z)
    {M : ℝ} (hl : ∀ x y, layer x = s → layer y = t → p.Window z x →
      p.Window z y → p.Leg μ none ω x y M) :
    ∃ A B, p.Matrix μ ω s t z A B := by
  have hc (i j : ℤ) (hi : p.cut s z i) (hj : p.cut t z j) : site i s ≤ site j t :=
    Plan.leg_le (hl _ _ (layer_site ..) (layer_site ..) hi hj)
  exact Plan.matrix_of_additive hp hc (fun _ => (mem_window_iff hp).mpr)
    (fun _ => (mem_window_iff hp).mpr) (h (window_nonempty hp ..) (window_nonempty hp ..)
      (fun i j => site_le_site_iff.mp
        (hc _ _ ((mem_window_iff hp).mp i.2) ((mem_window_iff hp).mp j.2)))) μ

theorem first_of_mem (hp : p.Sized) (h : ω ∈ firstAdd p)
    (hfirst : ∀ x y, layer x = p.t₂ → layer y = p.s₀ → p.Window 0 x →
      p.Window 0 y → p.Leg μ none ω x y (-p.C)) :
    ∃ A B, p.Matrix μ ω p.t₂ p.s₀ 0 A B := matrix_of_mem hp h hfirst

theorem last_of_mem (hp : p.Sized) (h : ω ∈ last μ p) :
    p.Control μ ω p.t₃ p.s₁ 1 ∧
      (∀ i x y, layer x = p.t₃ → layer y = p.s₁ → p.Window (p.side i) x →
        p.Window (p.side i) y → p.Leg μ none ω x y (-1)) ∧
      p.Opposite μ ω ∧ ∀ i, ∃ A B, p.Matrix μ ω p.t₃ p.s₁ (p.side i) A B :=
  ⟨h.1.1.1,h.1.2,h.1.1.2 (hp.times.2.2.2.2.2.2.1.le),
    fun i => matrix_of_mem hp (h.2 i) (h.1.2 i)⟩

theorem reads_lower (μ : Measure ℝ) (p : Plan) :
    Reads (layers p.t₃ p.s₁) (lower μ p) := by
  refine reads_all fun i => reads_all fun x => reads_all fun y =>
    reads_imp fun hx => reads_imp fun hy => reads_imp fun _ => reads_imp fun _ => ?_
  have he : {ω | p.Leg μ none ω x y (-1)} =
      {ω | layer x ≤ layer y ∧ ∃ π : Trace, Valid none (layer x) (layer y) π ∧
        π (layer x) = x.1 ∧ π (layer y) = y.1 ∧
        -1 ≤ p.f.score μ none ω (layer x) (layer y) π} := by
    ext ω
    constructor
    · rintro ⟨π,hπ,hs⟩
      exact ⟨hπ.time,π,hπ.valid,hπ.first,hπ.last,hs⟩
    rintro ⟨ht,π,hπ,ha,hb,hs⟩
    exact ⟨π,⟨ht,hπ,ha,hb⟩,hs⟩
  rw [he]
  exact reads_pair (reads_long hx.ge hy.le μ none p.f.d p.f.b p.f.A (-1) x.1 y.1)

theorem reads_control (μ : Measure ℝ) (p : Plan) (s t : ℤ) (C : ℝ) :
    Reads (layers s t) {ω | p.Control μ ω s t C} :=
  reads_all fun _ => reads_all fun _ => reads_imp fun hl => reads_imp fun hs =>
    reads_imp fun hr => reads_upper hl hs hr μ none p.f.d p.f.b p.f.A
      (fun a u w => C-p.f.b₀*|p.f.X u-p.f.X w|+p.f.γ*|p.f.X a|)

theorem reads_opposite (μ : Measure ℝ) (p : Plan) (ht : p.t₃ ≤ p.s₁) :
    Reads (layers p.t₃ p.s₁) {ω | p.Opposite μ ω} := by
  refine reads_all fun i => reads_all fun j => reads_imp fun _ =>
    reads_all_trace (s:=p.t₃) (t:=p.s₁) ?_ ?_
  · exact fun π => reads_imp fun _ => reads_imp fun _ => reads_imp fun _ =>
      reads_energy le_rfl le_rfl μ none p.f.d p.f.b p.f.A π
        (measurableSet_Iio (a := -200*p.B))
  intro ω π τ he
  simp only [valid_congr he,vertex,he (left_mem_Icc.mpr ht),he (right_mem_Icc.mpr ht),
    InnerBox.Frame.score,energy_congr μ none ω p.f.d p.f.b p.f.A ht he]

theorem reads_upper_test (μ : Measure ℝ) (p : Plan) :
    Reads (layers p.t₃ p.s₁) (upper μ p) :=
  (reads_control μ p _ _ 1).inter (reads_imp (reads_opposite μ p))

theorem reads_last (μ : Measure ℝ) (p : Plan) :
    Reads (layers p.t₃ p.s₁) (last μ p) :=
  ((reads_upper_test μ p).inter (reads_lower μ p)).inter (reads_all fun _ => reads_add ..)

end LPP.LastRectangle
