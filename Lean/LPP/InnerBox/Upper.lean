module

public import LPP.InnerBox.Beta
import Mathlib.Tactic.Linarith

/-! # Upper bound relative to the same β for all exterior endpoints -/

@[expose] public section
noncomputable section
open MeasureTheory Set

namespace LPP.InnerBox.Frame
open BlockDensity BoundaryData ReportGrid
open Walk (Trace vertex Valid energy)

variable {f : Frame} {μ : Measure ℝ} {o : Option Site} {ξ ω : ArrayEnv}
    {π : Trace} {s t : ℤ} {z : Site}

private theorem lateral_of_near (hx : |f.X z| ≤ f.R) (hy : f.R ≤ |f.X z|+1) :
    f.lateral z := by
  have hR := (abs_nonneg _).trans hx
  rcases le_total 0 (f.X z) with h|h
  · rw [abs_of_nonneg h] at hx hy
    exact ⟨f.R,abs_of_nonneg hR,abs_le.mpr (by constructor <;> linarith only [hx,hy])⟩
  rw [abs_of_nonpos h] at hx hy
  exact ⟨-f.R,by rw [abs_neg,abs_of_nonneg hR],
    abs_le.mpr (by constructor <;> linarith only [hx,hy])⟩

theorem Good.contacts (hg : f.Good) (hv : Valid o s t π)
    (hs : vertex π s ∉ f.large) (ht : vertex π t ∉ f.large)
    (hh : ∃ i ∈ Icc s t, vertex π i ∈ f.large) :
    ∃ a b : ℤ, s ≤ a ∧ a ≤ b ∧ b ≤ t ∧ f.entry (vertex π a) ∧ f.exit (vertex π b) ∧
      (∀ i ∈ Ioc s a, vertex π i ∉ f.small) ∧ (∀ i ∈ Ioc b t, vertex π i ∉ f.small) := by
  classical
  let S := (Finset.Icc s t).filter fun i => vertex π i ∈ f.large
  have he (i : ℤ) : i ∈ S ↔ i ∈ Icc s t ∧ vertex π i ∈ f.large := by
    simp only [S,Finset.mem_filter,Finset.mem_Icc,mem_Icc]
  obtain ⟨i,hi,h⟩ := hh
  have hn : S.Nonempty := ⟨_,(he i).mpr ⟨hi,h⟩⟩
  let a := S.min' hn
  let b := S.max' hn
  obtain ⟨⟨hsa,hat⟩,ha⟩ := (he a).mp (S.min'_mem hn)
  obtain ⟨⟨hsb,hbt⟩,hb⟩ := (he b).mp (S.max'_mem hn)
  have h₁ : s < a := hsa.lt_of_ne (fun e => hs (e.symm ▸ ha))
  have h₂ : b < t := hbt.lt_of_ne (fun e => ht (e ▸ hb))
  have h₃ (j : ℤ) (hj : s ≤ j) (hj' : j < a) : vertex π j ∉ f.large :=
    fun h => hj'.not_ge (S.min'_le j ((he j).mpr ⟨⟨hj,hj'.le.trans hat⟩,h⟩))
  have h₄ (j : ℤ) (hj : b < j) (hj' : j ≤ t) : vertex π j ∉ f.large :=
    fun h => hj.not_ge (S.le_max' j ((he j).mpr ⟨⟨hsb.trans hj.le,hj'⟩,h⟩))
  have h₅ : f.entry (vertex π a) := by
    refine ⟨ha.1,ha.2.trans (by linarith),or_iff_not_imp_left.mpr ?_⟩
    intro hn
    have h := ha.1
    rw [Walk.layer_vertex,mem_Icc] at h
    rw [Walk.layer_vertex] at hn
    have h' : f.R < |f.X (vertex π (a-1))| :=
      lt_of_not_ge fun h' => h₃ (a-1) (by omega) (by omega)
        ⟨by rw [Walk.layer_vertex,mem_Icc]; omega,h'⟩
    apply lateral_of_near ha.2
    have hx := hg.step hv (show a ∈ Ioc s t from ⟨h₁,hat⟩)
    rw [abs_sub_comm] at hx
    linarith only [h',(abs_sub_abs_le_abs_sub ..).trans hx]
  have h₆ : f.exit (vertex π b) := by
    refine ⟨hb.1,hb.2.trans (by linarith),or_iff_not_imp_left.mpr ?_⟩
    intro hn
    have h := hb.1
    rw [Walk.layer_vertex,mem_Icc] at h
    rw [Walk.layer_vertex] at hn
    have h' : f.R < |f.X (vertex π (b+1))| :=
      lt_of_not_ge fun h' => h₄ (b+1) (by omega) (by omega)
        ⟨by rw [Walk.layer_vertex,mem_Icc]; omega,h'⟩
    apply lateral_of_near hb.2
    have hx := hg.step hv (show b+1 ∈ Ioc s t from ⟨by omega,by omega⟩)
    rw [add_sub_cancel_right] at hx
    linarith only [h',(abs_sub_abs_le_abs_sub ..).trans hx]
  refine ⟨a,b,hsa,S.min'_le b (S.max'_mem hn),hbt,h₅,h₆,?_,?_⟩
  · intro j hj
    rcases hj.2.eq_or_lt with h'|h'
    · rw [h']
      exact hg.entry_small h₅
    exact fun h => h₃ j hj.1.le h' (hg.small_large h)
  exact fun j hj h => h₄ j hj.1 hj.2 (hg.small_large h)

theorem Completion.away (hc : f.Completion μ o ξ) (hf : f.Filling ξ ω)
    (hv : Valid o s t π) (hl : f.l ≤ s) (hst : s ≤ t) (hr : t ≤ f.r)
    (he : ∀ i ∈ Ioc s t, vertex π i ∉ f.small) :
    f.score μ o ω s t π ≤ f.C₁ - f.b₀* |f.X (vertex π s)-f.X (vertex π t)| +
        f.γ* |f.X (vertex π s)| := by
  rw [← hf.eq hl hr he]
  exact hc.main.upper _ _ hl hst hr π hv s (left_mem_Icc.mpr hst) t (right_mem_Icc.mpr hst)

theorem Completion.upper (hc : f.Completion μ o ξ) (hg : f.Good)
    (ho : Candidate f.g f.c o) (hf : f.Filling ξ ω)
    (hv : Valid o s t π) (hl : f.l ≤ s) (hst : s ≤ t) (hr : t ≤ f.r)
    (hs : vertex π s ∉ f.large) (ht : vertex π t ∉ f.large) :
    f.score μ o ω s t π ≤ f.beta μ o ω + f.C₂ -
      f.b₀* |f.X (vertex π s)-f.X (vertex π t)| + f.γ* |f.X (vertex π s)| := by
  by_cases hh : ∃ i ∈ Icc s t, vertex π i ∈ f.large
  · obtain ⟨a,b,ha,hab,hb,hx,hy,h₁,h₂⟩ := hg.contacts hv hs ht hh
    have hu := hc.away hf (hv.sub le_rfl (hab.trans hb)) hl ha ((hab.trans hb).trans hr) h₁
    have hm := hc.le_beta hg ho hf (hv.sub ha hb) hab hx hy
    have hw := hc.away hf (hv.sub (ha.trans hab) le_rfl) (hl.trans (ha.trans hab)) hb hr h₂
    have hd : |f.X (vertex π s)-f.X (vertex π t)| ≤
        |f.X (vertex π s)-f.X (vertex π a)| + (2*(f.R+1)+|f.X (vertex π b)-f.X (vertex π t)|) := by
      refine (abs_sub_le _ (f.X (vertex π a)) _).trans (add_le_add le_rfl ?_)
      refine (abs_sub_le _ (f.X (vertex π b)) _).trans (add_le_add ?_ le_rfl)
      exact (abs_sub ..).trans (by linarith only [hx.2.1,hy.2.1])
    unfold score at hu hm hw ⊢
    rw [Walk.energy_add _ _ _ _ _ _ π ha (hab.trans hb),
      Walk.energy_add _ _ _ _ _ _ π hab hb]
    unfold C₂
    linarith only [hu,hm,hw,mul_le_mul_of_nonneg_left hd hg.rate.le,
      mul_le_mul_of_nonneg_left hy.2.1 hg.tilt.1]
  have hu := hc.away hf hv hl hst hr (fun i hi h =>
    hh ⟨i,⟨hi.1.le,hi.2⟩,hg.small_large h⟩)
  have he : 0 ≤ (f.γ+2*f.b₀)*(f.R+1) := by
    have := hg.tilt.1
    have := hg.rate
    have := hg.pos
    positivity
  unfold C₂
  linarith only [hu,he,hg.center,hg.beta_nonneg μ o ω]

end LPP.InnerBox.Frame

