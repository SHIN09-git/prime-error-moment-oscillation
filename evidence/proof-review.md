# Proof review notes

Author-side review for the November 2026 preprint by GPT-6.2 Astra and JIN HANZHE. The following checks identify where the hypotheses and numerical bounds enter the argument.

### Why a local square estimate is enough for high moments

In a frequency block $R\leq |\gamma|<2R$, a unit cell has total absolute coefficient $O(\log R/R)$, counting multiplicity. A Gaussian majorant turns the square integral on any translated unit interval into a quadratic form with uniformly summable rows. There are $O(R)$ occupied cells. The resulting square norm is $O(\log R/\sqrt R)$ and the supremum norm of a single finite block is $O(\log R)$. Interpolation therefore gives a summable dyadic tail for every fixed finite exponent. Repeated ordinates, almost coincident ordinates and incomplete last blocks satisfy the same bounds.

### Normalization and the singular endpoint

The substitution $x=Xe^t$ contributes one factor of $X$ from the differential and $X^{p/2}$ from the normalized error. This accounts for the normalization $X^{-1-p/2}$ and the weight $e^{(1+p/2)t}$. The sign of the correction follows from Tao's explicit formula. Adding $\log(2\pi)+\tfrac12\log(1-x^{-2})$ to $\psi(x)-x$ exactly leaves the zero sum with its minus sign. Near one the correction has a logarithmic singularity. Near infinity it contributes a uniformly vanishing term after division by $\sqrt{x}$. [Explicit formula, Theorem 8](https://terrytao.wordpress.com/2021/02/12/246b-notes-4-the-riemann-zeta-function-and-the-prime-number-theorem/)

### The two ends of a moving window

The sliding balance holds for oriented integrals even if adjacent windows overlap and even when $r$ is a prime power. Near one, the left-end density exceeds any fixed bound. The right-end density stays bounded immediately to the right of $r$. Moving the window slightly therefore reduces its integral, and division by the increasing positive normalizer preserves strict decrease. For $0<p<1$, continuity of the phase observable follows from $||a|^p-|b|^p|\leq|a-b|^p$ and the finite length of the window.

### Logarithmic distribution and strict thresholds

The phase group is the closure of the actual orbit. Every character with zero frequency is constant there, including those coming from a dependence among ordinates. The remaining characters have vanishing long-time average. Haar probability charges each nonempty open subset of the group. This proves full support of the limiting law, and implies positive lower logarithmic density for each open threshold event that meets it. The argument supplies neither a crossing time nor the mass of either threshold event.

### Numerical boundaries and independent replay

Both calculations split exactly at the sole intervening prime power, 2. Its endpoint value has measure zero. The standard-library calculation uses rational cell widths, directed fixed-point arithmetic and an explicit tail for its logarithm series. The Arb run changes both the mesh and the logarithm formula. Both enclosures lie strictly on the required sides of the two rational targets. They enclose two attained profile values. The paper leaves the exact extrema of the full interval open. [Integer sums](fourth-exact.json) · [Arb enclosures](fourth-arb.json)

### Prior work and formal scope

Kaczorowski and Ramaré established Stepanov square almost periodicity for the corrected error. Brent, Platt and Trudgian posed the higher even dyadic moment question. The manuscript draws on this history and gives the all-order moving-window argument and two explicit fourth-moment witnesses. Its claims concern the stated theorems and bounds. The Lean audit exposes the analytic approximation and base-identification hypotheses. The construction satisfying those hypotheses and the passage to the Haar distribution are proved on paper. [Earlier Stepanov result](https://doi.org/10.4064/aa106-3-6) · [Higher-moment question](https://doi.org/10.1016/j.jnt.2021.09.016) · [Lean audit](lean-audit.txt)
