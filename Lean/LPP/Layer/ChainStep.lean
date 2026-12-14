module

public import LPP.Layer.ChainNet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Deterministic chaining on a finite set, p. 90 -/

@[expose] public section
noncomputable section
open Real

namespace LPP.Layer.Chain

variable {ι : Type*} {R θ d : ℝ}

private theorem choose_level {M r : ℝ} (hR : 0 < R) (hM : 1 < M)
    (hr : 0 < r) (hr' : r ≤ 4*R) :
    ∃ k : ℕ, 2*R/(2:ℝ)^k ≤ r/M ∧ (2:ℝ)^k*r ≤ 4*M*R := by
  have hMp := zero_lt_one.trans hM
  have he : 1 ≤ 4*M*R/r := (one_le_div hr).mpr
    (hr'.trans (by linarith only [mul_le_mul_of_nonneg_right hM.le hR.le]))
  obtain ⟨k,hk,hu⟩ := exists_nat_pow_near he (by norm_num : (1:ℝ) < 2)
  refine ⟨k,?_,(le_div_iff₀ hr).mp hk⟩
  rw [pow_succ,div_lt_iff₀ hr] at hu
  rw [div_le_div_iff₀ (by positivity) hMp]
  linarith only [hu]

private theorem compare {M N r s A z : ℝ} (hθ : 0 < θ) (hd : 0 < d)
    (hA : 0 < A) (hz : 0 < z) (hR : 0 < R) (hM : 0 < M)
    (hN : 0 < N) (hr : 0 < r) (hs : 0 ≤ s)
    (hNr : N*r ≤ 4*M*R) (hSr : s ≤ 3*r) :
    A*(d*z*N^(θ/2))*s^θ ≤
      (2*d*(4*M)^(θ/2)*(3:ℝ)^θ)*A*R^(θ/2)*z*r^(θ/2)/2 := by
  have hb := rpow_le_rpow (by positivity) hNr (half_pos hθ).le
  rw [mul_rpow hN.le hr.le,mul_rpow (by positivity) hR.le] at hb
  calc
    _ ≤ A*(d*z*N^(θ/2))*(3*r)^θ := by gcongr
    _ = A*d*z*3^θ*r^(θ/2)*(N^(θ/2)*r^(θ/2)) := by
      rw [mul_rpow (by norm_num : (0:ℝ) ≤ 3) hr.le,
        show r^θ = r^(θ/2)*r^(θ/2) by rw [← rpow_add hr,add_halves]]
      ring
    _ ≤ A*d*z*3^θ*r^(θ/2)*((4*M)^(θ/2)*R^(θ/2)) := by gcongr
    _ = _ := by ring

private theorem closest {S : Finset ι} {X Y : ι → ℝ} {f : ι → ℝ}
    {L ε : ℝ} (h : ∃ i ∈ S, ∃ j ∈ S, L*(dist X Y i j)^ε < |f i-f j|) :
    ∃ i ∈ S, ∃ j ∈ S, L*(dist X Y i j)^ε < |f i-f j| ∧
      ∀ a ∈ S, ∀ b ∈ S, dist X Y a b < dist X Y i j →
        |f a-f b| ≤ L*(dist X Y a b)^ε := by
  classical
  let B := (S ×ˢ S).filter fun u => L*(dist X Y u.1 u.2)^ε < |f u.1-f u.2|
  obtain ⟨i,hi,j,hj,he⟩ := h
  have hn : B.Nonempty := ⟨(i,j),Finset.mem_filter.mpr
    ⟨Finset.mem_product.mpr ⟨hi,hj⟩,he⟩⟩
  obtain ⟨⟨a,b⟩,hab,hm⟩ := B.exists_min_image (fun u => dist X Y u.1 u.2) hn
  obtain ⟨hab,hg⟩ := Finset.mem_filter.mp hab
  obtain ⟨ha,hb⟩ := Finset.mem_product.mp hab
  refine ⟨a,ha,b,hb,hg,?_⟩
  intro x hx y hy hlt
  exact le_of_not_gt fun hh => hlt.not_ge (hm (x,y)
    (Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨hx,hy⟩,hh⟩))

/-- To control the two endpoint errors, take a closest pair violating
the target bound. Each endpoint is much closer to its representative
than to the other endpoint. A coincident pair is already tested on a
sufficiently fine net. -/
theorem step (hθ : 0 < θ) (hd : 0 < d) :
    ∃ K : ℝ, 0 < K ∧ ∀ (S : Finset ι) (X Y f : ι → ℝ) (T : ℕ → Finset ι)
      (A R z : ℝ), 0 < A → 0 < R → 0 < z →
      (∀ i ∈ S, |X i| ≤ R) → (∀ i ∈ S, |Y i| ≤ R) →
      (∀ k, T k ⊆ S) → (∀ k : ℕ, S.card ≤ 2^k → T k = S) →
      (∀ k : ℕ, ∀ i ∈ S, ∃ j ∈ T k, dist X Y i j ≤ 2*R/(2:ℝ)^k) →
      (∀ k : ℕ, ∀ a ∈ T k, ∀ b ∈ T k,
        |f a-f b| ≤ A*(d*z*((2:ℝ)^k)^(θ/2))*(dist X Y a b)^θ) →
      ∀ i ∈ S, ∀ j ∈ S, |f i-f j| ≤ K*A*R^(θ/2)*z*(dist X Y i j)^(θ/2) := by
  let M := (4:ℝ)^((θ/2)⁻¹)
  have hε := half_pos hθ
  have hM : 1 < M := one_lt_rpow (by norm_num) (inv_pos.mpr hε)
  have hMp := zero_lt_one.trans hM
  have hm : M^(θ/2) = 4 := by
    unfold M
    rw [← rpow_mul (by norm_num : (0:ℝ) ≤ 4),inv_mul_cancel₀ hε.ne',rpow_one]
  let K := 2*d*(4*M)^(θ/2)*(3:ℝ)^θ
  have hK : 0 < K := by unfold K; positivity
  refine ⟨K,hK,?_⟩
  intro S X Y f T A R z hA hR hz hX hY hs he ht hb
  by_contra! h
  obtain ⟨i,hi,j,hj,hbad,hmin⟩ := closest h
  let r := dist X Y i j
  let L := K*A*R^(θ/2)*z
  have hL : 0 < L := by unfold L; positivity
  rcases (dist_nonneg X Y i j).eq_or_lt with hr | hr
  · obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt S.card (by norm_num : (1:ℕ) < 2)
    have hh := hb k i (by rw [he k hk.le]; exact hi) j (by rw [he k hk.le]; exact hj)
    rw [← hr,zero_rpow hθ.ne',mul_zero] at hh
    rw [← hr,zero_rpow hε.ne',mul_zero] at hbad
    exact hbad.not_ge hh
  have hr' : r ≤ 4*R := by
    unfold r dist
    linarith only [abs_sub (X i) (X j),abs_sub (Y i) (Y j),hX i hi,hX j hj,hY i hi,hY j hj]
  obtain ⟨k,hk,hk'⟩ := choose_level hR hM hr hr'
  obtain ⟨a,ha,hia⟩ := ht k i hi
  obtain ⟨b,hb',hjb⟩ := ht k j hj
  have hsmall : r/M < r := div_lt_self hr hM
  have herr (x : ι) (hx : x ∈ S) (y : ι) (hy : y ∈ T k)
      (hxy : dist X Y x y ≤ 2*R/(2:ℝ)^k) :
      |f x-f y| ≤ L*r^(θ/2)/4 := by
    have h' := hxy.trans hk
    refine (hmin x hx y (hs k hy) (h'.trans_lt hsmall)).trans ?_
    have ht' := rpow_le_rpow (dist_nonneg X Y x y) h' hε.le
    rw [div_rpow hr.le hMp.le,hm] at ht'
    exact (mul_le_mul_of_nonneg_left ht' hL.le).trans_eq (mul_div_assoc L _ 4).symm
  have hab : dist X Y a b ≤ 3*r := by
    have h₁ := dist_triangle X Y a i b
    have h₂ := dist_triangle X Y i j b
    rw [dist_comm X Y a i] at h₁
    change dist X Y i b ≤ r + dist X Y j b at h₂
    linarith only [h₁,h₂,hia.trans hk,hjb.trans hk,hsmall]
  have hu : |f a-f b| ≤ L*r^(θ/2)/2 :=
    (hb k a ha b hb').trans (compare hθ hd hA hz hR hMp (by positivity)
      hr (dist_nonneg X Y a b) hk' hab)
  have hv := herr j hj b hb' hjb
  rw [abs_sub_comm] at hv
  apply hbad.not_ge
  change |f i-f j| ≤ L*r^(θ/2)
  linarith only [abs_sub_le (f i) (f a) (f j),abs_sub_le (f a) (f b) (f j),
    herr i hi a ha hia,hu,hv]

end LPP.Layer.Chain
