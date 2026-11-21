import Moment.BandData
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace PrimeMoments.Certificate

theorem high_integer : 7 * scale < 50 * highLower.sum := by decide
theorem low_integer : 2500 * lowUpper.sum < 3 * scale := by decide

/-- The inputs link the integer enclosure sums to the two real integrals. -/
theorem fourth_separation (H L : ℝ)
    (hH : (highLower.sum : ℝ) / (scale : ℝ) ≤ H)
    (hL : L ≤ (lowUpper.sum : ℝ) / (scale : ℝ)) :
    7/50 < H ∧ L < 3/2500 ∧ 347/2500 < H-L := by
  have hs : 0 < (scale : ℝ) := by norm_num [scale]
  have hh : 7*(scale : ℝ) < 50*(highLower.sum : ℝ) := by exact_mod_cast high_integer
  have hl : 2500*(lowUpper.sum : ℝ) < 3*(scale : ℝ) := by exact_mod_cast low_integer
  have a : (7/50 : ℝ) < (highLower.sum : ℝ)/scale :=
    (lt_div_iff₀ hs).2 (by linarith)
  have b : (lowUpper.sum : ℝ)/scale < (3/2500 : ℝ) :=
    (div_lt_iff₀ hs).2 (by linarith)
  have ah := a.trans_le hH
  have al := hL.trans_lt b
  exact ⟨ah, al, by linarith⟩

end PrimeMoments.Certificate
