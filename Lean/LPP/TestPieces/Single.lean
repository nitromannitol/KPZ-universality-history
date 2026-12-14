module

public import LPP.TestPieces.Link
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # From the estimates on one signed piece to compatible joining bounds -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.TestPieces
open BlockDensity Walk

variable {μ : Measure ℝ} {o : Option Site} {ω : ArrayEnv} {X : Site → ℝ}
    {d b A b₀ B θ Z C : ℝ} {s t l r : ℤ} {i m j₀ : ℕ}

theorem decay_pos (θ : ℝ) (j : ℕ) : 0 < decay θ j :=
  Real.rpow_pos_of_pos (by norm_num) _

theorem decay_le_one (hθ : 0 ≤ θ) (j : ℕ) : decay θ j ≤ 1 :=
  Real.rpow_le_one_of_one_le_of_nonpos (by norm_num)
    (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hθ) (by positivity))

theorem decay_mono (hθ : θ ≤ 1) (j : ℕ) : decay 1 j ≤ decay θ j :=
  Real.rpow_le_rpow_of_exponent_le (by norm_num)
    (mul_le_mul_of_nonneg_right (neg_le_neg hθ) (Nat.cast_nonneg _))

theorem le_z (hθ : 0 ≤ θ) (hZ : 1 ≤ Z) (hC : 1 ≤ C) (j₀ i m : ℕ) :
    decay θ (q j₀ i m) ≤ z θ Z C j₀ i m := by
  unfold z
  split
  · exact (decay_le_one hθ _).trans hZ
  exact le_mul_of_one_le_left (decay_pos ..).le hC

theorem long_condition (ht : t-s ≤ (2:ℤ)^(m+1))
    (h : decay 1 (q j₀ i m)*2^i < (t:ℝ)-s) :
    i ≤ m+j₀+2 ∧ q j₀ i m = j₀ := by
  suffices i ≤ m+j₀+2 from ⟨this,max_eq_left (by omega)⟩
  by_contra hx
  have he : q j₀ i m + (m+2) = i := by unfold q; omega
  have hh : (t:ℝ)-s ≤ (2:ℝ)^(m+1) := by exact_mod_cast ht
  have hu : decay 1 (q j₀ i m)*2^i = (2:ℝ)^(m+2) := by
    rw [decay,neg_mul,one_mul,Real.rpow_neg (by norm_num),Real.rpow_natCast,
      inv_mul_eq_div,div_eq_iff (by positivity),mul_comm ((2:ℝ)^(m+2)),← pow_add,he]
  rw [hu] at h
  exact h.not_ge (hh.trans (pow_le_pow_right₀ (by norm_num) (by omega)))

theorem Good.link (h : Good μ o ω X d b A b₀ B θ Z C j₀ i m l r)
    (hl : l ≤ s) (hr : t ≤ r) (ht : t-s ≤ (2:ℤ)^(m+1))
    (hh : decay 1 (q j₀ i m)*2^i < (t:ℝ)-s)
    (x y : ℤ) (hx : |X (site x s)| ≤ B+1) (hy : |X (site y t)| ≤ B+1) :
    Link μ o ω d b A s t x y (z θ Z C j₀ i m) := by
  obtain ⟨he,hq⟩ := long_condition ht hh
  rw [hq] at hh
  have hw := h.long he (site x s) (site y t) (by simpa using hl) (by simpa using hr)
    (by simpa using hh.le) hx hy
  rw [z,ite_eq_left he]
  rw [layer_site,layer_site] at hw
  exact hw

