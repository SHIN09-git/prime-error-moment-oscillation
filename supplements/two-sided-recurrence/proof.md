# A two-sided profile and an effective dyadic recurrence bound

**Research note · 16 December 2026 · Stage A.** This note uses the Riemann
hypothesis (RH: all nontrivial zeros of the Riemann zeta function have real
part $1/2$) as an explicit external input. It does not prove RH, assume
simplicity, assume rational independence, or claim a sharp endpoint.
Throughout, $\log$ means the natural logarithm. The dyadic fourth moment is
the original repository's $M_{4,2}$, **not its fourth root**.

## 1. Results

Write $\psi(x)=\sum_{n\le x}\Lambda(n)$ and, for $p=2,4$,

$$
M_p(X)=X^{-1-p/2}\int_X^{2X}|\psi(x)-x|^p\,dx.
$$

The earlier [preprint, Theorem 2 and §5](https://github.com/SHIN09-git/prime-error-moment-oscillation/blob/20e81e38eb15677fa2d84aa9d8a0e0a3df7c1a80/paper/english.typ)
gave $\limsup M_4>0.14$, $\liminf M_4<0.0012$ and left effective
crossing scales open. We obtain the following consequences under RH.

**Theorem A (simultaneous limiting witnesses).** Even restricting $X$ to
positive integers,

$$
\limsup M_4 > 2.04328753,\qquad \liminf M_4 < 0.001172972,
$$
$$
\limsup M_2 > 0.34879143,\qquad \liminf M_2 < 0.02174492.
$$

All four witnesses use a common sequence $n\to\infty$ of integer exponents,
at $X=b\,2^n$ with the four respective bases in the table below.

**Theorem B (explicit crossings, not an estimate of the first one).**
Put $P=2^{2^{68}}$. Call a real $u\ge 64$ good if the following
four inequalities hold simultaneously. The column headed $b$ is an
exact fraction with the same denominator in every row.

| Event | $b$ | Test at $X=b\,2^u$ |
| --- | ---: | ---: |
| Fourth, high | $8514147/2^{24}$ | $M_4(X)>2.0432$ |
| Fourth, low | $22610265/2^{24}$ | $M_4(X)<0.001186$ |
| Second, high | $8772728/2^{24}$ | $M_2(X)>0.34878$ |
| Second, low | $22098473/2^{24}$ | $M_2(X)<0.021746$ |

1. For every integer $m\ge64$ there is a good exponent $n=qm$
   for some integer $1\le q\le P$. Thus a pair of opposite fourth-moment
   readings occurs beyond any requested $X_0\ge1$: take
   $m=\max(64,\lceil \log_2(X_0/b_{\rm 4,high})\rceil)$; both integer
   starts are between $X_0$ and $b_{\rm 4,low}2^{mP}$. By continuity in
   $X$, every intermediate level, including both original thresholds,
   is crossed somewhere between the two integer starts.
2. The number of good integers among $0,\ldots,N$ is at least
   $(N+1)/P-64$. The Lebesgue measure of good real exponents in $[0,Y]$
   is at least $Y/P-64$. In particular the simultaneous lower density
   in exponent space is at least $1/P$, giving the same individual
   lower logarithmic density in $X$. Negative finite lower bounds are
   of course vacuous.

These bounds are extremely large or small, respectively. They are
effective *existence and frequency* bounds, not a feasible search
algorithm, a numerical discovery at the indicated heights, a uniform
bound on all gaps, or an exact support computation. No discrete
recurrence rate for **arbitrary** target phases is used.

## 2. The missing half of the arithmetic profile

Write $\rho=1/2+i\gamma$, counting multiplicity and both signs. Let

$$
Z(t)=-\sum_{\rho}\frac{e^{i\gamma t}}{\rho}.
$$

The series is an $L^4$ limit on unit intervals, uniformly over translates,
as proved in §3. For $x>1$ the symmetric explicit formula gives almost
everywhere

$$
\sqrt{x}Z(\log x)=G(x)=\psi(x)-x+\log(2\pi)+\tfrac12\log(1-x^{-2}).
$$

Indeed the usual symmetric pointwise limit away from jumps agrees with
the local $L^2$ limit by subsequence extraction. On $1/2<x<1$ the
corresponding formula is

$$
\sqrt{x}Z(\log x)=H(x)=-\log x-\gamma_E-x
       +\tfrac12\log\frac{1+x}{1-x},
$$

where $\gamma_E$ denotes Euler's constant. This two-sided corrected
error is classical: see [Kaczorowski and Ramaré (2003), equation (1)](https://doi.org/10.4064/aa106-3-6),
with their sign reversed. Their weighted prime sum vanishes on the
negative branch used here, since $1<1/x<2$. The new use relative to
the baseline is to let the dyadic integration interval **straddle**
the logarithmic singularity and put it close to its upper end.

Here is an independent sign check on $H$. For the completed function
$\xi(s)=s(s-1)\pi^{-s/2}\Gamma(s/2)\zeta(s)/2$, the paired Hadamard
product under RH gives

$$
\xi(1/2+z)=\xi(1/2)\prod_{\gamma>0}(1+z^2/\gamma^2).
$$

This uses the classical order-one factorization and the even functional
equation; the possible linear exponential cancels by evenness. The
alternating eta series shows there is no real zeta zero in $(0,1)$.
Logarithmically differentiating at $s=1$, using
$\zeta(s)=(s-1)^{-1}+\gamma_E+O(s-1)$ and
$\Gamma'(1/2)/\Gamma(1/2)=-\gamma_E-2\log 2$, yields

$$
\sum_{\gamma}\frac{1}{1/4+\gamma^2}
 =2\,\xi'(1)/\xi(1)=2+\gamma_E-\log(4\pi).
$$

Hence $A(t)=Z(t)+Z(-t)=-\sum_\gamma e^{i\gamma t}/(1/4+\gamma^2)$
has a continuous representative by absolute convergence. Termwise
on finite symmetric sums, $(1/2-\partial_t)A=Z$; this passes to
distributions and thus to the integrated identity
$A(t)=e^{t/2}(A(0)-\int_0^t e^{-v/2}Z(v)\,dv)$.
For $1<y<2$ this gives

$$
y^{-1/2}Z(-\log y)=A(0)-\int_1^y G(v)v^{-2}dv-G(y)/y=H(1/y).
$$

For the last step integrate the logarithm by substituting $w=1/v$ and
use $w\log(1-w^2)-2w+2\operatorname{artanh}w$ as an antiderivative
of $\log(1-w^2)$. The term $-x$ in $H(x)$ matters.

Put $F=H$ below 1 and $F=G$ above 1 on the range used here, define
$a=\log2$ and $F_b(t)=Z(\log b+t)$. Then

$$
K_p(b)=\int_0^a e^{(1+p/2)t}|F_b(t)|^p\,dt
       = b^{-1-p/2}\int_b^{2b}|F(x)|^p\,dx .
$$

This formula also defines the auxiliary $K_6$ used in §5; a logarithm
to any finite power is integrable at 1. On the other hand, for
$X=b e^\tau$ large enough,

$$
M_p(X)=\int_0^a e^{(1+p/2)t}|F_b(t)+E_b(t)|^p\,dt,
$$
$$
E_b(t)= Z(\tau+\log b+t)-Z(\log b+t)
        -\frac{c(Xe^t)}{\sqrt{Xe^t}},\quad
c(x)=\log(2\pi)+\tfrac12\log(1-x^{-2}).
$$

Thus it is the **zero sum**, not tiny prime counts at a negative scale,
that recurs. In particular the negative-log side computes a profile
for large positive $X$, without defining an ordinary prime moment at
$X<1$.

## 3. Uniform bounds with numerical constants

For $k\ge0$, the number $N_k$ of positive ordinates in $[k,k+1)$
satisfies $N_k\le 8+\log(k+1)$. To see this, set $s=2+i(k+1/2)$
and differentiate the paired product:

$$
\sum_\gamma \frac{3/2}{(3/2)^2+(\Im s-\gamma)^2}
 =\Re\left(\frac1s+\frac1{s-1}-\frac{\log\pi}2
       +\frac12\frac{\Gamma'}{\Gamma}(s/2)
       +\frac{\zeta'}{\zeta}(s)\right).
$$

Each ordinate in the cell costs at least $3/5$ on the left.
The rational terms cost at most $3/2$ and
$|\zeta'/\zeta(s)|\le\sum_{n\ge2}\log(n)/n^2<2$
by an integral comparison. With $v=\Im(s)/2$ and
$h=\max(1,\lceil v\rceil)$ the digamma series gives

$$
\Re(\Gamma'/\Gamma)(1+iv)
=-\gamma_E+\sum_{n\ge1}\frac{v^2}{n(n^2+v^2)}
\le 1+\log h+\frac{v^2}{2h^2}\le 3/2+\log(1+v).
$$

Use $1+v\le(5/4)(k+1)$, $\log(5/4)<1/4$ and omit the negative
$-\log\pi/2$ to obtain the stated bound.

For a finite trigonometric sum $D(t)=\sum d_\gamma e^{i\gamma t}$,
let $b_j$ be its absolute coefficient mass in the cell centered at
$j+1/2$, $j\in\mathbb Z$. Use the above half-open convention for
positive ordinates and the reflected one for negative ordinates, so
the masses respect symmetry even at integer ordinates. On **any**
unit interval $I$,

$$
\int_I|D|^2 \le 21\sum_j b_j^2,\qquad
\int_I|D|^4 \le 27\left(\sum_j b_j^{4/3}\right)^3.
$$

Indeed majorize $1_I$ by $\exp(1/4-(t-\mathrm{mid}(I))^2)$.
The modulus of its Fourier transform is
$\sqrt\pi e^{1/4}\exp(-\xi^2/4)<3\exp(-\xi^2/4)$.
For the square, cell-index differences $d$ cost at most
$\exp(-\max(0,|d|-1)^2/4)$, whose row sum is at most
$3+2\sqrt\pi<7$. Apply $2uv\le u^2+v^2$.
For the fourth power apply the square method to $D^2$, grouping
a pair by the **sum of its two original cell indices**. Their
frequencies are within 1 of the center of this pair-group, so replace 1
by 2 in that cost; the row sum is at most $5+2\sqrt\pi<9$.
The new masses are bounded by $b*b$; discrete Young's convolution
inequality gives $\|b*b\|_2\le\|b\|_{4/3}^2$. This proves the two
inequalities. For zero-sum tails, $b_{\pm}=O((1+\log k)/k)$ per cell,
so the uniform $L^2$ and $L^4$ limits asserted above follow. The estimate
allows partial cells and repeated ordinates.

By compactness of the countable phase product there are integers
$n_\ell\to\infty$ such that $e^{i\gamma n_\ell\log2}\to1$ for every
ordinate: take differences of successive elements of a coordinatewise
convergent subsequence with gaps tending to infinity. Truncate the common
tail, then use convergence on finitely many coordinates. The two norms
of $E_b$ go to zero for every fixed base in the table. Consequently
$M_p(b2^{n_\ell})\to K_p(b)$ for $p=2,4$. All starts are integers once
$n_\ell\ge24$. Together with §6 this proves Theorem A.

## 4. Explicit almost periods

Fix $T=2^{60}$ and $L=51$. Partition each positive ordinate's phase
circle, using arcs of equal angular length: $2^{64}$ arcs for
$0<\gamma<1$, and $2^{63-j}$ arcs for $2^j\le\gamma<2^{j+1}$,
$0\le j<60$. Ignore all $\gamma\ge T$. By the local count, each
unit cell below $T$ contains at most $L$ ordinates. Thus the total
number of boxes is at most

$$
2^{L(64+\sum_{j=0}^{59}(63-j)2^j)}
 =2^{L(5T-1)} < P .
$$

For any two times $v,w$ whose phase vectors
$(e^{i\gamma v\log 2})_{0<\gamma<T}$ and
$(e^{i\gamma w\log 2})_{0<\gamma<T}$ lie in the same closed box,
put $u=v-w\ge64$ and $\tau=u\log2$. In
$D(t)=Z(t+\tau)-Z(t)$, each individual coefficient below $T$ is
bounded by $1/T$: use chord at most arc, $2\pi<8$,
$|\rho|\ge1/2$ on the first block and $|\rho|\ge2^j$ on the others.
Negative ordinates obey the same bounds. Above the cutoff, use
$2/|\gamma|$. For each sign, the mass in absolute-ordinate cell $k$ is at
most

$$
\begin{cases}
L/T,&0\le k<T,\\
2(L+\log(k/T))/k,&k\ge T.
\end{cases}
$$

Here $8+\log(k+1)\le 8+\log(2T)+\log(k/T)<L+\log(k/T)$ for $k\ge T$.
Summing **both signs** gives

$$
\sum b_i^2 < 11 L^2/T,\qquad
\sum b_i^{4/3}<20 L^{4/3}/T^{1/3}.
$$

For clarity, the upper-tail sums without the factor $2^q$ from the
coefficient bound, divided by $L^q T^{1-q}$, are at most

$$
1/T + \int_1^\infty (1+\log x/L)^q x^{-q} dx .
$$

The summand is decreasing; the first term accounts for the left endpoint.
For $q=2$ this is $1/T+1+2/L+2/L^2<9/8$. For $q=4/3$ increase
the power on the parenthesis to 2 to get at most
$1/T+3+18/L+54/L^2<7/2$. Now
$2(1+4\cdot 9/8)=11$ and
$2(1+2^{4/3}\cdot 7/2)<20$.

Since $a<1$, the estimates of §3 apply to every shifted observation
window. For $u\ge64$ and the four bases, $X>2^{63}$ and
$0<c(Xe^t)<2$, so the correction has norm at most $3/2^{32}$.
Hence, on $[0,a]$ with **unweighted** norms,

$$
\|E_b\|_2 \le (21\cdot11 L^2/T)^{1/2}+3/2^{32}<10^{-6}=:\epsilon,
$$
$$
\|E_b\|_4 \le (27\cdot20^3 L^4/T)^{1/4}+3/2^{32}<7/200=:\delta.
$$

## 5. Passing the thresholds; counting returns

At the fourth high base, convexity gives
$(F_b+E_b)^4\ge F_b^4+4F_b^3E_b$.
Cauchy–Schwarz with the weight $e^{3t}$, and $e^{3t}\le e^{4t}$,
bound the loss by $4\sqrt{8K_6(b)}\,\epsilon<64\epsilon$.
Consequently $M_4>2.04328-64\epsilon>2.0432$.

At the fourth low base, $|F_b|\le1$ almost everywhere:
on $4/3<x<2$ write $G=-x+\log(2\pi)+\tfrac12\log(1-x^{-2})$,
and on $2<x<2.7$ add $\log2$. Use
$1.8<\log(2\pi)<1.9$, $0.6<\log2<0.7$, and
$-0.5<\tfrac12\log(1-x^{-2})<0$, then divide by $\sqrt x$.
Expanding and using Cauchy–Schwarz on the linear and cubic terms bounds
the increase by

$$
4\sqrt{8 K_4(b)}\epsilon+
48\epsilon^2+32\epsilon\delta^2+8\delta^4<0.000013 .
$$

Here $\int |E_b|^3\le\|E_b\|_2\|E_b\|_4^2$. As
$K_4(b)<0.001173$, the low test follows. For the second moment use
the root-norm error $\le 2\epsilon$; from §6 the high loss is less
than $4\epsilon$, the low increase less than
$0.6\epsilon+4\epsilon^2$. These give exactly the two claimed tests.

Among $0,m,2m,\ldots,Pm$ two points have the same box, so their
positive difference is a good multiple of $m$. For the counting assertion,
assign the integers $0,\ldots,N$ to boxes using disjoint half-open arcs.
Each occupied box with $k$ members gives $k$ **distinct** nonnegative
differences from its first member. The largest one by occupancy gives
at least $(N+1)/P$ differences; discard at most 64 integers below 64.
For real times partition $[0,Y]$ in the same way. A measurable cell of
measure at least $Y/P$ exists. Subtract the infimum of that cell;
the initial point's phases lie in its closure by continuity, and
the translated set has unchanged measure. Discard its portion in
$[0,64)$ and apply the closed-box estimate. Rescaling and translating
logarithmic coordinates proves the stated lower logarithmic densities.
This proves Theorem B.

## 6. Boundary certificates and reproduction

The five integrals enclosed by [certificate.py](certificate.py) are
recorded as pairs of integers with denominator $10^{18}$
in [bounds.json](bounds.json). The following looser intervals suffice.

| Base (same order as in §1) | Integral | Strict lower | Strict upper |
| --- | --- | ---: | ---: |
| Fourth, high | $K_4$ | 2.04328753419710 | 2.04328753419711 |
| Fourth, high | $K_6$ | 30.44045760070184 | 30.44045760070186 |
| Fourth, low | $K_4$ | 0.00117297151822 | 0.00117297151823 |
| Second, high | $K_2$ | 0.34879143196986 | 0.34879143196987 |
| Second, low | $K_2$ | 0.02174491198828 | 0.02174491198830 |

**Constant enclosures.** All logarithms use rational range reduction
$x=2^m v$, $1\le v\le2$, then
$\log v=2\sum_{j\ge0} z^{2j+1}/(2j+1)$ with $z=(v-1)/(v+1)$.
After $N$ terms the tail is at most $9/[4(2N+1)3^{2N+1}]$.
The code uses $N=52$ and outward integer rounding on the grid
$1/S$, $S=2^{152}$. Machin's identity and consecutive alternating
partial sums enclose $\pi$. To enclose $\gamma_E$ put

$$
D_4(n)=\sum_{j=1}^n j^{-1}-\log n-\frac1{2n}
   +\frac1{12n^2}-\frac1{120n^4},\qquad
D_6(n)=D_4(n)+\frac1{252n^6}.
$$

For $D_i(n)-D_i(n+1)$ cancel the harmonic numbers first and view the
result as a function of positive real $n$. Its derivative is respectively

$$
\frac{5n^2+5n+1}{30n^5(n+1)^5},\qquad
-\frac{63n^4+126n^3+98n^2+35n+5}{210n^7(n+1)^7}.
$$

Both differences tend to zero, so $D_4(n)<\gamma_E<D_6(n)$.
The program uses $n=8192$ and encloses the finite harmonic sum directly.

**Integration.** Split at 1 and 2, omitting only the two central wings
$0<d=|x-1|<2^{-128}$ when the interval straddles 1. There
$|F(x)|\le4+\log(1/d)$. Write $d=2^{-128}e^{-s}$ and use
$\log 2<1$ and $\int_0^\infty s^j e^{-s}ds=j!$ for the explicit
upper bound on the omitted mass (zero lower bound). Elsewhere double
the distance $d$ at most on each cell. Put $x=c+hz$, $|z|\le1$.
For $w=c,c+1,c-1$ expand
$\log|w+hz|=\log|w|+\sum_{k=1}^m(-1)^{k+1}(hz/w)^k/k+\cdots$.
The code checks $|h/w|\le1/3$. The three absolute log coefficients sum
to 2, so their combined uniform tail is at most
$3/[(m+1)3^{m+1}]$ for $m=48$. Round each nonconstant coefficient
down on the same grid, charge one grid unit per coefficient and include
the constant interval width. If $P(z)/S$ is the resulting rational
polynomial, $\|P\|_1$ its sum of absolute coefficients and $e/S$ the
uniform error, the power error is at most
$p e(\|P\|_1+e)^{p-1}/S^p$. The integral of the polynomial power
itself uses exact rational even moments on $[-1,1]$. Each cell is
rounded out on a $10^{-30}$ grid **before** normalization, then the
final interval is rounded out on the displayed $10^{-18}$ grid.

Run from this directory:

~~~sh
python3 certificate.py > check.json
python3 -c "import json; assert json.load(open('check.json'))==json.load(open('bounds.json'))"
# Optional, mpmath 1.3.0; uses exponential substitutions and high precision:
python3 replay.py bounds.json
~~~

The diagnostic is not interval arithmetic. The standalone certificate
checks integral enclosures and the final rational margins, not the
analytic proof, source literature, or RH. No independent human review
or Lean formalization of this extension has been completed.

## Sources and scope

- [Baseline manuscript, §§2–5](https://github.com/SHIN09-git/prime-error-moment-oscillation/blob/20e81e38eb15677fa2d84aa9d8a0e0a3df7c1a80/paper/english.typ).
  The earlier work already established qualitative recurrence, limiting
  support and the positive-time witnesses.
- J. Kaczorowski and O. Ramaré, [Almost periodicity of some error terms in
  prime number theory](https://doi.org/10.4064/aa106-3-6), Acta Arith.
  106 (2003), 277–297, especially (1) and Theorem 1(e).
- T. Tao, [246B, Notes 4, Theorem 8](https://terrytao.wordpress.com/2021/02/12/246b-notes-4-the-riemann-zeta-function-and-the-prime-number-theorem/),
  for the symmetric explicit formula.
- R. P. Brent, D. J. Platt and T. S. Trudgian,
  [The mean square of the error term in the prime number theorem](https://doi.org/10.1016/j.jnt.2021.09.016),
  J. Number Theory 238 (2022), 740–762.
- For context, the [companion second-moment preprint](https://github.com/SHIN09-git/dyadic-prime-mean-square/tree/1cea164bd25696723c376c48aaa677fbea7ea188)
  gives an upper bound for the upper limit, not an attained value.
  We make no priority or global-optimality claim.
