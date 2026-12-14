module

public import LPP.ExpJoint.Score
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Convergence of lattice suprema at moving terminal sites, p. 157 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ExpJoint
open Landscape Layer TightGrid Burke ExpTight
open Evolution (Curve)

variable {ν : ProbabilityMeasure Landscape.Field} {W : ProbabilityMeasure Curve}
  {h x y a b ε : ℝ} {n : ℕ} {i j : ℤ} {k : ℕ → ℕ}

open ExpStart LimitCut

variable {z : ℕ → Space} {J I : ℕ → ℤ} {M : Landscape.Field} {f : Curve}


variable {R : ℤ → ℝ} {N : ℤ → ℕ}

theorem maximum (hk : Tendsto k atTop atTop) (hh : 0 < h)
    (hl : Evolution.Localized hh f M) (hg : ∀ n, Good h R N (k n) (z n))
    (hp : Tendsto (fun n => data (k n) (z n)) atTop (𝓝 (f,M)))
    (hj : Tendsto (fun n => coord (k n) h (J n)) atTop (𝓝 y)) :
    Tendsto (fun n => response (k n) h (1/2) (z n) (J n)) atTop
      (𝓝 (Evolution.out hh f M y)) := by
  obtain ⟨C,hC⟩ := bounded hk hg hj
  obtain ⟨⟨u,hu⟩,hmax⟩ := hl.exists_max y
  have hs := Drift.snapped hk zero_lt_one u
  have htest := score_limit hk hh hp hs hj
  let I (n : ℕ) := start (k n) h (z n) (J n)
  have he : (fun n => evalScore (k n) h (z n) (I n) (J n)) =ᶠ[atTop]
      (fun n => response (k n) h (1/2) (z n) (J n)) := by
    filter_upwards [hk.eventually (eventually_gt_atTop 0),hk.eventually (level_pos hh)]
      with n hn hm
    exact best hn hm _ _
  have hupp : ∀ᶠ n in atTop,
      evalScore (k n) h (z n) ⌊space (k n) 1*u⌋ (J n) ≤
        response (k n) h (1/2) (z n) (J n) := by
    filter_upwards [hk.eventually (eventually_gt_atTop 0),hk.eventually (level_pos hh),
      valid hk hh hs hj] with n hn hm hm'
    exact (variational (h:=h) (m:=level (k n) h) hn rfl hm (1/2) (z n).1 (z n).2 (J n)).2
      (mem_image_of_mem _ hm')
  rw [hl.out_apply]
  apply tendsto_of_subseq_tendsto
  intro j hj'
  obtain ⟨x,_,l,hl',hx⟩ := isCompact_Icc.tendsto_subseq'
    (x := fun n => loc (k (j n)) h (z (j n)) (J (j n))) (hj'.eventually hC).frequently
  have hρ := hj'.comp hl'.tendsto_atTop
  have hs' := score_limit (I:=I ∘ (j ∘ l)) (hk.comp hρ) hh (hp.comp hρ) hx (hj.comp hρ)
  have ht := hs'.congr' (he.comp_tendsto hρ)
  have h₁ := le_of_tendsto_of_tendsto (htest.comp hρ) ht (hρ.eventually hupp)
  have heq := le_antisymm (hmax x) (hu.symm.trans_le h₁)
  refine ⟨l,?_⟩
  rw [← heq]
  exact ht

end LPP.ExpJoint
