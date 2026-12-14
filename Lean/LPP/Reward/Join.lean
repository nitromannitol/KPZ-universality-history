module

public import LPP.RewardTubes.Core
public import LPP.Reward.Slices
public import LPP.RewardScale.Length
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Concatenating high paths through the cores, p. 104 -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.Reward
open Layer Priced Shape LowerTail Directional Contact Slab BlockDensity Alternation Deficit LocalKernel
open scoped Classical


open RewardTubes
variable {ω : ArrayEnv} {s H : ℤ} {d q F v c W β A α F₀ : ℝ} {n : ℕ}

def sliceEvent (s H : ℤ) (d q F v c W β : ℝ) (i : ℕ) : Set ArrayEnv :=
  coreHit (cutTime s H i) (cutTime s H (i+1)) d q F v c W β

/-- Each end station is the common start of the next piece, even when
rounding hits a half-integer. -/
theorem concat_core (hF : 0 < F) (hn : 0 < n)
    (h : ∀ i < n, ω ∈ sliceEvent s H d q F v c W β i) :
    ∃ π : Path (site (line v c s) s) (site (line v c (cutTime s H n)) (cutTime s H n)),
      Stays (tube v c W β) π ∧ n*F ≤ π.centeredArrival ω d q := by
  induction n,hn using Nat.le_induction with
  | base =>
    have he := h 0 (by decide)
    unfold sliceEvent coreHit at he
    rw [cutTime_zero] at he
    obtain ⟨π,hπ,hs⟩ := he
    exact ⟨π,hπ,by simpa using (le_div_iff₀ hF).mp hs⟩
  | succ n _ ih =>
    obtain ⟨π,hπ,hs⟩ := ih (fun i hi => h i (by omega))
    obtain ⟨τ,hτ,ht⟩ := h n (by omega)
    refine ⟨π.append τ,stays_append.mpr ⟨hπ,hτ⟩,?_⟩
    rw [Path.centeredArrival_append,Nat.cast_succ,add_mul]
    exact add_le_add hs ((le_div_iff₀ hF).mp ht)

theorem free_lower (hW : 0 < W) (hF : 0 < F) (hA : 0 < A) (hF₀ : 0 < F₀)
    (hb : β ≤ α)
    (h : ∀ i : Fin (RewardScale.J F₀ A F), ω ∈ sliceEvent s H d q F v c W β i.val) :
    F₀ ≤ freeMax s (s+RewardScale.τ F₀ A F H) d q A v c W α ω := by
  obtain ⟨π,hπ,hs⟩ := concat_core hF (RewardScale.J_pos hF₀ hA hF)
    (fun i hi => h ⟨i,hi⟩)
  exact (RewardScale.J_score hF₀ hA hF).1.trans ((div_le_div_of_nonneg_right hs hA.le).trans
    (le_freeMax d q ω hA hW (layer_site ..) (layer_site ..)
      (hπ.mono (fun y he => le_trans (show |x v c W y| ≤ β from he) hb))))

end LPP.Reward
