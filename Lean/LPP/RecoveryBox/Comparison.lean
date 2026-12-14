module

public import LPP.RecoveryBox.Power
public import LPP.Profile.LawUnique
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Uniform comparison on all pinned window tests, (11.1) -/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter
open scoped Topology ENNReal
namespace LPP.RecoveryBox
open BlockDensity ReportGrid Priced Layer Stationary Profile ReportMarks
open scoped Classical


open ReportAges Reports ReportLaw InitialRatio
variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {ν : ProbabilityMeasure State}
    {g : Grid} {c : Cell} {t₀ t : ℤ} {D : Set Site} {z : Data} {σ : State}
    {K b v : ℝ} {n : ℕ}

open RecoveryShift (shift invariant)
open RecoveryError (Ustar)
open SeparationLaw (Sample observed displaced)
open ReportRatio (q δ)
open Shape (simplex)

variable {j l : ℤ} {k : ℕ} {B C M L Q : ℝ} {φ : Row → ℝ} {r : Realization μ v}

open Shape Landscape

variable {R ρ : ℝ}

/-- The translated estimate in the form used in the proof of (11.4). -/
def Compares (μ : Measure ℝ) [IsProbabilityMeasure μ] (ν : ProbabilityMeasure State)
    (d ρ C : ℝ) (n : ℕ) : Prop :=
  ∀ i j : ℤ, |i| ≤ (n:ℤ) → |j| ≤ (n:ℤ) → i < j →
    ∀ (T : Row → ℝ) (S L : ℝ), WindowTest n T S L →
      |signedD μ ν i j T - δ μ d * (∫ σ, T (H 0 σ) ∂(ν : Measure State))| ≤
        C * ((((j-i:ℤ):ℝ)^(-ρ))*S + (n:ℝ)^(-(7/16:ℝ))*L)

theorem compact (hμ : ConditionB μ) (hR : 0 ≤ R) :
    ∃ ρ C : ℝ, ρ ∈ Ioo (0:ℝ) (1/4) ∧ 0 < C ∧
      ∀ {v} (r : Realization μ v), |deriv (simplex μ) v| ≤ R →
        ∀ n : ℕ, 1 ≤ n → Compares μ r.ν (deriv (simplex μ) v) ρ C n := by
  obtain ⟨V,hV,hf⟩ := uniform_realizations hμ hR
  have hl := (strictMono_label hμ).monotone
  obtain ⟨K,b,ρ,Q,C,n₀,hK,_,hρ,hQ,hC,hn₀,hm⟩ :=
    initial hμ (mean_lt_label hμ _) (hl (neg_le_self hR)) hV
  obtain ⟨B,hB,he⟩ := RecoveryError.profile_error hμ hV hR (show 1 ≤ K by linarith) hQ.le
  let A := 2*C+96*B+48*Q+2*Q*(n₀:ℝ)^ρ
  have hA : 0 < A := by unfold A; positivity
  have hs : 0 ≤ 2*Q*(n₀:ℝ)^ρ := by positivity
  refine ⟨ρ,A,hρ,hA,?_⟩
  intro v s hd n hn
  obtain ⟨r,hr,_,hV'⟩ := hf s (by rw [s.slope_eq]; exact hd)
  rw [← hr]
  have hd' : |Shape.slope μ r.p| ≤ R := by rwa [r.slope_eq]
  have hp : r.p ∈ Icc (label μ (-R)) (label μ R) := by
    have hx := hl (abs_le.mp hd').1
    have hy := hl (abs_le.mp hd').2
    rw [label_slope hμ r.label_gt] at hx hy
    exact ⟨hx,hy⟩
  obtain ⟨hδ,hq,ht⟩ := hm r hp hV'.le
  intro j l hj hll hjl φ M L h
  let k := (l-j).toNat
  have hk : 1 ≤ k := by unfold k; omega
  have hk' : k ≤ 2*n := by
    have h₁ := (abs_le.mp hj).1
    have h₂ := (abs_le.mp hll).2
    unfold k
    omega
  have hdif : ((l-j:ℤ):ℝ) = k := by exact_mod_cast (Int.toNat_of_nonneg (sub_nonneg.mpr hjl.le)).symm
  have hM := h.positive
  have hL := h.slope
  have h₁ : 0 ≤ (k:ℝ)^(-ρ)*M := by positivity
  have h₂ : 0 ≤ (n:ℝ)^(-(7/16:ℝ))*L := by positivity
  rw [signedD,RecoveryShift.displaced_shift_of_le hμ r hjl.le h.measurable h.invariant,hdif,mul_add]
  rcases le_total n₀ k with hk₀|hk₀
  · obtain ⟨g,hg⟩ := ht k hk₀
    obtain ⟨hi,hu,_⟩ := he r hV'.le hd' hg.valid hg.time (hn₀.trans hk₀) hk' (hq k hk)
    refine (h.full hμ hg hj (hq k hk) hδ hi hu).trans (add_le_add ?_ ?_)
    · exact mul_le_mul_of_nonneg_right (by unfold A; linarith only [hs,hB,hQ]) h₁
    exact (window_power hn hk' hg.short hB.le hQ.le hL).trans
      (mul_le_mul_of_nonneg_right (by unfold A; linarith only [hs,hC]) h₂)
  refine (h.short hμ (hq k hk) hδ j).trans ((short_power hk hk₀ hρ.1 hQ.le hM).trans ?_)
  exact le_add_of_le_of_nonneg
    (mul_le_mul_of_nonneg_right (by unfold A; linarith only [hC,hB,hQ]) h₁)
    (mul_nonneg hA.le h₂)

end LPP.RecoveryBox
