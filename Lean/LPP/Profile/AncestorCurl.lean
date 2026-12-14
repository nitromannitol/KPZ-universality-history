module

public import LPP.Profile.AncestorDeriv

/-!
# The signed determinant of two outputs, (4.10)

Each determinant is the difference of two indicators. The reversed order
is excluded by monotonicity of the selected ancestors. The almost-everywhere
statement is simultaneous in both output indices.
-/

@[expose] public section
noncomputable section
open MeasureTheory

namespace LPP.Profile

private theorem indicator_product (a b x : ℤ) :
    (if a = x then (1 : ℝ) else 0) * (if b = x+1 then 1 else 0) =
    (if a = x ∧ b = x+1 then 1 else 0) := by
  by_cases ha : a = x <;> simp [ha]

namespace TwoSite

variable {h : ℝ → ℝ → Row} {x : ℤ} (hh : TwoSite h x)
  (w : ℕ → Row) (s : ℕ) (μ ν : Measure ℝ) [SFinite ν]
  [NullSingletonClass μ] [NullSingletonClass ν]

include hh

theorem ae_curl :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, ∀ i j : ℤ,
      curl (fun y => Qs w s (h y.1 y.2) i) (fun y => Qs w s (h y.1 y.2) j) z =
        (if ancestor w s (h z.1 z.2) i = x ∧ ancestor w s (h z.1 z.2) j = x+1 then 1 else 0) -
        (if ancestor w s (h z.1 z.2) j = x ∧ ancestor w s (h z.1 z.2) i = x+1 then 1 else 0) := by
  filter_upwards [hh.ae_partials w s μ ν] with z hz
  intro i j
  unfold curl du dv
  dsimp only
  rw [(hz i).1.deriv, (hz i).2.deriv, (hz j).1.deriv, (hz j).2.deriv,
    indicator_product, mul_comm, indicator_product]

theorem ae_curl_of_le :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, ∀ i j : ℤ, i ≤ j →
      curl (fun y => Qs w s (h y.1 y.2) i) (fun y => Qs w s (h y.1 y.2) j) z =
        (if ancestor w s (h z.1 z.2) i = x ∧ ancestor w s (h z.1 z.2) j = x+1 then 1 else 0) := by
  filter_upwards [hh.ae_curl w s μ ν] with z hz
  intro i j hij
  have hm := ancestor_mono w s (h z.1 z.2) hij
  have hn : ¬(ancestor w s (h z.1 z.2) j = x ∧ ancestor w s (h z.1 z.2) i = x+1) := by omega
  rw [hz i j,ite_eq_right hn,sub_zero]

theorem ae_curl_of_ge :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, ∀ i j : ℤ, j ≤ i →
      curl (fun y => Qs w s (h y.1 y.2) i) (fun y => Qs w s (h y.1 y.2) j) z =
        -(if ancestor w s (h z.1 z.2) j = x ∧ ancestor w s (h z.1 z.2) i = x+1 then 1 else 0) := by
  filter_upwards [hh.ae_curl w s μ ν] with z hz
  intro i j hji
  have hm := ancestor_mono w s (h z.1 z.2) hji
  have hn : ¬(ancestor w s (h z.1 z.2) i = x ∧ ancestor w s (h z.1 z.2) j = x+1) := by omega
  rw [hz i j,ite_eq_right hn,zero_sub]

end TwoSite
end LPP.Profile
