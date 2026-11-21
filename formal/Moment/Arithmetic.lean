import Moment.Window
import Mathlib.NumberTheory.VonMangoldt
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.MeasureTheory.Function.SpecialFunctions.Basic
import Mathlib.Tactic.FunProp

open Filter MeasureTheory Set
open scoped Topology
namespace PrimeMoments

noncomputable def psi (x : ℝ) : ℝ :=
  ∑ n ∈ Finset.range (⌊x⌋₊+1), ArithmeticFunction.vonMangoldt n

theorem psi_mono : Monotone psi := by
  intro x y h
  unfold psi
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · exact Finset.range_mono (Nat.succ_le_succ (Nat.floor_mono h))
  · intro n _ _
    exact ArithmeticFunction.vonMangoldt_nonneg

/-- Uses log(1-x⁻²) = log(x-1) + log(x+1) - 2 log x for x > 1. -/
noncomputable def corrected (x : ℝ) : ℝ :=
  psi x - x + Real.log (2*Real.pi) +
    (Real.log (x-1) + Real.log (x+1))/2 - Real.log x

noncomputable def density (p x : ℝ) : ℝ := |corrected x| ^ p

noncomputable def moment (p r X : ℝ) : ℝ :=
  (∫ x in X..r*X, |psi x-x| ^ p) / X ^ (1+p/2)

theorem density_nonneg (p x : ℝ) : 0 ≤ density p x :=
  Real.rpow_nonneg (abs_nonneg _) _

theorem density_bound {p a : ℝ} (hp : 0 ≤ p) (ha : 1 < a) (b : ℝ) :
    ∃ D : ℝ, ∀ x ∈ Icc a b, density p x ≤ D := by
  let c := Real.log (2*Real.pi)
  let lo := psi a-b+c+(Real.log (a-1)+Real.log (a+1))/2-Real.log b
  let hi := psi b-a+c+(Real.log (b-1)+Real.log (b+1))/2-Real.log a
  refine ⟨(max (-lo) hi)^p, ?_⟩
  intro x hx
  have hax := hx.1
  have hxb := hx.2
  have hx1 : 1 < x := ha.trans_le hax
  have loglo := Real.log_le_log (by linarith : 0 < a-1) (by linarith : a-1 ≤ x-1)
  have loghi := Real.log_le_log (by linarith : 0 < x-1) (by linarith : x-1 ≤ b-1)
  have loglo' := Real.log_le_log (by linarith : 0 < a+1) (by linarith : a+1 ≤ x+1)
  have loghi' := Real.log_le_log (by linarith : 0 < x+1) (by linarith : x+1 ≤ b+1)
  have low : lo ≤ corrected x := by
    dsimp [lo, c, corrected]
    linarith [psi_mono hax, Real.log_le_log (by linarith : 0 < x) hxb]
  have high : corrected x ≤ hi := by
    dsimp [hi, c, corrected]
    linarith [psi_mono hxb, Real.log_le_log (by linarith : 0 < a) hax]
  apply Real.rpow_le_rpow (abs_nonneg (corrected x)) _ hp
  apply abs_le.mpr
  constructor
  · linarith [le_max_left (-lo) hi]
  · exact high.trans (le_max_right _ _)

theorem density_measurable (p : ℝ) : Measurable (density p) := by
  have hpsi : Measurable psi := psi_mono.measurable
  unfold density corrected
  fun_prop

theorem density_integrable {p : ℝ} (hp : 0 ≤ p) {a b : ℝ} (ha : 1 < a) (hb : 1 < b) :
    IntervalIntegrable (density p) volume a b := by
  obtain ⟨D, hd⟩ := density_bound hp (lt_min ha hb) (max a b)
  apply (intervalIntegrable_const (c := D)).mono_fun' (density_measurable p).aestronglyMeasurable
  filter_upwards [ae_restrict_mem (μ := volume) measurableSet_uIoc] with x hx
  rw [Real.norm_eq_abs, abs_of_nonneg (density_nonneg p x)]
  exact hd x ⟨hx.1.le, hx.2⟩

theorem density_blowup {p : ℝ} (hp : 0 < p) (C : ℝ) :
    ∃ δ > (0 : ℝ), ∀ x, 1 < x → x < 1+δ → C ≤ density p x := by
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.1 ((tendsto_rpow_atTop hp).eventually_ge_atTop C)
  let B := psi 2 + Real.log (2*Real.pi) + Real.log 3 / 2
  let δ := min 1 (Real.exp (-2*(K+B)))
  refine ⟨δ, lt_min (by norm_num) (Real.exp_pos _), ?_⟩
  intro x hx hxδ
  have hx2 : x ≤ 2 := by linarith [min_le_left (1:ℝ) (Real.exp (-2*(K+B)))]
  have hxe : x-1 < Real.exp (-2*(K+B)) := by
    have he : δ ≤ Real.exp (-2*(K+B)) := min_le_right _ _
    linarith
  have hlog := (Real.log_lt_iff_lt_exp (by linarith : 0 < x-1)).2 hxe
  have hthree := Real.log_le_log (by linarith : 0 < x+1) (by linarith : x+1 ≤ 3)
  change C ≤ |corrected x| ^ p
  apply hK
  have hmain : corrected x ≤ -K := by
    dsimp [corrected]
    dsimp [B] at hlog
    linarith [psi_mono hx2, Real.log_nonneg hx.le]
  linarith [neg_le_abs (corrected x)]

/-- Concrete nonconstancy of the recurrent profile, for every positive power and dilation. -/
theorem arithmetic_profile_drop {p r : ℝ} (hp : 0 < p) (hr : 1 < r) :
    ∃ u v : ℝ, 1 < u ∧ u < v ∧
      profile (1+p/2) r (density p) v < profile (1+p/2) r (density p) u := by
  apply exists_profile_drop (by linarith) hr
    (fun _ _ ha hb => density_integrable hp.le ha hb)
    (fun x _ => density_nonneg p x) (density_blowup hp)
  obtain ⟨D, bound⟩ := density_bound hp.le hr (r+1)
  exact ⟨D, 1, by norm_num, fun x hx hx' => bound x ⟨hx.le, hx'.le⟩⟩

end PrimeMoments
