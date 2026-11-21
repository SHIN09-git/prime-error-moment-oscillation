import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open MeasureTheory Set
namespace PrimeMoments

/-- Sliding integral in the original multiplicative variable. -/
noncomputable def profile (α r : ℝ) (h : ℝ → ℝ) (b : ℝ) : ℝ :=
  (∫ x in b..r * b, h x) / b ^ α

/-- Mass entering at the right minus mass lost at the left. No overlap
assumption is needed because interval integrals are oriented. -/
theorem sliding_identity (h : ℝ → ℝ) (u v d e : ℝ)
    (huv : IntervalIntegrable h volume u v)
    (hvd : IntervalIntegrable h volume v d)
    (hde : IntervalIntegrable h volume d e) :
    (∫ x in v..e, h x) - (∫ x in u..d, h x) =
    (∫ x in d..e, h x) - (∫ x in u..v, h x) := by
  linarith [intervalIntegral.integral_add_adjacent_intervals huv hvd,
    intervalIntegral.integral_add_adjacent_intervals hvd hde]

theorem profile_drop {α r u v C D : ℝ} {h : ℝ → ℝ}
    (hα : 0 ≤ α) (hr : 1 < r) (hu : 1 < u) (huv : u < v)
    (hi : ∀ a b : ℝ, 1 < a → 1 < b → IntervalIntegrable h volume a b)
    (hn : ∀ x, 1 < x → 0 ≤ h x)
    (left : ∀ x ∈ Icc u v, C ≤ h x)
    (right : ∀ x ∈ Icc (r*u) (r*v), h x ≤ D)
    (gap : r*D < C) :
    profile α r h v < profile α r h u := by
  have hv : 1 < v := hu.trans huv
  have hp : 0 < r := by linarith
  have hdu : u ≤ r*u := by nlinarith [mul_pos (sub_pos.mpr hr) (show 0 < u by linarith)]
  have hdv : v ≤ r*v := by nlinarith [mul_pos (sub_pos.mpr hr) (show 0 < v by linarith)]
  have hde : r*u ≤ r*v := mul_le_mul_of_nonneg_left huv.le hp.le
  have hleft := intervalIntegral.integral_mono_on (μ := volume) huv.le
    (intervalIntegrable_const (c := C)) (hi _ _ hu hv) left
  have hright := intervalIntegral.integral_mono_on (μ := volume) hde
    (hi _ _ (hu.trans_le hdu) (hv.trans_le hdv)) (intervalIntegrable_const (c := D)) right
  simp only [intervalIntegral.integral_const, smul_eq_mul] at hleft hright
  have hbal := sliding_identity h u v (r*u) (r*v) (hi _ _ hu hv)
    (hi _ _ hv (hu.trans_le hdu)) (hi _ _ (hu.trans_le hdu) (hv.trans_le hdv))
  have hnlt : (∫ x in v..r*v, h x) < ∫ x in u..r*u, h x := by
    nlinarith [mul_pos (sub_pos.mpr gap) (sub_pos.mpr huv)]
  have hvn : 0 ≤ ∫ x in v..r*v, h x :=
    intervalIntegral.integral_nonneg hdv (fun x hx => hn x (hv.trans_le hx.1))
  have hden := Real.rpow_le_rpow (show 0 ≤ u by linarith) huv.le hα
  have hup := Real.rpow_pos_of_pos (show 0 < u by linarith) α
  unfold profile
  exact (div_le_div_of_nonneg_left hvn hup hden).trans_lt
    (div_lt_div_of_pos_right hnlt hup)

/-- A divergent density to the right of one dominates bounded right-end mass. -/
theorem exists_profile_drop {α r : ℝ} {h : ℝ → ℝ}
    (hα : 0 ≤ α) (hr : 1 < r)
    (hi : ∀ a b : ℝ, 1 < a → 1 < b → IntervalIntegrable h volume a b)
    (hn : ∀ x, 1 < x → 0 ≤ h x)
    (blows : ∀ C : ℝ, ∃ δ > (0 : ℝ), ∀ x, 1 < x → x < 1+δ → C ≤ h x)
    (bounded : ∃ D : ℝ, ∃ η > (0 : ℝ), ∀ x, r < x → x < r+η → h x ≤ D) :
    ∃ u v : ℝ, 1 < u ∧ u < v ∧ profile α r h v < profile α r h u := by
  obtain ⟨D, η, hη, right⟩ := bounded
  obtain ⟨δ, hδ, left⟩ := blows (r*D + 1)
  have hp : 0 < r := by linarith
  let s := min δ (η/r)
  have hs : 0 < s := lt_min hδ (div_pos hη hp)
  have hsδ : s ≤ δ := min_le_left _ _
  have hsη : r*s ≤ η := by
    have h := (le_div_iff₀ hp).mp (min_le_right δ (η/r))
    simpa [s, mul_comm] using h
  let u := 1+s/3
  let v := 1+2*s/3
  have hu : 1 < u := by dsimp [u]; linarith
  have huv : u < v := by dsimp [u,v]; linarith
  refine ⟨u, v, hu, huv, profile_drop hα hr hu huv hi hn ?_ ?_ (by linarith : r*D < r*D+1)⟩
  · intro x hx
    exact left x (hu.trans_le hx.1) (by dsimp [v] at hx; linarith [hx.2])
  · intro x hx
    apply right x
    · have hh := mul_lt_mul_of_pos_left hu hp
      simpa using (show r*1 < x from hh.trans_le hx.1)
    · have hs' := mul_pos hp hs
      dsimp [v] at hx
      nlinarith [hx.2]

end PrimeMoments
