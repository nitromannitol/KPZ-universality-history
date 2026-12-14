module

public import LPP.CommonPrefix.Reference
public import LPP.ReportGrid.Partition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Translating ordinary and marked traces, including both rank weights -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.CommonPrefix
open BlockDensity InnerBox BoundaryData ReportGrid
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {f : Frame} {o : Option Site} {ω ξ : ArrayEnv}
    {π : Trace} {s t u v a b c : ℤ} {j k : ℕ} {M N : ℝ}

def shifted (w : Site) (π : Trace) : Trace := fun t => π (t-layer w)+w.1

def moved (w : Site) (o : Option Site) : Option Site := o.map (· + w)

variable {w y : Site} {η : ArrayEnv} {f' : Frame}

@[simp] theorem shifted_eval (w : Site) (π : Trace) (t : ℤ) :
    shifted w π (t+layer w) = π t+w.1 := by simp [shifted]

@[simp] theorem layer_neg (w : Site) : layer (-w) = -layer w := by
  simp only [layer,Prod.fst_neg,Prod.snd_neg]; omega

@[simp] theorem site_add (i t : ℤ) (w : Site) :
    site (i+w.1) (t+layer w) = site i t+w := by
  ext <;> simp [site,layer]
  omega

@[simp] theorem vertex_shifted (w : Site) (π : Trace) (t : ℤ) :
    vertex (shifted w π) (t+layer w) = vertex π t+w := by simp [vertex]

@[simp] theorem moved_neg (w : Site) (o : Option Site) : moved (-w) (moved w o) = o := by
  cases o <;> simp [moved]

theorem allowed_shifted (w : Site) (o : Option Site) (t i j : ℤ) :
    Walk.Allowed (moved w o) (t+layer w) (i+w.1) (j+w.1) ↔ Walk.Allowed o t i j := by
  have he : Walk.parent (moved w o) (t+layer w) (j+w.1) = Walk.parent o t j+w.1 := by
    cases o with
    | none => rfl
    | some a =>
      simp only [moved,Option.map_some,Walk.parent,Grid.layer_shift,Prod.fst_add,
        add_left_inj,add_le_add_iff_right]
      split <;> omega
  simp only [Walk.Allowed,he]
  omega

theorem valid_shifted (h : Valid o s t π) (w : Site) :
    Valid (moved w o) (s+layer w) (t+layer w) (shifted w π) := by
  intro u hu
  obtain ⟨j,rfl⟩ : ∃ j, u = j+layer w := ⟨u-layer w,by omega⟩
  rw [show j+layer w-1 = j-1+layer w by omega,shifted_eval,shifted_eval,allowed_shifted]
  obtain ⟨h₁,h₂⟩ := hu
  exact h j ⟨by omega,by omega⟩

theorem value_shifted (h : ω y = η (y+w)) (μ : Measure ℝ) (o : Option Site) :
    Walk.value μ o ω y = Walk.value μ (moved w o) η (y+w) := by
  cases o with
  | none => exact h
  | some a =>
    have he : ReportMarks.right (a+w) = ReportMarks.right a+w := by
      rw [ReportMarks.right,ReportMarks.right,Grid.layer_shift,Prod.fst_add,
        show a.1+w.1+1 = a.1+1+w.1 by omega,site_add]
    simp [moved,Walk.value,h,he]

theorem arrival_shifted
    (h : ∀ i ∈ Ioc s t, ω (vertex π i) = η (vertex π i+w)) (μ : Measure ℝ) (o : Option Site) :
    Walk.arrival μ o ω s t π =
      Walk.arrival μ (moved w o) η (s+layer w) (t+layer w) (shifted w π) := by
  apply Finset.sum_bij (fun i _ => i+layer w)
  · intro i hi
    rw [Finset.mem_Ioc] at hi ⊢
    omega
  · intro i _ j _ he
    omega
  · intro i hi
    rw [Finset.mem_Ioc] at hi
    exact ⟨i-layer w,Finset.mem_Ioc.mpr ⟨by omega,by omega⟩,by omega⟩
  intro i hi
  rw [vertex_shifted]
  exact value_shifted (h i (Finset.mem_Ioc.mp hi)) μ o

theorem energy_shifted
    (h : ∀ i ∈ Ioc s t, ω (vertex π i) = η (vertex π i+w)) (μ : Measure ℝ) (o : Option Site)
    (d b A : ℝ) :
    energy μ o ω d b A s t π =
      energy μ (moved w o) η d b A (s+layer w) (t+layer w) (shifted w π) := by
  simp only [energy,arrival_shifted h μ o,shifted_eval,Int.cast_add,add_sub_add_right_eq_sub]

end LPP.CommonPrefix
