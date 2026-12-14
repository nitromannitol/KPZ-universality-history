module

public import LPP.Slab.RecordBasic
public import LPP.LowerTail.OuterBand

/-! # Dyadic tree joining an interval to a single station, p. 78 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Slab
open LowerTail

variable (μ : Measure ℝ) [IsProbabilityMeasure μ] (p : ℝ)

/-- Stage j starts with two groups of size 2^j. -/
def treeHeight (j : ℕ) : ℤ := height μ p (2^(j+1))

theorem treeHeight_pos (j : ℕ) : 0 < treeHeight μ p j := height_pos μ p _

def treeCost (j : ℕ) : ℝ := Λ μ p (2^(j+1))

def treeLeft (j : ℕ) : ℕ := bandLeft μ p (treeHeight_pos μ p j) (treeCost μ p j)

/-- Total number of counted rows. -/
def treeRows (J : ℕ) : ℤ := ∑ j ∈ Finset.range J, treeHeight μ p j

/-- Displacement from the leftmost start to the common target. -/
def treeTarget (J : ℕ) : ℤ := ∑ j ∈ Finset.range J, ((treeLeft μ p j:ℤ) + 2^j)

/-- Total cost with larger tolerance at the more numerous early stages. -/
def treeBudget (J : ℕ) : ℝ := ∑ j ∈ Finset.range J, ((J:ℝ)-j) * treeCost μ p j

theorem treeRows_nonneg (J : ℕ) : 0 ≤ treeRows μ p J :=
  Finset.sum_nonneg fun j _ => (treeHeight_pos μ p j).le

theorem treeRows_pos {J : ℕ} (hJ : 0 < J) : 0 < treeRows μ p J :=
  Finset.sum_pos (fun j _ => treeHeight_pos μ p j) (Finset.nonempty_range_iff.mpr hJ.ne')

theorem treeTarget_nonneg (J : ℕ) : 0 ≤ treeTarget μ p J :=
  Finset.sum_nonneg fun _ _ => by positivity

variable {μ p}

/-- The prescribed right and left displacements both lie in the cost band. -/
theorem tree_mem_costBand (hμ : ConditionB μ) (hp : (∫ x, x ∂μ) < p) (j : ℕ) :
    treeLeft μ p j ∈ costBand μ p (treeHeight_pos μ p j) (treeCost μ p j) ∧
    treeLeft μ p j + 2^j ∈ costBand μ p (treeHeight_pos μ p j) (treeCost μ p j) := by
  have hl : (2:ℕ)^(j+1) ≤ widthAt μ p (treeHeight_pos μ p j) (treeCost μ p j) := by
    change (2:ℕ)^(j+1) ≤ width μ p (height_pos μ p (2^(j+1)))
    exact_mod_cast le_width_height hμ hp ((2:ℝ)^(j+1))
  have hi : (2:ℕ)^j < 2^(j+1) := pow_lt_pow_right₀ (by decide) (Nat.lt_succ_self _)
  rw [costBand_eq_Ico hμ hp (show costScale μ p (treeHeight_pos μ p j) ≤ treeCost μ p j from le_rfl)]
  unfold treeLeft
  simp only [mem_Ico]
  omega

end LPP.Slab

