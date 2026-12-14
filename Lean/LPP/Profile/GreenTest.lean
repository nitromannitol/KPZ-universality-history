module

public import LPP.Profile.GreenChain
import Mathlib.Tactic.Ring

/-!
# Green identities for finite tests and the linear test, pp. 54–55

The right side for a general test is a signed sum of pairs of ancestors.
For the linear test read at its right endpoint only the positive indicator
survives, including on the shifted triangle used in the lift estimate.
-/

@[expose] public section
noncomputable section
open MeasureTheory Filter Set Topology
open scoped NNReal Interval

namespace LPP.Profile

theorem double_integral_congr {F G : ℝ × ℝ → ℝ}
    (h : F =ᵐ[(volume : Measure ℝ).prod volume] G) (a b : ℝ) (c d : ℝ → ℝ) :
    (∫ u in a..b, ∫ v in c u..d u, F (u,v)) = ∫ u in a..b, ∫ v in c u..d u, G (u,v) := by
  apply intervalIntegral.integral_congr_ae
  filter_upwards [Measure.ae_ae_of_ae_prod h] with u hu _
  exact intervalIntegral.integral_congr_ae (hu.mono fun _ hv _ => hv)

theorem curl_linear {F J : ℝ × ℝ → ℝ} {z : ℝ × ℝ} (c : ℝ)
    (h₁ : DifferentiableAt ℝ (fun t => F (t,z.2)) z.1)
    (h₂ : DifferentiableAt ℝ (fun t => F (z.1,t)) z.2)
    (h₃ : DifferentiableAt ℝ (fun t => J (t,z.2)) z.1)
    (h₄ : DifferentiableAt ℝ (fun t => J (z.1,t)) z.2) :
    curl (fun t => F t - J t + c) J z = curl F J z := by
  have hdu : du (fun t => F t - J t + c) z = du F z - du J z :=
    ((h₁.hasDerivAt.fun_sub h₃.hasDerivAt).add_const c).deriv
  have hdv : dv (fun t => F t - J t + c) z = dv F z - dv J z :=
    ((h₂.hasDerivAt.fun_sub h₄.hasDerivAt).add_const c).deriv
  rw [curl,curl,hdu,hdv]
  ring

namespace TwoSite

variable {h : ℝ → ℝ → Row} {x : ℤ} (hh : TwoSite h x)
  (w : ℕ → Row) (s : ℕ) (i j : ℤ)
include hh

theorem offset (p q : ℝ) : TwoSite (fun u v => h (u+p) (v+q)) x := by
  intro u v k
  dsimp only
  rw [zero_add, zero_add, hh (u+p) (v+q), hh p q]
  split_ifs <;> ring

theorem linear_lipschitz (c : ℝ) :
    LipschitzWith 2 (fun z : ℝ × ℝ =>
      Qs w s (h z.1 z.2) i - Qs w s (h z.1 z.2) j + c) := by
  simpa [one_add_one_eq_two] using!
    (((hh.maxOutput w s i).lipschitz.sub (hh.maxOutput w s j).lipschitz).add
      (LipschitzWith.const c))

theorem ae_curl_linear (hij : i ≤ j) (c : ℝ)
    (μ ν : Measure ℝ) [SFinite ν] [NullSingletonClass μ] [NullSingletonClass ν] :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν,
      curl (fun y => Qs w s (h y.1 y.2) i - Qs w s (h y.1 y.2) j + c)
        (fun y => Qs w s (h y.1 y.2) j) z =
      (if ancestor w s (h z.1 z.2) i = x ∧ ancestor w s (h z.1 z.2) j = x+1 then 1 else 0) := by
  filter_upwards [hh.ae_curl_of_le w s μ ν, hh.ae_partials w s μ ν] with z hc hd
  exact (curl_linear (F := fun y => Qs w s (h y.1 y.2) i)
    (J := fun y => Qs w s (h y.1 y.2) j) (z := z) c
    (hd i).1.differentiableAt (hd i).2.differentiableAt
    (hd j).1.differentiableAt (hd j).2.differentiableAt).trans (hc i j hij)

/-- The lift error on one segment before dropping the lift at competing
sites or enlarging the triangle. -/
theorem replacement_linear (hij : i ≤ j) (c : ℝ) {p q a : ℝ} (hpq : p ≤ q) (ha : 0 ≤ a) :
    let F := fun z : ℝ × ℝ => Qs w s (h z.1 z.2) i - Qs w s (h z.1 z.2) j + c
    let J := fun z : ℝ × ℝ => Qs w s (h z.1 z.2) j
    replacementLine F J p q a - liftedLine F J p q a =
      ∫ α in max 0 (p+a-q)..a, ∫ β in (0:ℝ)..α,
        if ancestor w s (h (q+α) (q+β)) i = x ∧ ancestor w s (h (q+α) (q+β)) j = x+1
        then 1 else 0 := by
  intro F J
  rw [replacement_green (hh.linear_lipschitz w s i j c) (hh.maxOutput w s j) hpq ha]
  refine double_integral_congr (F := fun z => curl F J (q+z.1,q+z.2))
    (G := fun z => if ancestor w s (h (q+z.1) (q+z.2)) i = x ∧
      ancestor w s (h (q+z.1) (q+z.2)) j = x+1 then 1 else 0)
    ?_ _ _ (fun _ => 0) id
  filter_upwards [(hh.offset q q).ae_curl_linear w s i j hij c volume volume] with z hz
  rw [add_comm q, add_comm q, ← curl_translatePlane]
  exact hz

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {T : (ι → ℝ) → ℝ}
  {L : ℝ≥0}

theorem rectangle_test (indices : ι → ℤ) (ht : Differentiable ℝ T) (hl : LipschitzWith L T)
    {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) :
    let Q := fun z : ℝ × ℝ => fun k => Qs w s (h z.1 z.2) (indices k)
    let J := fun z : ℝ × ℝ => Qs w s (h z.1 z.2) j
    horizontalLine (T ∘ Q) J a b c + verticalLine (T ∘ Q) J c d b -
      horizontalLine (T ∘ Q) J a b d - verticalLine (T ∘ Q) J c d a =
      ∫ u in a..b, ∫ v in c..d, ∑ k, testPartial T k (Q (u,v)) *
        ((if ancestor w s (h u v) (indices k) = x ∧ ancestor w s (h u v) j = x+1 then 1 else 0)
        - (if ancestor w s (h u v) j = x ∧ ancestor w s (h u v) (indices k) = x+1 then 1 else 0)) := by
  intro Q J
  refine (green_rectangle (F := T ∘ Q) (hh.test_lipschitz w s indices hl)
    (hh.maxOutput w s j) hab hcd).trans ?_
  exact double_integral_congr (F := curl (T ∘ Q) J)
    (G := fun z => ∑ k, testPartial T k (Q z) *
      ((if ancestor w s (h z.1 z.2) (indices k) = x ∧
        ancestor w s (h z.1 z.2) j = x+1 then 1 else 0)
      - (if ancestor w s (h z.1 z.2) j = x ∧
        ancestor w s (h z.1 z.2) (indices k) = x+1 then 1 else 0)))
    ((hh.ae_curl_test w s indices volume volume ht).mono fun _ hz => hz j)
    a b (fun _ => c) (fun _ => d)

end TwoSite
end LPP.Profile