theorem Good.control (h : Good μ o ω X d b A b₀ B θ Z C j₀ i m l r) (hb₀ : 0 < b₀)
    (hθ : θ ∈ Ioc (0:ℝ) 1) (hZ : 1 ≤ Z) (hC : 1 ≤ C)
    (hround : ∀ t : ℤ, ∀ a : ℝ, ∃ x : ℤ, |X (site x t)-a| ≤ decay θ j₀)
    (hl : l ≤ s) (hs : s ≤ t) (hr : t ≤ r) (ht : t-s ≤ (2:ℤ)^(m+1)) :
    Control μ o ω X d b A b₀ B (2^i) s t (decay θ (q j₀ i m)) (z θ Z C j₀ i m) := by
  have hδ := (decay_pos θ (q j₀ i m)).le
  have hz := le_z hθ.1.le hZ hC j₀ i m
  have hz₀ := hδ.trans hz
  refine ⟨hδ,hz₀,?_,?_,?_,?_⟩
  · intro π hπ
    let a := |X (vertex π s)|
    let D := (z θ Z C j₀ i m * Real.log (2+a) - energy μ o ω d b A s t π)/(2*b₀)
    have hh (u) (hu : u ∈ Icc s t) (w) (hw : w ∈ Icc s t) :
        |X (vertex π u)-X (vertex π w)| ≤ D := by
      apply (le_div_iff₀' (by positivity : 0 < 2*b₀)).mpr
      unfold a
      linarith only [h.upper s t hl hs hr π hπ u hu w hw]
    have hD : 0 ≤ D := (abs_nonneg _).trans (hh s ⟨le_rfl,hs⟩ s ⟨le_rfl,hs⟩)
    refine ⟨D,hD,hh,?_⟩
    have he := mul_le_mul_of_nonneg_left (Real.log_le_log
      (show 0 < 2+a by unfold a; positivity) (le_add_of_nonneg_right hD)) hz₀
    unfold D
    rw [mul_div_cancel₀ _ (by positivity : 2*b₀ ≠ 0)]
    unfold D a at he
    unfold a
    linarith only [he]
  · intro x hx
    rcases le_or_gt ((t:ℝ)-s) (decay 1 (q j₀ i m)*2^i) with hh|hh
    · obtain ⟨π,hπ,he,hw,hd⟩ := h.short s t hl hs hr hh (site x s)
        (.inl (layer_site ..)) (by linarith only [hδ,hx])
      rw [layer_site] at he
      change π s = x at he
      refine ⟨π t,⟨π,hπ,he,rfl,(neg_le_neg hz).trans hw⟩,?_⟩
      simpa only [vertex,he] using hd t ⟨hs,le_rfl⟩ s ⟨le_rfl,hs⟩
    obtain ⟨y,hy⟩ := hround t (X (site x s))
    rw [← (long_condition ht hh).2] at hy
    exact ⟨y,h.link hl hr ht hh x y (by linarith only [hx,hδ])
      (by linarith only [hx,(abs_sub_abs_le_abs_sub ..).trans hy]),hy⟩
  · intro y hy
    rcases le_or_gt ((t:ℝ)-s) (decay 1 (q j₀ i m)*2^i) with hh|hh
    · obtain ⟨π,hπ,he,hw,hd⟩ := h.short s t hl hs hr hh (site y t)
        (.inr (layer_site ..)) (by linarith only [hδ,hy])
      rw [layer_site] at he
      change π t = y at he
      refine ⟨π s,⟨π,hπ,rfl,he,(neg_le_neg hz).trans hw⟩,?_⟩
      simpa only [vertex,he] using hd s ⟨le_rfl,hs⟩ t ⟨hs,le_rfl⟩
    obtain ⟨x,hx⟩ := hround s (X (site y t))
    rw [← (long_condition ht hh).2] at hx
    exact ⟨x,h.link hl hr ht hh x y (by linarith only [hy,(abs_sub_abs_le_abs_sub ..).trans hx])
      (by linarith only [hy,hδ]),hx⟩
  intro hh x y hx hy
  exact h.link hl hr ht ((mul_le_mul_of_nonneg_right (decay_mono hθ.2 _)
    (by positivity)).trans_lt hh) x y (by linarith only [hx,hδ]) (by linarith only [hy,hδ])

end LPP.TestPieces
