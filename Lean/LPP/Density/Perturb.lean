module

public import LPP.Density.Cutoff
public import LPP.Density.VolumeBlock
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Truncated change of the height coordinates, pp. 61–62 -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal ENNReal

namespace LPP.Density

def clipHeight (R : ℕ) (x : ℝ) : ℝ := max (-4*R) (min x (4*R))

theorem abs_clipHeight_le (R : ℕ) (x : ℝ) : |clipHeight R x| ≤ 4*R := by
  refine abs_le.mpr ⟨by rw [← neg_mul]; exact le_max_left _ _, ?_⟩
  exact max_le (by linarith [Nat.cast_nonneg (α := ℝ) R]) (min_le_right _ _)

theorem clipHeight_eq {R : ℕ} {x : ℝ} (h : |x| ≤ 4*R) : clipHeight R x = x := by
  rw [clipHeight, min_eq_left (abs_le.mp h).2, neg_mul, max_eq_right (abs_le.mp h).1]

theorem clipHeight_lipschitz (R : ℕ) (x y : ℝ) :
    |clipHeight R x - clipHeight R y| ≤ |x-y| := by
  have hl : LipschitzWith 1 (clipHeight R) :=
    (LipschitzWith.id.min_const (4*(R:ℝ))).const_max (-4*(R:ℝ))
  simpa only [Real.dist_eq, NNReal.coe_one, one_mul] using hl.dist_le_mul x y

variable {ι : Type*}

def perturb (A : ι → ι → Prop) (M : Set ι) (R : ℕ) (len : (ι → ℝ) → ι → ι → ℝ)
    (z : ι) (anchor : ι → ℝ) (θ : ℝ) (y : ι → ℝ) (v : ι) : ℝ :=
  θ * (χ A M R (len y) v * clipHeight R (y z + anchor v - y v))

variable [Fintype ι] {A : ι → ι → Prop} {M : Set ι} {R : ℕ}
  {len : (ι → ℝ) → ι → ι → ℝ} {z : ι} {anchor : ι → ℝ} {θ K : ℝ}

theorem perturb_eq_zero {v : ι} (hv : ¬ InCutoffBall A M R v) (y : ι → ℝ) :
    perturb A M R len z anchor θ y v = 0 := by
  simp [perturb,χ_zero_of_not_mem hv]

theorem perturb_le (hn : ∀ y, ∀ ⦃u v⦄, A u v → 0 ≤ len y u v)
    (hθ : 0 ≤ θ) (M : Set ι) (R : ℕ) (z : ι) (anchor y : ι → ℝ) (v : ι) :
    |perturb A M R len z anchor θ y v| ≤ 4*θ*R := by
  rw [perturb, abs_mul, abs_of_nonneg hθ, abs_mul, abs_of_nonneg (χ_nonneg ..)]
  exact (mul_le_mul_of_nonneg_left (mul_le_mul (χ_le_one (hn y) M R v)
    (abs_clipHeight_le ..) (abs_nonneg _) zero_le_one) hθ).trans_eq (by ring)

theorem perturb_lipschitz (hn : ∀ y, ∀ ⦃u v⦄, A u v → 0 ≤ len y u v)
    (hK : 0 ≤ K) (hl : ∀ x y, ∀ ⦃u v⦄, A u v → |len x u v - len y u v| ≤ K*dist x y)
    (hθ : 0 ≤ θ) (M : Set ι) (R : ℕ) (z : ι) (anchor : ι → ℝ) :
    LipschitzWith ⟨θ*(4*R*(R*K)+2), by positivity⟩ (perturb A M R len z anchor θ) := by
  refine LipschitzWith.of_dist_le_mul fun x y => (dist_pi_le_iff (mul_nonneg (NNReal.coe_nonneg _) dist_nonneg)).mpr fun v => ?_
  let c := fun w => χ A M R (len w) v
  let b := fun w : ι → ℝ => clipHeight R (w z + anchor v - w v)
  have hc : |c x - c y| ≤ (R:ℝ)*(K*dist x y) :=
    χ_lipschitz (by positivity) (hl x y) M R v
  have hcoord (i : ι) : |x i - y i| ≤ dist x y := by
    rw [← Real.dist_eq]
    exact dist_le_pi_dist x y i
  have hb : |b x - b y| ≤ 2*dist x y := by
    refine (clipHeight_lipschitz R _ _).trans ?_
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp (hcoord z),abs_le.mp (hcoord v)]
  have h₁ : |(c x-c y)*b x| ≤ (R:ℝ)*(K*dist x y)*(4*R) := by
    rw [abs_mul]
    exact mul_le_mul hc (abs_clipHeight_le ..) (abs_nonneg _) (by positivity)

  have h₂ : |c y*(b x-b y)| ≤ 2*dist x y := by
    rw [abs_mul,abs_of_nonneg (show 0 ≤ c y from χ_nonneg ..)]
    exact (mul_le_of_le_one_left (abs_nonneg _) (χ_le_one (hn y) M R v)).trans hb
  rw [Real.dist_eq]
  change |θ*(c x*b x) - θ*(c y*b y)| ≤ θ*(4*R*(R*K)+2) * dist x y
  rw [← mul_sub, abs_mul, abs_of_nonneg hθ,
    show c x*b x - c y*b y = (c x-c y)*b x + c y*(b x-b y) by ring]
  exact (mul_le_mul_of_nonneg_left ((abs_add_le _ _).trans
    (add_le_add h₁ h₂)) hθ).trans_eq (by ring)

end LPP.Density
