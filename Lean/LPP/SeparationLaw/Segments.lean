module

public import LPP.SeparationLaw.Parent
public import LPP.SeparationLaw.Error
public import LPP.Profile.ArrivalBasic
public import LPP.Ancestors.Score
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The three geodesic segments at a separation, pp. 109–110 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.SeparationLaw
open Profile Stationary
open Layer LowerTail

/-- Score comparison in chronological order, independent of how the
segment is parametrized. -/
def Aligned (σ : State) (a b : Site) (δ : ℝ) : Prop :=
  ∃ h : a ≤ b, |arrival (halfTurn 0 (weights σ)) h - increment σ (-b) (-a)| ≤ δ

variable {σ : State} {a b : Site} {δ B : ℝ} {k : ℕ} {o : Source}

theorem Aligned.mono (h : Aligned σ a b δ) {ε : ℝ} (he : δ ≤ ε) : Aligned σ a b ε :=
  ⟨h.choose,h.choose_spec.trans he⟩

theorem Aligned.exists_path (h : Aligned σ a b δ) :
    ∃ π : Path a b, π.IsGeodesic (halfTurn 0 (weights σ)) ∧
      |π.arrival (halfTurn 0 (weights σ)) - increment σ (-b) (-a)| ≤ δ := by
  obtain ⟨hab,hg⟩ := h
  obtain ⟨π,hπ⟩ := exists_arrival_geodesic (halfTurn 0 (weights σ)) hab
  exact ⟨π,(π.isGeodesic_iff_arrival _).mpr hπ,by rwa [hπ]⟩

theorem Aligned.centered (h : Aligned σ a b δ) {π : Path a b}
    (hπ : π.IsGeodesic (halfTurn 0 (weights σ))) (p q : ℝ) :
    |π.centeredArrival (halfTurn 0 (weights σ)) (p-q) q -
      Directional.centered p q (-b) (-a) σ| ≤ δ := by
  obtain ⟨hab,hg⟩ := h
  rw [Path.centeredArrival,(π.isGeodesic_iff_arrival _).mp hπ,Directional.centered]
  convert hg using 2
  simp only [Prod.fst_sub,Prod.snd_sub,Prod.fst_neg,Prod.snd_neg,layer,Int.cast_add,Int.cast_sub,
    Int.cast_neg]
  ring

theorem aligned_back (hs : ∀ x, Update x σ) (b : Site) (t : ℤ) :
    Aligned σ (back σ b t) b 0 := by
  obtain ⟨h,he⟩ := LocalKernel.back_arrival hs b t
  exact ⟨h,by rw [he,sub_self,abs_zero]⟩

def before (σ : State) (b : Site) (n : ℕ) := back σ b (layer b-n)

@[simp] theorem layer_before (σ : State) (b : Site) (n : ℕ) :
    layer (before σ b n) = layer b-n := layer_back σ (by omega)

theorem meeting.segments (h : meeting k o σ) (hs : ∀ x, Update x σ) (n : ℕ) :
    Aligned σ (point o) (site 0 0) 0 ∧ Aligned σ (point o) (site k 0) 0 ∧
      Aligned σ (before σ (point o) n) (point o) 0 := by
  exact ⟨h.2 ▸ aligned_back hs (site 0 0) (-(o.1:ℤ)),
    h.right ▸ aligned_back hs (site k 0) (-(o.1:ℤ)),aligned_back hs _ _⟩

variable {μ : Measure ℝ} [IsProbabilityMeasure μ]

theorem aligned_marked (hs : ∀ x, Update x σ)
    (hw : ∀ z, weights σ z ∈ Icc (0:ℝ) 1)
    {i j : ℤ} (ha : ancestor (later o.1 σ) o.1 (replacement μ o σ) i = j)
    (hc : RowControl o.1 i B σ) :
    Aligned σ (site j (-(o.1:ℤ))) (site i 0) (2*(1+B)) := by
  have hh := ancestor_mem (later o.1 σ) o.1 (replacement μ o σ) i
  have he := ancestor_attains (later o.1 σ) o.1 (replacement μ o σ) i
  rw [ha] at hh he
  have hr : site j (-(o.1:ℤ)) ≤ site i 0 := by
    rw [site_le_site_iff,Communicate]
    obtain ⟨_,_⟩ := hh
    omega
  have herr := replacement_error μ hw (o := o) hc
  have h₀ := herr j hh
  have h₁ := abs_Qs_sub_le_of_cone (later o.1 σ) o.1 i herr
  rw [initial_eq hs] at h₀
  rw [initial_output hs] at h₁
  refine ⟨hr,?_⟩
  rw [arrival_halfTurn,← routeWeight_eq_passage σ hh,← H_sub_H,abs_le]
  constructor <;> linarith only [he,(abs_le.mp h₀).1,(abs_le.mp h₀).2,
    (abs_le.mp h₁).1,(abs_le.mp h₁).2]

theorem success.segments (h : success μ k o σ) (hs : ∀ x, Update x σ)
    (hw : ∀ z, weights σ z ∈ Icc (0:ℝ) 1)
    (h₀ : RowControl o.1 0 B σ) (hk : RowControl o.1 k B σ) (n : ℕ) :
    Aligned σ (point o) (site 0 0) (2*(1+B)) ∧
    Aligned σ (child o) (site k 0) (2*(1+B)) ∧
    Aligned σ (before σ (parent o σ) n) (parent o σ) 0 :=
  ⟨aligned_marked (o := o) (μ := μ) hs hw h.1 h₀,
    aligned_marked (o := o) (μ := μ) hs hw h.2 hk,aligned_back hs _ _⟩

end LPP.SeparationLaw
