module

public import LPP.Alternation.Grid
public import LPP.Comparison.Basic
import Mathlib.Tactic.Linarith

/-! # Comparison of all marked maxima on a common block of endpoints, pp. 98–99 -/

@[expose] public section
noncomputable section
open Set

namespace LPP.Alternation
open Layer LocalKernel BlockDensity Priced Comparison

variable {ω : ArrayEnv} {A d q ε v c W r B M θ : ℝ} {cuts : ℕ → ℤ} {P : ℕ} {n T : ℤ}
    {G : Finset ℝ} {m : Fin P → Mark} {X : Prices} {i j i' j' : ℤ}
    {π : Path (site i 0) (site j T)} {τ : Path (site i' 0) (site j' T)}

theorem Regular.inner (hreg : Regular ω d q A v c W B M θ T)
    (hT : 0 < T) (hθ : 0 < θ) (hM : 0 ≤ M) (hr : 0 < r)
    (hsize : M*((n:ℝ)/T)^θ ≤ r/100)
    (hax : |x v c W (site i 0)| ≤ B+1) (hbx : |x v c W (site j T)| ≤ B+1)
    (hc : ∀ l, l ≤ P+1 → cuts l ∈ Icc 0 T)
    (hm : Marks cuts n G r m) (hπ : Near ω d q A 4 π)
    {l : Fin P} (hπ' : Stays (allowed v c W r m (some l)) π) :
    ∀ u : Site, π.Visits u → layer u ∈ Icc (m l).start (m l).stop →
      |x v c W u - (m l).second| ≤ r/8 := by
  intro u hu ht
  have h₁ := (hreg π (layer_site ..) (layer_site ..) hax hbx hπ).2
  have h₂ := visit_layer hu
  rw [layer_site,layer_site] at h₂
  have h₃ : (m l).start ∈ Icc 0 T := by
    rw [(hm l).1]; exact hc (l.val+1) (by omega)
  have h₄ : layer u ∈ Icc (m l).start ((m l).start + n) := by
    rw [(hm l).1]
    rwa [(hm l).1,(hm l).2.1] at ht
  have h₅ := mark_movement hT hθ hM hsize h₁ h₃ hu h₂ h₄
  have hv := visits_station π (r := (m l).start)
    (by rw [layer_site]; exact h₃.1) (by rw [layer_site]; exact h₃.2)
  have h₆ : |pos v c W π (m l).start - (m l).second| ≤ r/50 := by
    have e := (hπ' hv l (by rw [layer_site]; exact ⟨le_rfl,ht.1.trans ht.2⟩)).2 (layer_site ..)
    simpa only [pos,ite_true] using e
  exact (abs_sub_le _ _ _).trans ((add_le_add h₅ h₆).trans (by linarith))

/-- Taking both endpoints in the same deterministic finite block avoids
any perturbation of the middle segment. One upper oscillation bound for
the full kernel costs one extra unit ε in the normalized deficit. -/
theorem agrees_of_witnesses (hT : 0 < T) (hA : 0 < A)
    (hr : 0 < r) (hε : ε ∈ Icc (0:ℝ) 1)
    (hθ : 0 < θ) (hM : 0 ≤ M) (hreg : Regular ω d q A v c W B M θ T)
    (hc : ∀ l, l ≤ P+1 → cuts l ∈ Icc 0 T)
    (hsize : M*((n:ℝ)/T)^θ ≤ r/100)
    (hm : Marks cuts n G r m)
    (hw : ∀ o : Option (Fin P), ∃ σ : Path (site i 0) (site j T),
      Stays (allowed v c W r m o) σ ∧ Near ω d q A (2*ε) σ)
    (hi : i ∈ X.input) (hj : j ∈ X.output)
    (hP : ∀ k ∈ X.input, X.P k = 0) (hQ : ∀ k ∈ X.output, X.Q k = 0)
    (hin : ∀ k ∈ X.input, |x v c W (site k 0)| ≤ B+1)
    (hout : ∀ k ∈ X.output, |x v c W (site k T)| ≤ B+1)
    {hij : site i 0 ≤ site j T}
    (hK : ∀ k ∈ X.input, ∀ l ∈ X.output, ∀ h : site k 0 ≤ site l T,
      K ω d q h ≤ K ω d q hij + ε*A) :
    ∀ l, ω ∈ agrees X 0 T d q A ε v c W r m l := by
  let S := allowed v c W r m
  let V (o : Option (Fin P)) := value X 0 T (S o) d q ω
  have h₁ (o : Option (Fin P)) : Reach X 0 T (S o) := by
    obtain ⟨σ,hσ,_⟩ := hw o
    exact ⟨i,hi,j,hj,σ,hσ⟩
  have h₂ (o : Option (Fin P)) : K ω d q hij - 2*ε*A ≤ V o := by
    obtain ⟨σ,hσ,hσ'⟩ := hw o
    have he := le_value d q ω hi hj hσ
    rw [hP i hi,hQ j hj,zero_add,add_zero] at he
    exact le_trans hσ' he
  have h₃ (o : Option (Fin P)) : V o ≤ K ω d q hij + ε*A := by
    apply value_le (h₁ o)
    intro k hk l hl σ _
    rw [hP k hk,hQ l hl,zero_add,add_zero]
    exact (centeredArrival_le_K ω d q σ).trans (hK k hk l hl _)
  intro l
  constructor
  · change |V (some l)/A - V none/A| ≤ 3*ε
    rw [← sub_div,abs_div,abs_of_pos hA,div_le_iff₀ hA,abs_le]
    constructor <;> linarith only [h₂ (some l),h₂ none,h₃ (some l),h₃ none]
  obtain ⟨k,hk,y,hy,σ,hσ,hval⟩ := (h₁ (some l)).attained d q ω
  refine ⟨k,hk,y,hy,σ,hσ,hval,?_⟩
  rw [hP k hk,hQ y hy,zero_add,add_zero] at hval
  have hσ' : Near ω d q A (3*ε) σ := by
    unfold Near
    change V (some l) = _ at hval
    linarith only [hK k hk y hy σ.le,hval,h₂ (some l)]
  exact hreg.inner hT hθ hM hr hsize (hin k hk) (hout y hy) hc hm
    (hσ'.mono hA.le (by linarith only [hε.2])) hσ

end LPP.Alternation
