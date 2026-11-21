import Moment.Return
import Mathlib.Topology.Algebra.Group.SubmonoidClosure
import Mathlib.Topology.Bases

open Filter
open scoped Topology
namespace PrimeMoments

/-- A single sequence of integers brings all coordinates of a first-countable
compact group element back to the identity. No independence assumption enters. -/
theorem phase_recurrence {G : Type*} [Group G] [TopologicalSpace G] [CompactSpace G]
    [IsTopologicalGroup G] [FirstCountableTopology G] (s : G) :
    ∃ u : ℕ → ℕ, StrictMono u ∧ Tendsto (fun k => s ^ u k) atTop (𝓝 1) :=
  subseq_tendsto_of_neBot (mapClusterPt_one_atTop_pow s)

/-- The analytic input is a continuous compact-group model along integer
logarithmic shifts and the value of that model at each specified base. -/
theorem returns_of_phase_model {G : Type*} [Group G] [TopologicalSpace G] [CompactSpace G]
    [IsTopologicalGroup G] [FirstCountableTopology G] {p r : ℝ} (s : G)
    (base : ℝ → G) (W : G → ℝ) (hW : Continuous W)
    (approx : ∀ b : ℝ, 1 < b → Tendsto
      (fun n : ℕ => moment p r (b * Real.exp n) - W (s ^ n * base b)) atTop (𝓝 0))
    (atBase : ∀ b : ℝ, 1 < b → W (base b) = profile (1+p/2) r (density p) b) :
    ProfileReturns p r := by
  obtain ⟨u, hu, ret⟩ := phase_recurrence s
  have castUp : Tendsto (fun k => (u k : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp hu.tendsto_atTop
  refine ⟨fun k => Real.exp (u k), Real.tendsto_exp_atTop.comp castUp, ?_⟩
  intro b hb
  have translated : Tendsto (fun k => s ^ u k * base b) atTop (𝓝 (base b)) := by
    simpa using ret.mul (tendsto_const_nhds (x := base b) (f := atTop))
  have observed := (hW.tendsto (base b)).comp translated
  have error := (approx b hb).comp hu.tendsto_atTop
  simpa only [Function.comp_def, sub_add_cancel, zero_add, atBase b hb] using error.add observed

end PrimeMoments
