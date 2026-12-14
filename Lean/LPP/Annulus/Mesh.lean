module

public import LPP.Annulus.Line
public import LPP.Annulus.Tail
public import LPP.Growth.HeightWidthBasic
public import LPP.Frequency.Index
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The finite mesh and its local failure probability, p. 111 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Annulus
open Layer Stationary Directional Shape Slab LowerTail BlockDensity RewardTubes SeparationPosition Priced
open scoped Classical

open Frequency Contact

def indices (h : ℕ) (R q w : ℝ) : Finset ℤ :=
  let b := ⌊(R + |q| *(2*h) + 6*w)/w⌋
  Finset.Icc (-b) b

def mesh (v : ℝ) (e t i : ℤ) (h : ℕ) (σ q d R : ℝ) : Set ArrayEnv :=
  let w := d*h/32
  ⋂ k ∈ indices h R q w, line v e t i h σ q (k*w) w

variable {v σ q d R : ℝ} {e t i : ℤ} {h : ℕ}

theorem reads_mesh (v : ℝ) (e t i : ℤ) (h : ℕ) (σ q d R : ℝ) :
    Reads (layers (first e t h) (first e t h+duration h)) (mesh v e t i h σ q d R) :=
  by
    let w := d*h/32
    have hh (k : ℤ) := reads_line v e t i h σ q (k*w) w
    refine ⟨MeasurableSet.iInter fun k => MeasurableSet.iInter fun _ => (hh k).1,?_⟩
    intro ω η he
    simp only [mesh,mem_iInter]
    exact forall_congr' fun k => forall_congr' fun _ => (hh k).2 _ _ he

theorem tests {ω : ArrayEnv} (he : |e| = 1) (hσ : |σ| = 1)
    (hm : ω ∈ mesh v e t i h σ q d R) :
    let w := d*h/32
    ∀ k : ℤ, |k| ≤ ⌊(R+|q| *(2*h)+6*w)/w⌋ →
      Test v e t i h σ q (k*w) w ω := by
  intro w k hk
  exact test_of_line he hσ (mem_iInter₂.mp hm k (Finset.mem_Icc.mpr (abs_le.mp hk)))

theorem indices_card {w : ℝ} (hw : 0 < w) (hR : 0 ≤ R) (q : ℝ) (h : ℕ) :
    ((indices h R q w).card:ℝ) ≤ 2*((R+|q| *(2*h)+6*w)/w)+1 := by
  let x := (R+|q| *(2*h)+6*w)/w
  have hn : 0 ≤ ⌊x⌋ := Int.floor_nonneg.mpr (by unfold x; positivity)
  unfold indices
  dsimp only
  rw [Int.card_Icc]
  change (((⌊x⌋+1- -⌊x⌋).toNat:ℕ):ℝ) ≤ 2*x+1
  rw [← Int.cast_natCast, Int.toNat_of_nonneg (by omega), Int.cast_sub, Int.cast_add,
    Int.cast_one, Int.cast_neg]
  linarith only [Int.floor_le x]

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {p₀ p₁ : ℝ}

theorem mesh_tail (hμ : ConditionB μ) (hp₀ : (∫ x,x ∂μ) < p₀) (hI : p₀ ≤ p₁) :
    ∃ B D c χ : ℝ, 0 < B ∧ 0 < D ∧ 0 < c ∧ 0 < χ ∧
      ∀ p ∈ Icc p₀ p₁, ∀ m : ℕ, ∀ z : ℝ, 1 ≤ z →
      ∀ (v σ q d R : ℝ), v+σ*q = fraction (ρ μ p) →
      let h := (2:ℕ)^m
      let w := d*h/32
      B*z*W μ p m ≤ w-1 → ∀ e t i : ℤ,
        (iid μ).real (mesh v e t i h σ q d R)ᶜ ≤
          ((indices h R q w).card:ℝ) * (D * Real.exp (-c * z^χ)) := by
  obtain ⟨B,hB,hwidth⟩ := Growth.width_multiple hμ hp₀ hI
  obtain ⟨D,c,χ,hD,hc,hχ,ht⟩ := track_tail hμ hp₀ hI
  refine ⟨B*4,D,c,χ,by positivity,hD,hc,hχ,?_⟩
  intro p hp m z hz v σ q d R hv h w hw e t i
  have hs := dyadic_pos m
  have h4 : 0 < 4*(2:ℤ)^m := by positivity
  have he := hwidth p hp hs h4 (k:=4) (by decide) (by norm_num)
  norm_num only [Nat.cast_ofNat] at he
  rw [inv_mul_le_iff₀ (by positivity)] at he
  have hh : z * width μ p h4 ≤ w-1 := by
    refine le_trans (mul_le_mul_of_nonneg_left he (zero_le_one.trans hz)) ?_
    rw [← mul_assoc,mul_comm z]
    exact hw
  have hn : (duration h:ℤ) ≤ 4*(2:ℤ)^m := by
    have : duration h ≤ 4*h := Nat.sub_le ..
    unfold h at this
    exact_mod_cast this
  have hb (k : ℤ) : (iid μ).real (line v e t i h σ q (k*w) w)ᶜ ≤
      D*Real.exp (-c*z^χ) := by
    let a := site ⌊start v e t i h σ q (k*w)⌋ (first e t h)
    refine le_trans (measureReal_mono (compl_subset_compl.mpr ?_)) (ht p hp h4 _ hn a z hz)
    rintro ω ⟨b,π,hb,hπ,hk⟩
    exact ⟨b,π,hb,hπ,fun l hl => by rw [hv]; exact (hk l hl).trans hh⟩
  have heq : (mesh v e t i h σ q d R)ᶜ =
      ⋃ k ∈ indices h R q w, (line v e t i h σ q (k*w) w)ᶜ := by
    simp only [mesh,w,compl_iInter]
  rw [heq]
  exact (measureReal_biUnion_finset_le _ _).trans ((Finset.sum_le_sum
    (fun k _ => hb k)).trans_eq (by rw [Finset.sum_const,nsmul_eq_mul]))

end LPP.Annulus
