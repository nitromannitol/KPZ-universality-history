module

public import LPP.Profile.TwoSiteMeasure
public import LPP.Profile.GreenRectangle
import Mathlib.Tactic.Linarith

/-!
# Pairing direct and independent endpoint noises, pp. 54–55

The direct motion uses a common noise at the two endpoints. In the
replacement motion they are independent. Summing the differences at (x,y)
and (y,x) gives the negatively oriented boundary of a square.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped NNReal Interval

namespace LPP.Profile

def ends (F J : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ :=
  horizontalLine F J 0 p.1 p.2 - verticalLine F J 0 p.2 p.1

def endGap (F J : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ :=
  ends F J (p.1,p.1) - ends F J p

variable {F J : ℝ × ℝ → ℝ} {L M : ℝ≥0} {x y : ℝ}

theorem endGap_pair (hf : LipschitzWith L F) (hj : MaxOutput J) (hxy : x ≤ y) :
    endGap F J (x,y) + endGap F J (y,x) =
      -(∫ u in x..y, ∫ v in x..y, curl F J (u,v)) := by
  have hh (z : ℝ) :
      horizontalLine F J 0 x z + horizontalLine F J x y z = horizontalLine F J 0 y z :=
    lineIntegral_add (lipschitz_horizontal hf z).continuous (lipschitz_horizontal hj.lipschitz z) _ _ _
  have hv (z : ℝ) :
      verticalLine F J 0 x z + verticalLine F J x y z = verticalLine F J 0 y z :=
    lineIntegral_add (lipschitz_vertical hf z).continuous (lipschitz_vertical hj.lipschitz z) _ _ _
  rw [← green_rectangle hf hj hxy hxy]
  simp only [endGap, ends]
  linarith only [hh x,hh y,hv x,hv y]

theorem integrable_curl (hf : LipschitzWith L F) (hj : LipschitzWith M J)
    (ρ : Measure (ℝ × ℝ)) [IsFiniteMeasure ρ] : Integrable (curl F J) ρ :=
  Integrable.of_bound (measurable_curl hf.continuous hj.continuous).aestronglyMeasurable _
    (ae_of_all _ (norm_curl_le hf hj))

def squareIntegral (g : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ :=
  ∫ z in square p, g z ∂noiseSquare

theorem squareIntegral_eq (hg : Integrable F noiseSquare)
    (hx : x ∈ Ioo (0:ℝ) 1) (hy : y ∈ Ioo (0:ℝ) 1) (hxy : x ≤ y) :
    squareIntegral F (x,y) = ∫ u in x..y, ∫ v in x..y, F (u,v) := by
  have hs : Ico x y ⊆ Ioo (0:ℝ) 1 := fun z hz =>
    ⟨hx.1.trans_le hz.1, hz.2.trans hy.2⟩
  have hr : noiseSquare.restrict (square (x,y)) =
      (volume.restrict (Ico x y)).prod (volume.restrict (Ico x y)) := by
    unfold noiseSquare unitNoise square
    rw [← Measure.prod_restrict, Measure.restrict_restrict_of_subset hs]
  have hi : Integrable F (noiseSquare.restrict (square (x,y))) := hg.restrict
  unfold squareIntegral
  rw [hr] at hi ⊢
  rw [integral_prod F hi, integral_Ico_eq_integral_Ioc, intervalIntegral.integral_of_le hxy]
  simp_rw [integral_Ico_eq_integral_Ioc, intervalIntegral.integral_of_le hxy]

theorem squareIntegral_reverse (F : ℝ × ℝ → ℝ) (hxy : x ≤ y) :
    squareIntegral F (y,x) = 0 := by
  simp [squareIntegral, square, Ico_eq_empty_of_le hxy]

theorem endGap_square (hf : LipschitzWith L F) (hj : MaxOutput J)
    (hx : x ∈ Ioo (0:ℝ) 1) (hy : y ∈ Ioo (0:ℝ) 1) :
    endGap F J (x,y) + endGap F J (y,x) =
      -(squareIntegral (curl F J) (x,y) + squareIntegral (curl F J) (y,x)) := by
  have hi := integrable_curl hf hj.lipschitz noiseSquare
  rcases le_total x y with h | h
  · rw [squareIntegral_reverse _ h,add_zero,squareIntegral_eq hi hx hy h,endGap_pair hf hj h]
  · rw [squareIntegral_reverse _ h,zero_add,squareIntegral_eq hi hy hx h,add_comm,endGap_pair hf hj h]

end LPP.Profile
