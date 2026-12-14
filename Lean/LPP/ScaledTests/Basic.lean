module

public import LPP.BarrierLength.Net
public import LPP.NormalizedEquilibrium.Proposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Scaling the finite barrier tests, p. 168 -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal Classical

namespace LPP.ScaledTests
open Landscape ParabolicBox Evolution HeightChange TwoSided BarrierLength

variable {W P Q : ProbabilityMeasure Curve} {ν τ M : ProbabilityMeasure Landscape.Field}
    {δ ε r c u v t : ℝ} {l g : Curve}

def lo (δ : ℝ) := -r0 δ / rho δ ^ 2
def hi (δ : ℝ) := r0 δ / rho δ ^ 2
def size (δ : ℝ) := r0 δ / 2
def sites (δ : ℝ) := (net δ).image (fun x => x / rho δ ^ 2)

theorem star_eq (hr : 0 < rho δ) :
    rho δ ^ 2 * (lo δ - 4*size δ) = BarrierLength.star δ := by
  unfold lo size BarrierLength.star
  field_simp
  ring

theorem mem_interval (hr : 0 < rho δ) {x : ℝ} :
    x ∈ Icc (lo δ) (hi δ) ↔ rho δ^2*x ∈ J δ := by
  unfold lo hi J
  rw [mem_Icc,mem_Icc,div_le_iff₀ (by positivity),le_div_iff₀ (by positivity),mul_comm x]

theorem mem_sites (hr : 0 < rho δ) {x : ℝ} :
    x ∈ sites δ ↔ rho δ^2*x ∈ net δ := by
  rw [sites,Finset.mem_image]
  constructor
  · rintro ⟨y,hy,rfl⟩
    rwa [mul_div_cancel₀ _ (by positivity : rho δ^2 ≠ 0)]
  intro he
  exact ⟨_,he,by field_simp⟩

theorem sites_sub (hr : 0 < rho δ) (hn : (net δ : Set ℝ) ⊆ J δ) :
    ∀ x ∈ sites δ, x ∈ Icc (lo δ) (hi δ) :=
  fun _ hx => (mem_interval hr).mpr (hn ((mem_sites hr).mp hx))

theorem wide_of_mem {x : ℝ} (hx : x ∈ J δ) : x ∈ wide δ :=
  ⟨by linarith only [hx.1],by linarith only [hx.2]⟩

theorem gap (hr : 0 < rho δ) (ha : Apart δ l g) :
    ∀ x ∈ Icc (lo δ) (hi δ), 20*size δ ≤ zoom (rho δ) g x - zoom (rho δ) l x := by
  intro x hx
  have he := ha _ ((mem_interval hr).mp hx)
  change 20 * (r0 δ / 2) ≤ g _ / rho δ - l _ / rho δ
  rw [← sub_div,le_div_iff₀ hr]
  unfold eta at he
  linarith only [he]

theorem osc (hr : 0 < rho δ) (hl : coarse δ l)
    {x y : ℝ} (hx : x ∈ Icc (lo δ) (hi δ)) (hy : y ∈ Icc (lo δ) (hi δ))
    (hd : |x-y| ≤ 8*size δ) :
    |zoom (rho δ) l x - zoom (rho δ) l y| ≤ 2 * size δ := by
  have hs : |rho δ ^ 2*x - rho δ ^ 2*y| ≤ 4*r0 δ * rho δ^2 := by
    rw [← mul_sub,abs_mul,abs_of_nonneg (sq_nonneg _)]
    exact (mul_le_mul_of_nonneg_left hd (sq_nonneg _)).trans_eq (by unfold size; ring)
  have he := hl _ (wide_of_mem ((mem_interval hr).mp hx)) _
    (wide_of_mem ((mem_interval hr).mp hy)) hs
  change |l _ / rho δ - l _ / rho δ| ≤ _
  rw [← sub_div,abs_div,abs_of_pos hr,div_le_iff₀ hr]
  exact he.trans_eq (by unfold eta size; ring)

end LPP.ScaledTests
