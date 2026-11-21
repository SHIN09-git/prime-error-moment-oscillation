import Moment.Arithmetic
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

open Filter
open scoped Topology
namespace PrimeMoments

/-- A return of every finite approximant survives uniform approximation. -/
theorem return_of_approximation (F : ℝ → ℝ) (t : ℕ → ℝ) (x : ℝ)
    (approx : ∀ ε > (0 : ℝ), ∃ P : ℝ → ℝ,
      (∀ y, |F y-P y| ≤ ε) ∧ Tendsto (fun n => P (t n+x)) atTop (𝓝 (P x))) :
    Tendsto (fun n => F (t n+x)) atTop (𝓝 (F x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨P, near, ret⟩ := approx (ε/4) (by linarith)
  filter_upwards [Metric.tendsto_nhds.mp ret (ε/4) (by linarith)] with n hn
  rw [Real.dist_eq] at hn ⊢
  apply abs_lt.mpr
  have h₁ := abs_le.mp (near (t n+x))
  have h₂ := abs_le.mp (near x)
  have h₃ := abs_lt.mp hn
  constructor <;> linarith [h₁.1, h₁.2, h₂.1, h₂.2, h₃.1, h₃.2]

/-- The analytic interface proved on paper by the explicit formula and simultaneous
recurrence of its zero frequencies. The same scale sequence works for every base. -/
def ProfileReturns (p r : ℝ) : Prop :=
  ∃ T : ℕ → ℝ, Tendsto T atTop atTop ∧ ∀ b : ℝ, 1 < b →
    Tendsto (fun n => moment p r (b*T n)) atTop (𝓝 (profile (1+p/2) r (density p) b))

theorem no_limit_of_returns {p r : ℝ} (hp : 0 < p) (hr : 1 < r)
    (returns : ProfileReturns p r) :
    ¬ ∃ L : ℝ, Tendsto (moment p r) atTop (𝓝 L) := by
  obtain ⟨T, hT, ret⟩ := returns
  obtain ⟨u,v,hu,huv,drop⟩ := arithmetic_profile_drop hp hr
  rintro ⟨L, hL⟩
  have eqv (b : ℝ) (hb : 1 < b) : profile (1+p/2) r (density p) b = L := by
    have ht : Tendsto (fun n => b*T n) atTop atTop :=
      hT.const_mul_atTop (by linarith : 0 < b)
    exact tendsto_nhds_unique (ret b hb) (hL.comp ht)
  rw [eqv u hu, eqv v (hu.trans huv)] at drop
  exact (lt_irrefl L) drop

end PrimeMoments
