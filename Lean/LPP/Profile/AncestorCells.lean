module

public import LPP.Profile.AncestorAffine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Interiors of the two-coordinate cells, p. 54

Outside the finite family of lines on which two different affine pieces
agree, the leftmost maximizing index is locally constant. Identical pieces
need no exception. The result holds for any pair of atomless input laws.
-/

@[expose] public section
noncomputable section
open MeasureTheory Set Filter Topology

namespace LPP.Profile

variable (μ ν : Measure ℝ) [SFinite ν] [NullSingletonClass μ] [NullSingletonClass ν]

private theorem ae_line (a b c : ℝ) :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, a + b*z.1 + c*z.2 = 0 → a = 0 ∧ b = 0 ∧ c = 0 := by
  by_cases hc : c = 0
  · by_cases hb : b = 0
    · exact Eventually.of_forall fun z h => ⟨by simpa [hb,hc] using h,hb,hc⟩
    · filter_upwards [(Measure.quasiMeasurePreserving_fst (ν := ν)).ae (μ.ae_ne (-a / b))] with z hz
      intro he
      refine False.elim (hz ((eq_div_iff hb).mpr ?_))
      rw [hc] at he
      linarith
  · have hm : MeasurableSet {z : ℝ × ℝ | a + b*z.1 + c*z.2 ≠ 0} :=
      (measurableSet_eq_fun (by fun_prop : Measurable
        (fun z : ℝ × ℝ => a + b*z.1 + c*z.2)) measurable_const).compl
    have ha : ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, a + b*z.1 + c*z.2 ≠ 0 := by
      apply (Measure.ae_prod_iff_ae_ae hm).mpr
      refine Eventually.of_forall fun u => ?_
      filter_upwards [ν.ae_ne (-(a+b*u) / c)] with v hv
      intro he
      apply hv
      apply (eq_div_iff hc).mpr
      linarith
    exact ha.mono fun _ hz he => False.elim (hz he)

variable {h : ℝ → ℝ → Row} {x : ℤ}

theorem continuous_routePlane (w : ℕ → Row) (s : ℕ) (h : ℝ → ℝ → Row) (x i k : ℤ) :
    Continuous (fun z : ℝ × ℝ => routePlane w s h x i k z.1 z.2) := by
  unfold routePlane
  split_ifs <;> fun_prop

private theorem ae_routePlane (w : ℕ → Row) (s : ℕ) (h : ℝ → ℝ → Row) (x i k l : ℤ) :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, routePlane w s h x i k z.1 z.2 = routePlane w s h x i l z.1 z.2 →
      ∀ u v, routePlane w s h x i k u v = routePlane w s h x i l u v := by
  let a := routeWeight w s i k + h 0 0 k - (routeWeight w s i l + h 0 0 l)
  let b : ℝ := (if k = x then 1 else 0) - (if l = x then 1 else 0)
  let c : ℝ := (if k = x+1 then 1 else 0) - (if l = x+1 then 1 else 0)
  have he (u v : ℝ) : routePlane w s h x i k u v - routePlane w s h x i l u v =
      a + b*u + c*v := by
    simp only [a,b,c,routePlane,sub_mul,ite_mul,one_mul,zero_mul]
    ring
  filter_upwards [ae_line μ ν a b c] with z hz
  intro hkl u v
  obtain ⟨ha,hb,hc⟩ := hz (by rw [← he,hkl,sub_self])
  rw [← sub_eq_zero,he,ha,hb,hc]
  simp

/-- Almost everywhere all the output ancestors are locally constant.
The neighborhood may depend on the output index. -/
theorem TwoSite.ae_ancestor_locally_constant (hh : TwoSite h x) (w : ℕ → Row) (s : ℕ) :
    ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, ∀ i : ℤ, ∀ᶠ y : ℝ × ℝ in 𝓝 z,
      ancestor w s (h y.1 y.2) i = ancestor w s (h z.1 z.2) i := by
  refine ae_all_iff.mpr fun i => ?_
  have he : ∀ᵐ z : ℝ × ℝ ∂μ.prod ν, ∀ k l : ℤ,
      routePlane w s h x i k z.1 z.2 = routePlane w s h x i l z.1 z.2 →
      ∀ u v, routePlane w s h x i k u v = routePlane w s h x i l u v :=
    ae_all_iff.mpr fun k => ae_all_iff.mpr fun l => ae_routePlane μ ν w s h x i k l
  filter_upwards [he] with z hz
  let k := ancestor w s (h z.1 z.2) i
  obtain ⟨hk,hmax,hstrict⟩ := (hh.ancestor_eq_iff w s i z.1 z.2 k).mp rfl
  have ha : ∀ᶠ y : ℝ × ℝ in 𝓝 z, ∀ l ∈ Icc (i-s) i,
      routePlane w s h x i l y.1 y.2 ≤ routePlane w s h x i k y.1 y.2 ∧
      (l < k → routePlane w s h x i l y.1 y.2 < routePlane w s h x i k y.1 y.2) := by
    refine (finite_Icc _ _).eventually_all.mpr fun l hl => ?_
    rcases (hmax l hl).eq_or_lt with hle | hlt
    · exact Eventually.of_forall fun y =>
        ⟨(hz l k hle y.1 y.2).le,fun hlt => False.elim ((hstrict l hl hlt).ne hle)⟩
    · have ho := isOpen_lt (continuous_routePlane w s h x i l) (continuous_routePlane w s h x i k)
      exact (ho.eventually_mem hlt).mono fun _ hy => ⟨le_of_lt hy,fun _ => hy⟩
  filter_upwards [ha] with y hy
  exact (hh.ancestor_eq_iff w s i y.1 y.2 k).mpr
    ⟨hk,fun l hl => (hy l hl).1,fun l hl => (hy l hl).2⟩

end LPP.Profile
