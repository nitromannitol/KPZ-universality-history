module

public import LPP.TightWindow.Modulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Uniform bounds on every finite initial segment of interpolated fields -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology
open scoped ENNReal Classical
namespace LPP.TightWindow
open Landscape TightGrid Contact Shape

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {v α β d b R θ B η δ ε : ℝ}
    {ω : Site → ℝ} {N : ℕ} {a z : Site} {p q : Domain} {K : Set Domain}

structure Bounds (K : Set Domain) (B η δ : ℝ) (f : Domain → ℝ) : Prop where
  size : ∀ p ∈ K, |f p| ≤ B
  variation : ∀ p ∈ K, ∀ q ∈ K, dist p q ≤ η → |f p-f q| ≤ δ

theorem Bounds.mono {B' η' : ℝ} {f : Domain → ℝ} (h : Bounds K B η δ f)
    (hB : B ≤ B') (hη : η' ≤ η) : Bounds K B' η' δ f :=
  ⟨fun p hp => (h.size p hp).trans hB,
    fun p hp q hq he => h.variation p hp q hq (he.trans hη)⟩

theorem one_field (hK : IsCompact K) (hδ : 0 < δ) (N : ℕ) (v α β d b : ℝ) :
    ∃ B η : ℝ, 0 < η ∧ ∀ ω : Site → ℝ, (∀ x, ω x ∈ Icc (0:ℝ) 1) →
      Bounds K B η δ (interpolant N v α β d b ω) := by
  let U := Set.pi (univ : Set Site) (fun _ => Icc (0:ℝ) 1)
  have hU : IsCompact U := isCompact_univ_pi fun _ => isCompact_Icc
  let := isCompact_iff_compactSpace.mp hU
  let f (p : Domain) : C(U,ℝ) :=
    ⟨fun ω => interpolant N v α β d b ω.val p,
      (continuous_eval_const p).comp ((continuous_interpolant ..).comp continuous_subtype_val)⟩
  have hc : Continuous f := by
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact (continuous_interpolate ..).comp
      ((continuous_subtype_val.comp continuous_snd).prodMk continuous_fst)
  obtain ⟨B,hB⟩ := hK.bddAbove_image hc.norm.continuousOn
  obtain ⟨η,hη,hm⟩ := Metric.uniformContinuousOn_iff.mp
    (hK.uniformContinuousOn_of_continuous hc.continuousOn) δ hδ
  refine ⟨B,η/2,half_pos hη,?_⟩
  intro ω hw
  let x : U := ⟨ω,fun i _ => hw i⟩
  refine ⟨fun p hp => ?_,fun p hp q hq he => ?_⟩
  · rw [← Real.norm_eq_abs]
    exact ((f p).norm_coe_le_norm x).trans (hB (mem_image_of_mem _ hp))
  rw [← Real.dist_eq]
  exact (ContinuousMap.dist_apply_le_dist (f:=f p) (g:=f q) x).trans
    (hm _ hp _ hq (he.trans_lt (half_lt_self hη))).le

theorem initial (hK : IsCompact K) (hδ : 0 < δ) (m : ℕ) (v α β d b : ℝ) :
    ∃ B η : ℝ, 0 < η ∧ ∀ N < m, ∀ ω : Site → ℝ, (∀ x, ω x ∈ Icc (0:ℝ) 1) →
      Bounds K B η δ (interpolant N v α β d b ω) := by
  induction m with
  | zero => exact ⟨1,1,one_pos,fun _ h => False.elim (by omega)⟩
  | succ m ih =>
    obtain ⟨B,u,hu,h⟩ := ih
    obtain ⟨C,w,hw,h'⟩ := one_field hK hδ m v α β d b
    refine ⟨max B C,min u w,lt_min hu hw,?_⟩
    intro N hN ω hω
    rcases (Nat.le_of_lt_succ hN).eq_or_lt with rfl|hj
    · exact (h' ω hω).mono (le_max_right ..) (min_le_right ..)
    exact (h N hj ω hω).mono (le_max_left ..) (min_le_left ..)

end LPP.TightWindow
