module

public import LPP.BoundaryData.Basic
public import LPP.Walk.Add
import Mathlib.Tactic.Linarith

/-! # Bellman inequalities and optimal trajectories in a fixed option -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.BoundaryData
open Profile Stationary SeparationLaw

open Layer LowerTail ReportGrid
open Walk (Trace Valid vertex energy)
open ReportMarks (Data rows row markedRow)

variable {μ : Measure ℝ} {o : Option Site} {a p q : Site} {z : Data}
    {t₀ s t u : ℤ} {π τ : Trace}

theorem optimal (μ : Measure ℝ) (o : Option Site) (z : Data) (ht : t₀ < t) (i : ℤ) :
    profile μ o z t₀ t i = Walk.value μ o z.2 (site i t) +
      base (profile μ o z t₀ (t-1)) (Walk.parent o t i) := by
  cases o with
  | none =>
    rw [profile_ordinary ht (by simp)]
    rfl
  | some a =>
    by_cases ha : layer a = t
    · subst t
      have h : Begins (some a) (layer a-1) := by
        rintro b he
        obtain rfl := Option.some.inj he
        omega
      have h₁ : site i (layer a) = a ↔ i = a.1 :=
        ⟨fun he => congrArg Prod.fst he,fun he => he ▸ site_layer a⟩
      have h₂ : site i (layer a) = ReportMarks.right a ↔ i = a.1+1 :=
        ⟨fun he => congrArg Prod.fst he,fun he => he ▸ rfl⟩
      simp only [profile_marked,profile_before h,markedRow,Profile.marked,Walk.value,Walk.parent,
        ReportMarks.marks,true_and,h₁,h₂]
      split_ifs <;> try omega
      all_goals
        try rw [h₁.mpr (by omega)]
        try rw [h₂.mpr (by omega)]
        try rw [show i = a.1 by omega]
        try rw [show i = a.1+1 by omega]
        ring
    · have h₁ : site i t ≠ a := fun he =>
        ha ((congrArg layer he).symm.trans (layer_site i t))
      have h₂ : site i t ≠ ReportMarks.right a := fun he =>
        ha ((ReportMarks.layer_right a).symm.trans
          ((congrArg layer he).symm.trans (layer_site i t)))
      rw [profile_ordinary ht (by rintro b he; exact (Option.some.inj he) ▸ ha)]
      simp only [Walk.value,Walk.parent,h₁,h₂,Ne.symm ha,false_and,false_or,ite_false]
      rfl

theorem one_le (μ : Measure ℝ) (z : Data) (ht : t₀ < t) {i j : ℤ}
    (h : Walk.Allowed o t i j) :
    Walk.value μ o z.2 (site j t) + profile μ o z t₀ (t-1) i ≤ profile μ o z t₀ t j := by
  rw [optimal μ o z ht,base]
  rcases h with rfl|rfl
  · exact add_le_add le_rfl (le_max_left ..)
  exact add_le_add le_rfl (le_max_right ..)

theorem Tight.sub (h : Tight μ o z t₀ s t π) {l r : ℤ} (hl : s ≤ l) (hr : r ≤ t) :
    Tight μ o z t₀ l r π :=
  ⟨h.1.sub hl hr,fun a ha => h.2 a ⟨hl.trans_lt ha.1,ha.2.trans hr⟩⟩

theorem Tight.join (h : Tight μ o z t₀ s u π) (h' : Tight μ o z t₀ u t π) :
    Tight μ o z t₀ s t π := by
  refine ⟨h.1.join h'.1,?_⟩
  intro j hj
  obtain ⟨hl,hr⟩ := hj
  rcases le_or_gt j u with h₁|h₁
  · exact h.2 j ⟨hl,h₁⟩
  exact h'.2 j ⟨h₁,hr⟩

theorem Tight.congr (h : Tight μ o z t₀ s t π) (he : EqOn π τ (Icc s t)) :
    Tight μ o z t₀ s t τ := by
  refine ⟨h.1.congr he,?_⟩
  intro j hj
  obtain ⟨hl,hr⟩ := hj
  rw [vertex,← he (show j ∈ Icc s t from ⟨hl.le,hr⟩),
    ← he (show j-1 ∈ Icc s t from ⟨by omega,by omega⟩)]
  exact h.2 j ⟨hl,hr⟩

theorem Tight.splice (h : Tight μ o z t₀ s u π) (h' : Tight μ o z t₀ u t τ)
    (he : π u = τ u) : Tight μ o z t₀ s t (Walk.spliceAt u π τ) :=
  (h.congr (τ := Walk.spliceAt u π τ) fun _ hi => (Walk.left π τ hi.2).symm).join
    (h'.congr fun _ hi => (Walk.right he hi.1).symm)

theorem exists_tight (ht : t₀ ≤ s) (hs : s ≤ t) (i : ℤ) :
    ∃ π, Tight μ o z t₀ s t π ∧ π t = i := by
  generalize hn : (t-s).toNat = n
  induction n generalizing t i with
  | zero =>
    refine ⟨fun _ => i,⟨?_,?_⟩,rfl⟩ <;> intro u hu <;> rw [mem_Ioc] at hu <;> omega
  | succ n ih =>
    have hst : s ≤ t-1 := by omega
    have htu : t₀ < t := by omega
    let h := profile μ o z t₀ (t-1)
    let p := Walk.parent o t i
    obtain ⟨j,hj,hmax⟩ : ∃ j, Walk.Allowed o t j i ∧ base h p = h j := by
      rcases max_choice (h (p-1)) (h p) with he|he
      · exact ⟨p-1,.inl rfl,he⟩
      exact ⟨p,.inr rfl,he⟩
    obtain ⟨π,hπ,he⟩ := ih hst j (by omega)
    let τ : Trace := fun r => if r < t then j else i
    have hτ : Tight μ o z t₀ (t-1) t τ := by
      constructor <;> intro u hu <;> rw [mem_Ioc] at hu <;>
        have heq : u = t := by omega
      all_goals subst u
      · simpa [τ] using hj
      simp only [τ,vertex,lt_self_iff_false,ite_false,ite_eq_left (by omega : t-1 < t)]
      rw [optimal μ o z htu]
      exact congrArg _ hmax
    have he' : π (t-1) = τ (t-1) := he.trans (ite_eq_left (by omega : t-1 < t)).symm
    exact ⟨_,hπ.splice hτ he',(Walk.right he' (by omega : t-1 ≤ t)).trans
      (ite_eq_right (by omega : ¬ t < t))⟩

end LPP.BoundaryData
