module

public import LPP.Burke.Stationary
public import LPP.Burke.Variational
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Grid increments and the centered output profile in the exponential model -/

@[expose] public section
noncomputable section
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace LPP.Burke

variable {p : ℝ}

open Profile TightGrid Landscape

variable {n : ℕ} {h : ℝ}

abbrev Space := Seeds × (Site → ℝ)

theorem profile_pin (n : ℕ) (f : Row) :
    ProfileMeasure.add (profile n f) (-(profile n f 0)) = profile n (pin f) := by
  ext x
  have he : profile n f 0 = f 0 / scale n 2 := by
    change blend (space n 1*0) f / scale n 2 = _
    rw [mul_zero,← Int.cast_zero (R:=ℝ),blend_int]
  change blend (space n 1*x) f / scale n 2 + (-(profile n f 0)) =
    blend (space n 1*x) (pin f) / scale n 2
  rw [he]
  unfold blend pin
  ring

theorem recentered (n : ℕ) (h : ℝ) (hp : p ∈ Ioo (0:ℝ) 1) :
    IdentDistrib (fun z : Space => ProfileMeasure.add
        (V n h p z.1 z.2) (-(V n h p z.1 z.2 0)))
      (H n p) (sample : Measure Space) (noise.prod noise) := by
  have hv : Measurable (fun z : Space =>
      pin (centered ⌊(n:ℝ)*h/2⌋₊ (input p z.1) (layers z.2))) :=
    measurable_pin.comp (measurable_centered ((measurable_input p).comp measurable_fst)
      (measurable_layers.comp measurable_snd) _)
  have he : IdentDistrib (fun z : Space =>
        pin (centered ⌊(n:ℝ)*h/2⌋₊ (input p z.1) (layers z.2)))
      (input p) (sample : Measure Space) (noise.prod noise) :=
    ⟨hv.aemeasurable,(measurable_input p).aemeasurable,pinned_output hp _⟩
  simp_rw [V,profile_pin]
  exact he.comp (measurable_profile n)

theorem H_inc (hp : p ∈ Ioo (0:ℝ) 1) :
    MeasurePreserving (fun z => inc (input p z)) (noise.prod noise) (steps hp) := by
  simp_rw [input,inc_walk]
  exact unitSteps_preserving hp

theorem scaled_grid_steps (hn : 0 < n) (f : Row) :
    (fun i : ℤ => profile n f (i / space n 1) -
        profile n f (((i-1:ℤ):ℝ) / space n 1)) =
      fun i => inc f i / scale n 2 := by
  funext i
  rw [profile_grid hn,profile_grid hn,inc,sub_div]

theorem H_steps (hn : 0 < n) (hp : p ∈ Ioo (0:ℝ) 1) :
    (noise.prod noise).map (fun z : Seeds => fun i : ℤ => H n p z (i / space n 1) -
        H n p z (((i-1:ℤ):ℝ) / space n 1)) =
      (steps hp).map (fun x i => x i / scale n 2) := by
  unfold H
  simp_rw [profile_grid hn,← sub_div]
  rw [← (H_inc hp).map_eq,Measure.map_map (by fun_prop) (H_inc hp).measurable]
  rfl

theorem V_steps (hn : 0 < n) (h : ℝ) (hp : p ∈ Ioo (0:ℝ) 1) :
    (sample : Measure Space).map (fun z => fun i : ℤ => V n h p z.1 z.2 (i / space n 1) -
        V n h p z.1 z.2 (((i-1:ℤ):ℝ) / space n 1)) =
      (steps hp).map (fun x i => x i / scale n 2) := by
  unfold V
  simp_rw [profile_grid hn,← sub_div]
  have ho := output_increments hp ⌊(n:ℝ)*h/2⌋₊
  rw [← ho.map_eq,Measure.map_map (by fun_prop) ho.measurable]
  rfl

theorem walk_shifted (j : ℤ) (f : Row) :
    walk (reindex j (inc f)) = fun i => f (i+j)-f j := by
  have he : reindex j (inc f) = inc (reindex j f) := by
    ext i
    simp [inc,reindex,show i-1+j = i+j-1 by omega]
  rw [he,← pin_increments]
  ext i
  simp [pin,reindex]

private theorem shifted {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {f : Ω → Row} (hp : p ∈ Ioo (0:ℝ) 1)
    (hi : MeasurePreserving (fun z => inc (f z)) P (steps hp)) (j : ℤ) :
    IdentDistrib (fun z i => f z (i+j)-f z j) (input p) P (noise.prod noise) := by
  have := difference_probability hp
  have hx := (reindex_preserving j (difference p)).comp hi
  have he : IdentDistrib (reindex j ∘ fun z => inc (f z)) (unitSteps p) P (noise.prod noise) :=
    ⟨hx.measurable.aemeasurable,(measurable_unitSteps p).aemeasurable,
      hx.map_eq.trans (unitSteps_preserving hp).map_eq.symm⟩
  simpa only [Function.comp_def,walk_shifted,input] using! he.comp measurable_walk


theorem grid_increments {Ω ι : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {f : Ω → Row} (hn : 0 < n) (hp : p ∈ Ioo (0:ℝ) 1)
    (hi : MeasurePreserving (fun z => inc (f z)) P (steps hp)) (j : ℤ) (i : ι → ℤ) :
    IdentDistrib (fun z k => profile n (f z) (i k / space n 1) -
        profile n (f z) (j / space n 1))
      (fun z k => H n p z (((i k-j:ℤ):ℝ) / space n 1)) P (noise.prod noise) := by
  let F (x : Row) : ι → ℝ := fun k => x (i k-j) / scale n 2
  have he := (shifted hp hi j).comp (show Measurable F by unfold F; fun_prop)
  simpa only [Function.comp_def,F,sub_add_cancel,H,profile_grid hn,sub_div] using he

theorem H_increments {ι : Type*} (hn : 0 < n) (hp : p ∈ Ioo (0:ℝ) 1)
    (j : ℤ) (i : ι → ℤ) :
    IdentDistrib (fun z k => H n p z (i k / space n 1) - H n p z (j / space n 1))
      (fun z k => H n p z (((i k-j:ℤ):ℝ) / space n 1)) (noise.prod noise) (noise.prod noise) :=
  grid_increments hn hp (H_inc hp) j i

theorem V_increments {ι : Type*} (hn : 0 < n) (h : ℝ) (hp : p ∈ Ioo (0:ℝ) 1)
    (j : ℤ) (i : ι → ℤ) :
    IdentDistrib (fun z : Space => fun k => V n h p z.1 z.2 (i k / space n 1) -
        V n h p z.1 z.2 (j / space n 1))
      (fun z k => H n p z (((i k-j:ℤ):ℝ) / space n 1)) (sample : Measure Space) (noise.prod noise) :=
  grid_increments hn hp (output_increments hp ⌊(n:ℝ)*h/2⌋₊) j i

end LPP.Burke
