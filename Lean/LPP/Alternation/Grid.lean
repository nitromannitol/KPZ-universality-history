module

public import LPP.Alternation.Swap
import Mathlib.Tactic.Linarith

/-! # Constructing the finitely many competing witnesses from alternation, p. 98 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Alternation
open Layer LocalKernel BlockDensity

variable {a b a' b' : Site} {π : Path a b} {τ : Path a' b'}
    {ω : ArrayEnv} {A d q ε v c W r B M θ : ℝ} {cuts : ℕ → ℤ} {P : ℕ} {n T : ℤ}
    {G : Finset ℝ} {m : Fin P → Mark}

/-- The oscillation on the marked interval is at most a hundredth of r. -/
theorem mark_movement (hT : 0 < T) (hθ : 0 < θ) (hM : 0 ≤ M)
    (hsize : M*((n:ℝ)/T)^θ ≤ r/100)
    (hmod : ∀ t ∈ Icc (0:ℤ) T, ∀ u ∈ Icc (0:ℤ) T,
      |pos v c W π u - pos v c W π t| ≤ M*(|(u:ℝ)-t|/T)^θ)
    {t : ℤ} (ht : t ∈ Icc (0:ℤ) T) {z : Site} (hz : π.Visits z)
    (htz : layer z ∈ Icc (0:ℤ) T) (he : layer z ∈ Icc t (t+n)) :
    |x v c W z - pos v c W π t| ≤ r/100 := by
  have h := hmod t ht (layer z) htz
  rw [pos_visit v c W hz,← Int.cast_sub,abs_of_nonneg (Int.cast_nonneg
    (sub_nonneg.mpr he.1))] at h
  refine h.trans (le_trans ?_ hsize)
  refine mul_le_mul_of_nonneg_left (Real.rpow_le_rpow ?_ ?_ hθ.le) hM
  · exact div_nonneg (Int.cast_nonneg (sub_nonneg.mpr he.1)) (by positivity)
  exact div_le_div_of_nonneg_right (Int.cast_le.mpr (by have := he.2; omega)) (by positivity)

theorem follows_of_grid (hT : 0 < T) (hθ : 0 < θ) (hM : 0 ≤ M)
    (hsize : M*((n:ℝ)/T)^θ ≤ r/100)
    (hmod : ∀ t ∈ Icc (0:ℤ) T, ∀ u ∈ Icc (0:ℤ) T,
      |pos v c W π u - pos v c W π t| ≤ M*(|(u:ℝ)-t|/T)^θ)
    (ha : layer a = 0) (hb : layer b = T)
    (hc : ∀ i, i ≤ P+1 → cuts i ∈ Icc 0 T)
    (hm : Marks cuts n G r m) {f : Mark → ℝ}
    (hg : ∀ i : Fin P, |pos v c W π (cuts (i.val+1)) - f (m i)| ≤ r/100) :
    Follows v c W r m f π := by
  intro z hz i hi
  rw [(hm i).1,(hm i).2.1] at hi
  have ht := visit_layer hz
  rw [ha,hb] at ht
  have h := mark_movement hT hθ hM hsize hmod (hc (i.val+1) (by omega)) hz ht hi
  have h' := (abs_sub_le (x v c W z) (pos v c W π (cuts (i.val+1))) (f (m i))).trans
    (add_le_add h (hg i))
  constructor
  · linarith only [h',abs_nonneg (x v c W z - f (m i))]
  intro _
  linarith only [h']

/-- One choice of marks for all the competing paths, determined by the two
original paths at the interior cuts. All witnesses use the endpoints of π. -/
theorem witnesses (hT : 0 < T) (hW : 0 < W) (hA : 0 < A)
    (hr : 0 < r) (hε : ε ∈ Icc (0:ℝ) 1)
    (hθ : 0 < θ) (hM : 0 ≤ M) (hreg : Regular ω d q A v c W B M θ T)
    (ha : layer a = 0) (hb : layer b = T) (ha' : layer a' = 0) (hb' : layer b' = T)
    (hax : |x v c W a| ≤ B+1) (hbx : |x v c W b| ≤ B+1)
    (hax' : |x v c W a'| ≤ B+1) (hbx' : |x v c W b'| ≤ B+1)
    (hc : ∀ i, i ≤ P+1 → cuts i ∈ Icc 0 T)
    (hn : 0 ≤ n) (hgap : ∀ i, i ≤ P → cuts i+n < cuts (i+1))
    (hsize : M*((n:ℝ)/T)^θ ≤ r/100)
    (hgrid : ∀ y : ℝ, |y| ≤ M → ∃ z ∈ G, |y-z| ≤ r/100)
    (hπ : Near ω d q A ε π) (hτ : Near ω d q A ε τ)
    (halt : Alternates v c W r cuts P π τ) :
    ∃ m : Fin P → Mark, Marks cuts n G r m ∧
      ∀ j : Option (Fin P), ∃ σ : Path a b,
        Stays (allowed v c W r m j) σ ∧ Near ω d q A (2*ε) σ := by
  have he : ε ≤ 4 := by linarith only [hε.2]
  obtain ⟨h₁,h₂⟩ := hreg π ha hb hax hbx (hπ.mono hA.le he)
  obtain ⟨h₃,h₄⟩ := hreg τ ha' hb' hax' hbx' (hτ.mono hA.le he)
  choose f hf hf' using fun i : Fin P => hgrid _ (h₁ (cuts (i.val+1)) (hc (i.val+1) (by omega)))
  choose g hg hg' using fun i : Fin P => hgrid _ (h₃ (cuts (i.val+1)) (hc (i.val+1) (by omega)))
  let m : Fin P → Mark := fun i => ⟨cuts (i.val+1),cuts (i.val+1)+n,f i,g i⟩
  have hm : Marks cuts n G r m := by
    intro i
    refine ⟨rfl,rfl,hf i,hg i,?_⟩
    let y := pos v c W π (cuts (i.val+1))
    let z := pos v c W τ (cuts (i.val+1))
    have h : r ≤ |y-z| := halt.1 (i.val+1) (by omega)
    have hg'' : |g i-z| ≤ r/100 := by rw [abs_sub_comm]; exact hg' i
    change r/2 < |f i - g i|
    linarith only [h,hr,hf' i,hg'',abs_sub_le y (f i) z,abs_sub_le (f i) (g i) z]
  have hfirst : Follows v c W r m Mark.first π :=
    follows_of_grid hT hθ hM hsize h₂ ha hb hc hm hf'
  have hsecond : Follows v c W r m Mark.second τ :=
    follows_of_grid hT hθ hM hsize h₄ ha' hb' hc hm hg'
  refine ⟨m,hm,?_⟩
  rintro (_|i)
  · refine ⟨π,?_,hπ.mono hA.le (by linarith only [hε.1])⟩
    intro z hz i hi
    simpa only [reduceCtorEq,ite_false] using hfirst hz i hi
  exact swapped hW hr ha hb ha' hb' hc hn hgap hπ hτ halt hm hfirst hsecond i

end LPP.Alternation
