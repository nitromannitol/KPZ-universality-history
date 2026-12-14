module

public import LPP.TwoSided.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Reconstructing an arbitrary collection of values from ordered increments -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology ENNReal NNReal

namespace LPP.TwoSided
open BrownianGrid
open GaussianMax (normal)
open RecoveryBox (Index)

variable {n N : ℕ} {L r : ℝ} {ν : ProbabilityMeasure C(ℝ,ℝ)}

variable {ι : Type*} [Fintype ι]

/-- Include time zero in the ordered list, even when it is not sampled. -/
theorem sorted (p : ι → ℝ) :
    ∃ (m : ℕ) (t : Fin (m+1) → ℝ) (j : Fin (m+1)) (u : ι → Fin (m+1)),
      StrictMono t ∧ t j = 0 ∧ ∀ i, t (u i) = p i := by
  classical
  let S := insert 0 (Finset.univ.image p)
  have hS : 0 < S.card := Finset.card_pos.mpr ⟨0,Finset.mem_insert_self ..⟩
  let m := S.card - 1
  have hm : S.card = m + 1 := by unfold m; omega
  let e := S.orderIsoOfFin hm
  let w := S.orderEmbOfFin hm
  have hw (x : S) : w (e.symm x) = x.val :=
    congrArg Subtype.val (e.apply_symm_apply x)
  let j : S := ⟨0,Finset.mem_insert_self ..⟩
  let u : ι → S := fun i => ⟨p i,Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ _))⟩
  exact ⟨m,w,e.symm j,e.symm ∘ u,w.strictMono,hw j,fun i => hw (u i)⟩

def lower (i : Fin (n+1)) := Finset.univ.filter (fun j : Fin n => j.val < i.val)

theorem lower_succ (i : Fin n) : lower i.succ = insert i (lower i.castSucc) := by
  ext j
  simp only [lower,Finset.mem_insert,Finset.mem_filter,Finset.mem_univ,true_and,
    Fin.val_succ,Fin.val_castSucc]
  omega

def cumulative (x : Fin n → ℝ) (i : Fin (n+1)) := ∑ j ∈ lower i, x j

theorem telescope (x : Fin (n+1) → ℝ) (i : Fin (n+1)) :
    cumulative (fun j : Fin n => x j.succ - x j.castSucc) i = x i - x 0 := by
  induction i using Fin.induction with
  | zero => simp [cumulative,lower]
  | succ i ih =>
    have hn : i ∉ lower i.castSucc := by simp [lower]
    unfold cumulative at ih ⊢
    rw [lower_succ,Finset.sum_insert hn,ih]
    ring

def integrateSteps (j : Fin (n+1)) (u : ι → Fin (n+1)) : (Fin n → ℝ) →L[ℝ] (ι → ℝ) :=
  LinearMap.toContinuousLinearMap {
    toFun := fun x i => cumulative x (u i) - cumulative x j
    map_add' := by
      intro x y
      ext i
      simp only [cumulative,Pi.add_apply,Finset.sum_add_distrib]
      ring
    map_smul' := by
      intro c x
      ext i
      simp only [cumulative,Pi.smul_apply,smul_eq_mul,RingHom.id_apply,← Finset.mul_sum,mul_sub] }

omit [Fintype ι] in
theorem integrateSteps_eq (t : Fin (n+1) → ℝ) (x : ℝ → ℝ) (j : Fin (n+1))
    (u : ι → Fin (n+1)) (i : ι) :
    integrateSteps j u (fun l : Fin n => x (t l.succ) - x (t l.castSucc)) i =
      x (t (u i)) - x (t j) := by
  refine (congrArg₂ (· - ·) (telescope (x ∘ t) (u i)) (telescope (x ∘ t) j)).trans ?_
  simp

end LPP.TwoSided
