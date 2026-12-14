module

public import LPP.PrefixMove.Path
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Safety and free maxima for the two reward stations -/

@[expose] public section
noncomputable section
open MeasureTheory Set
open scoped Classical
namespace LPP.PrefixMove
open BlockDensity InnerBox BoundaryData ReportGrid CommonPrefix
open Walk (Trace vertex Valid energy Regular)

variable {μ : Measure ℝ} {p : Plan} {c : Cell} {o : Option Site} {ω η : ArrayEnv}
    {w a b : Site} {π : Trace} {s t u : ℤ}

open Layer LocalKernel RewardTubes
variable {d q A v y y' W α β γ R F Y κ : ℝ}

theorem region (v y y' W β : ℝ) (w a : Site) :
    a+w ∈ Reward.region v W β {adj v w y,adj v w y'} ↔
      a ∈ Reward.region v W β {y,y'} := by
  simp [Reward.region,tube_iff]

theorem safe (h : Reward.Safe (s+layer w) (t+layer w) d q A v (adj v w y) W α β γ R
    {adj v w y',adj v w Y} ω) :
    Reward.Safe s t d q A v y W α β γ R {y',Y} (translate w ω) := by
  refine ⟨?_,?_⟩
  · intro a b π ha hb hπ
    have hr := (stays (T:=(Reward.region v W β {adj v w y',adj v w Y})ᶜ) (S:=(Reward.region v W β {y',Y})ᶜ) (w:=w) (fun a => not_congr (region v y' Y W β w a))).mpr hπ
    have he := h.1 _ _ (π.shift w) (by rw [Grid.layer_shift];omega)
      (by rw [Grid.layer_shift];omega) hr
    rwa [diameter,path_score,coord] at he
  intro z hz a b π ha hb hv hn
  have hz' : adj v w z ∈ ({adj v w y',adj v w Y} : Finset ℝ) := by
    simp only [Finset.mem_insert,Finset.mem_singleton] at hz ⊢
    exact hz.imp (congrArg _) (congrArg _)
  obtain ⟨u,hu,hv⟩ := hv
  have he := h.2 _ hz' _ _ (π.shift w) (by rw [Grid.layer_shift];omega)
    (by rw [Grid.layer_shift];omega)
    ⟨_,shift_visits w hu,(tube_iff ..).mpr hv⟩
    (mt (stays (tube_iff v z W α w)).mp hn)
  rwa [diameter,path_score] at he

theorem reward_iff (z : ℝ) (hW : 0 < W) (w : Site) :
    ω ∈ Reward.success (s+layer w) (t+layer w) d q A v (adj v w z) W (adj v w y)
      (adj v w y') α β γ R F Y κ ↔
      translate w ω ∈ Reward.success s t d q A v z W y y' α β γ R F Y κ := by
  simp only [Reward.success,mem_ofPred,Finset.forall_mem_insert,Finset.mem_singleton,forall_eq,
    free_max s t d q A v _ α hW w ω]
  refine and_congr ⟨safe,?_⟩ Iff.rfl
  intro h
  have h' := safe (w:=-w) (s:=s+layer w) (t:=t+layer w) (y:=adj v w z)
    (y':=adj v w y) (Y:=adj v w y') (ω:=translate w ω)
    (d:=d) (q:=q) (A:=A) (v:=v) (W:=W) (α:=α) (β:=β) (γ:=γ) (R:=R) (by simpa using h)
  have he : translate (-w) (translate w ω) = ω := by funext a; simp [translate]
  rwa [he] at h'

end LPP.PrefixMove
