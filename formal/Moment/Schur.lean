import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

open Finset
namespace PrimeMoments

/-- Symmetric row-sum bound used for the binned Gaussian Fourier kernel.
The weights may have either sign. -/
theorem finite_schur {ι : Type*} (s : Finset ι) (K : ι → ι → ℝ) (w : ι → ℝ) (B : ℝ)
    (hK : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ K i j)
    (hsym : ∀ i j, K i j = K j i)
    (rows : ∀ i ∈ s, ∑ j ∈ s, K i j ≤ B) :
    ∑ i ∈ s, ∑ j ∈ s, K i j * w i * w j ≤ B * ∑ i ∈ s, (w i)^2 := by
  classical
  have single : ∀ i ∈ s, ∀ j ∈ s,
      2*(K i j*w i*w j) ≤ K i j*(w i)^2 + K j i*(w j)^2 := by
    intro i hi j hj
    rw [hsym j i]
    nlinarith [mul_nonneg (hK i hi j hj) (sq_nonneg (w i-w j))]
  have h := sum_le_sum (s := s) (fun i hi => sum_le_sum (s := s) (single i hi))
  have flip : (∑ i ∈ s, ∑ j ∈ s, K j i*(w j)^2) =
      ∑ i ∈ s, ∑ j ∈ s, K i j*(w i)^2 := sum_comm
  simp_rw [sum_add_distrib, ← mul_sum] at h
  rw [flip] at h
  have hb : (∑ i ∈ s, ∑ j ∈ s, K i j*(w i)^2) ≤ B * ∑ i ∈ s, (w i)^2 := by
    rw [mul_sum]
    apply sum_le_sum
    intro i hi
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (rows i hi) (sq_nonneg _)
  linarith

end PrimeMoments
