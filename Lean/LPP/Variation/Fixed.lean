module

public import LPP.Variation.Step
public import LPP.Variation.Markov
public import LPP.Variation.Entropy
public import LPP.Deficit.ListEnd
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # A fixed list of recorded jumps, p. 101 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Variation
open Layer Deficit Record BlockDensity

def fixed (T H : ℤ) (M : ℕ) (d q A v c W u B : ℝ) (k : Fin (M+1) → ℤ) :
    Set ArrayEnv :=
  {ω | ∃ a z : Site, ∃ π : Path a z, layer a = 0 ∧ layer z = T ∧
    |x v c W a| ≤ B ∧ -B*A ≤ π.centeredArrival ω d q ∧ b M H v c W u π = k}

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {T H : ℤ} {M w : ℕ}
    {d q A v c F W B K e C : ℝ}

private theorem end_moment (he : 0 < e) (hC : 0 < C) (hw : 0 < w)
    (h₂ : T ≤ (M:ℤ)*H+H)
    (ht : ∀ (s : ℤ) (c₀ z : ℝ), 0 ≤ z →
      (iid μ).real (layerAlarm s H v c₀ w d q F e z) ≤ C*Real.exp (-e*z))
    (c : ℝ) (k : Fin (M+1) → ℤ) :
    let X := endClip 0 T H M d q F (bins H v c w k)
    Integrable (fun ω => Real.exp (e/2*X ω)) (iid μ) ∧
      (∫ ω, Real.exp (e/2*X ω) ∂iid μ) ≤ Real.exp C := by
  have hi (i : ℤ) (hh : i ∈ bins H v c w k M) :
      |(i:ℝ)-(v*cutTime 0 H M+c+(w:ℝ)*idx k M)| ≤ w := mem_bin.mp hh
  obtain ⟨h,h'⟩ := exp_endClip (s:=0) he hC (half_pos he) (half_lt_self he) h₂ hw hi ht
  rw [show e-e/2 = e/2 by ring,mul_div_cancel_right₀ _ (half_pos he).ne'] at h'
  exact ⟨h,h'.trans ((add_comm 1 C).le.trans (Real.add_one_le_exp C))⟩

/-- Pay for the initial index by using the initial window and the
scale ratio. The ensuing exponential bound is summable over all lists. -/
theorem fixed_bound (he : 0 < e) (hC : 0 < C) (hB : 1 ≤ B)
    (hH : 0 < H) (hw : 0 < w) (hF : 0 < F)
    (hm : 0 < M) (h₁ : (M:ℤ)*H ≤ T) (h₂ : T ≤ (M:ℤ)*H+H)
    (hW : 0 < W) (hA : A/F ≤ K*M) (hu : W/w ≤ K*M)
    (ht : ∀ (s : ℤ) (c₀ z : ℝ), 0 ≤ z →
      (iid μ).real (layerAlarm s H v c₀ w d q F e z) ≤ C*Real.exp (-e*z))
    (c : ℝ) (k : Fin (M+1) → ℤ) :
    let a := e/2*e
    let L := e/2*B*K + 2*C + 2*a + a*(K*B+1)
    (iid μ).real (fixed T H M d q A v c W w B k) ≤ Real.exp (L*M - a*cost k) := by
  intro a L
  have hw' : 0 < (w:ℝ) := Nat.cast_pos.mpr hw
  have hb := zero_lt_one.trans_le hB

  rcases (fixed T H M d q A v c W w B k).eq_empty_or_nonempty with hempty|hn
  · rw [hempty,measureReal_empty]
    exact (Real.exp_pos _).le
  have hi : |(k 0:ℝ)| ≤ (K*B+1)*M := by
    obtain ⟨ω,x,z,π,hx,_,hy,_,hk⟩ := hn
    rw [← hk]
    exact initial_bin hW hw' hm hu hx hy
  have hs : fixed T H M d q A v c W w B k ⊆ listHit 0 T H M d q (B*A) (bins H v c w k) := by
    rintro ω ⟨x,z,π,hx,hz,_,hω,hk⟩
    rw [← hk]
    exact hit_bins hW hw' hx hz hω
  have he' := weighted_markov (s:=0) (Z:=B*A) (a₀:=e*variation k)
    (L:=fun n => C+2*a-a*jump k n) hH hF h₁ h₂ (half_pos he)
    (fun _ hn => step_moment he hC hw ht c k hn) (end_moment he hC hw h₂ ht c k)
  refine (measureReal_mono hs (measure_ne_top _ _)).trans (he'.trans (Real.exp_le_exp.mpr ?_))
  rw [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_range,nsmul_eq_mul,
    ← Finset.mul_sum,jump_sum,mul_div_assoc,cost]
  have hm' : (1:ℝ) ≤ M := by exact_mod_cast hm
  have ha : 0 ≤ a := by unfold a; positivity
  unfold L
  linarith only [mul_le_mul_of_nonneg_left hi ha,
    mul_le_mul_of_nonneg_left hA (by positivity : 0 ≤ e/2*B),mul_le_mul_of_nonneg_left hm' hC.le]

end LPP.Variation
