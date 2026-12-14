module

public import LPP.RewardTubes.Independent
public import LPP.Deficit.ListBasic
import Mathlib.Tactic.Ring

/-! # Conditioning both free maxima on all prescribed core crossings -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.RewardTubes
open Layer Priced BlockDensity LocalKernel Deficit

variable {s H : ℤ} {n : ℕ} {I J : Set ℝ}
  {W v c c' α β : ℝ}

def allCores (s H : ℤ) (n : ℕ) (d q F v c W β : ℝ) : Set ArrayEnv :=
  ⋂ i : Fin n, coreHit (cutTime s H i.val) (cutTime s H (i.val+1)) d q F v c W β

theorem reads_allCores (s : ℤ) (hH : 0 < H) (n : ℕ) (d q F v c W : ℝ) (hb : β ≤ α) :
    Reads (counted s (cutTime s H n) v c W α) (allCores s H n d q F v c W β) := by
  apply Reads.iInter
  intro i
  apply (reads_coreHit _ _ _ _ _ _ _ _ _).mono
  have h := cutTime_mono s hH
  rintro a ⟨ha,hl,hr⟩
  have hs : s ≤ cutTime s H i.val := by
    simpa only [cutTime_zero] using h (Nat.zero_le i.val)
  exact ⟨le_trans ha hb,hs.trans_lt hl,hr.trans (h i.isLt)⟩

theorem allCores_translate (s H : ℤ) (n : ℕ) (d q F v c W β : ℝ) (k : ℤ) (ω : ArrayEnv) :
    ω ∈ allCores s H n d q F v (c+k) W β ↔
      translate (site k 0) ω ∈ allCores s H n d q F v c W β := by
  simp only [allCores,mem_iInter,coreHit_translate]

theorem allCores_inter (s H : ℤ) (n : ℕ) (d q F v c c' W β : ℝ) :
    (⋂ i : Fin n, coreHit (cutTime s H i.val) (cutTime s H (i.val+1)) d q F v c W β ∩
      coreHit (cutTime s H i.val) (cutTime s H (i.val+1)) d q F v c' W β) =
    allCores s H n d q F v c W β ∩ allCores s H n d q F v c' W β := by
  ext ω
  simp only [allCores,mem_iInter,mem_inter_iff,forall_and]

/-- A rectangle formula without conditional denominators. In particular
setting I = J gives the square of a one-coordinate probability. -/
theorem allCores_pair (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (s : ℤ) (hH : 0 < H) (n : ℕ) (d q A F : ℝ)
    (hW : 0 < W) (hb : β ≤ α) (hc : ∃ k : ℤ, c' = c+k)
    (hd : Disjoint (tube v c W α) (tube v c' W α))
    (hI : MeasurableSet I) (hJ : MeasurableSet J) :
    let C := allCores s H n d q F v c W β ∩ allCores s H n d q F v c' W β
    let f := freeMax s (cutTime s H n) d q A v c W α
    let g := freeMax s (cutTime s H n) d q A v c' W α
    (iid μ).real (C ∩ ((f ⁻¹' I) ∩ (g ⁻¹' J))) * (iid μ).real C =
      (iid μ).real (C ∩ (f ⁻¹' I)) * (iid μ).real (C ∩ (f ⁻¹' J)) := by
  obtain ⟨k,rfl⟩ := hc
  intro C f g
  have hE := reads_allCores s hH n d q F v c W hb
  have hE' := reads_allCores s hH n d q F v (c+k) W hb
  have he := allCores_translate s H n d q F v c W β k
  have hx : (iid μ).real (allCores s H n d q F v (c+k) W β) =
      (iid μ).real (allCores s H n d q F v c W β) := by
    rw [show allCores s H n d q F v (c+k) W β =
      translate (site k 0) ⁻¹' allCores s H n d q F v c W β from Set.ext he]
    exact (iid_translate μ _).measureReal_preimage hE.1.nullMeasurableSet
  have hleft {U : Set ℝ} (hU : MeasurableSet U) :
      (iid μ).real (C ∩ (f ⁻¹' U)) =
      (iid μ).real (allCores s H n d q F v c W β ∩ (f ⁻¹' U)) *
        (iid μ).real (allCores s H n d q F v (c+k) W β) := by
    unfold C
    rw [inter_right_comm]
    exact Reads.inter_real μ (hE.inter (reads_freeMax _ _ _ _ _ _ _ _ _ hU)) hE'
      (counted_disjoint _ _ hd)
  rw [hleft hI,hleft hJ]
  unfold C f g
  rw [freeMax_pair_inter μ d q A hW rfl hd hE hE' he hI hJ,
    Reads.inter_real μ hE hE' (counted_disjoint _ _ hd),hx]
  ring

end LPP.RewardTubes
