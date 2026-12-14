module

public import LPP.Record.Cancellation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Finite Bessel inequality for tube tests, pp. 81–82 -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.Record

variable {Ω ι : Type*} [MeasurableSpace Ω] {P : Measure Ω}

private theorem residual_sq {X Y : Ω → ℝ} (hx : MemLp X 2 P) (hy : MemLp Y 2 P)
    (hb : (∫ ω, Y ω ^ 2 ∂P) ≤ 1) {a : ℝ} (ha : a = ∫ ω, X ω * Y ω ∂P) :
    a ^ 2 + (∫ ω, (X ω - a * Y ω)^2 ∂P) ≤ ∫ ω, X ω ^ 2 ∂P := by
  have he (ω) : (X ω - a * Y ω)^2 =
      X ω ^ 2 - (2*a) * (X ω * Y ω) + a ^ 2 * Y ω ^ 2 := by ring
  simp only [he]
  have hi : Integrable (fun ω => X ω * Y ω) P := hx.integrable_mul hy
  have hs : Integrable (fun ω => X ω ^ 2 - 2*a * (X ω * Y ω)) P :=
    hx.integrable_sq.sub (hi.const_mul _)
  rw [integral_add hs (hy.integrable_sq.const_mul _),
    integral_sub hx.integrable_sq (hi.const_mul (2*a)),
    integral_const_mul,integral_const_mul]
  linarith only [mul_le_mul_of_nonneg_left hb (sq_nonneg a),congrArg (a * ·) ha]

/-- Orthogonal variables need not have strictly positive norm. We only
require each of their second moments to be at most one. -/
theorem finite_bessel (S : Finset ι) {X : Ω → ℝ} (hx : MemLp X 2 P)
    (Z : ι → Ω → ℝ) (hz : ∀ i ∈ S, MemLp (Z i) 2 P ∧ (∫ ω, Z i ω ^ 2 ∂P) ≤ 1)
    (ho : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → (∫ ω, Z i ω * Z j ω ∂P) = 0) :
    (∑ i ∈ S, (∫ ω, X ω * Z i ω ∂P)^2) ≤ ∫ ω, X ω ^ 2 ∂P := by
  classical
  induction S using Finset.induction_on generalizing X with
  | empty =>
    rw [Finset.sum_empty]
    exact integral_nonneg fun _ => sq_nonneg _
  | @insert i S hi ih =>
    let a := ∫ ω, X ω * Z i ω ∂P
    let Y := fun ω => X ω - a * Z i ω
    obtain ⟨hzi,hb⟩ := hz i (Finset.mem_insert_self ..)
    have hy : MemLp Y 2 P := hx.sub (hzi.const_mul a)
    have hs := Finset.subset_insert i S
    have hr := ih hy (fun j hj => hz j (hs hj))
      (fun j hj k hk => ho j (hs hj) k (hs hk))
    have he (j) (hj : j ∈ S) :
        (∫ ω, X ω * Z j ω ∂P)^2 = (∫ ω, Y ω * Z j ω ∂P)^2 := by
      have hzj := (hz j (hs hj)).1
      have hn : i ≠ j := by rintro rfl; contradiction
      simp only [Y,sub_mul,mul_assoc]
      have hjx : Integrable (fun ω => X ω * Z j ω) P := hx.integrable_mul hzj
      have hji : Integrable (fun ω => Z i ω * Z j ω) P := hzi.integrable_mul hzj
      rw [integral_sub hjx (hji.const_mul a),
        integral_const_mul,ho i (Finset.mem_insert_self ..) j (hs hj) hn,mul_zero,sub_zero]
    rw [Finset.sum_insert hi,Finset.sum_congr rfl he]
    exact (add_le_add le_rfl hr).trans (residual_sq hx hzi hb rfl)

theorem sum_sq_le_count (S : Finset ι) (f : ι → ℝ) :
    (∑ i ∈ S, f i)^2 ≤ (S.card : ℝ) * ∑ i ∈ S, (f i)^2 := by
  simpa using Finset.sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) f

end LPP.Record
