#import "layout.typ": *
#show: layout.with("en", "Oscillation of higher moments of the prime number theorem error", "Higher moments of the prime number theorem error")

#text(weight:"bold")[Abstract.] We prove that for every real $p>0$ and fixed $r>1$, the normalized $p$th absolute moment of $psi(x)-x$ on $[X,r X]$ has a nondegenerate compact interval of limit points. Its logarithmic limiting distribution has this interval as its support. The Riemann theorem, a local zero count and a uniform estimate for frequency blocks give convergence of the explicit formula in every finite local moment norm, uniformly over translations. A single sequence of large scales then reproduces explicit small-scale profiles. For the dyadic fourth moment, two such profiles certify a lower limit below $0.0012$ and an upper limit above $0.14$.

= The problem and the result
Let $psi(x)=sum_(p_0^k<=x)log p_0$, with $p_0$ prime and $k>=1$. For $p>0$, $r>1$ and $X>1$, define
$ alpha=1+p/2, quad M_(p,r)(X)=X^(-alpha) integral_X^(r X) abs(psi(x)-x)^p dd x. $ <moment>
Brent, Platt and Trudgian [1, §1] proved nonconvergence for $p=r=2$ and proposed studying the higher even moments. Taking $p=2k$ and $r=2$ in @moment gives exactly their $I_k(X)/X^(k+1)$. Our earlier study [2] bounded the dyadic second moment from above. A moment bound alone leaves open whether a limit exists.

#theorem[Theorem 1.][For every $p>0$ and $r>1$, $M_(p,r)$ is bounded for large $X$ and its set of limits along $X->infinity$ is a compact interval of positive length. The logarithmic limiting distribution exists and has that interval as support.]
#theorem[Theorem 2.][For $M=M_(4,2)$, $liminf_(X->infinity) M(X)<3/2500$ and $limsup_(X->infinity) M(X)>7/50$. In particular their difference exceeds $347/2500$.]

We use the Riemann theorem that each nontrivial zeta zero has real part $1/2$ [3], the local zero count [1, §2], and the explicit formula [4, Theorem 8]. We count zeros with multiplicity and allow rational relations among ordinates. Kaczorowski and Ramaré proved Stepanov $L^2$ almost periodicity for the corrected error [6, Theorem 1(e)]. For the present moving moments we obtain a tail estimate in every finite $S^q$, then use the singularity at $x=1$ to distinguish recurrent profiles. For a related Besicovitch functional limit theorem see [5].

#pagebreak()
= Uniform control of the high frequencies
Write $rho=1/2+i gamma$, allowing both signs of $gamma$. For $q>=1$ write $norm(f)_(S^q)=sup_(u in RR) (integral_u^(u+1) abs(f(t))^q dd t)^(1/q)$. The supremum over translated intervals is essential. In the following estimate, $z_gamma$ are any coefficients of modulus one. On $R<=abs(gamma)<2R$, $R>=2$, put
$ P_R(t)=-sum_(R<=abs(gamma)<2R) z_gamma e^(i gamma t)/rho. $
The Riemann–von Mangoldt count with error $O(log T)$ gives $O(log R)$ ordinates in each unit cell meeting the block. Indeed the main term changes by $O(log R)$ across a unit interval. Thus $b_j=sum_(gamma in [j,j+1)) abs(1/rho)$, with the sum restricted to the block, satisfies $b_j << (log R)/R$ and only $O(R)$ cells are occupied.

#sub[The local square estimate]
Majorize the indicator of $[u,u+1]$ by $e^(1/4) exp(-(t-u-1/2)^2)$. Its Fourier transform in angular frequency has modulus $sqrt(pi)e^(1/4)exp(-xi^2/4)$. Expand the finite square, integrate and take absolute values. For $gamma$ in cell $j$ and $eta$ in cell $k$, $abs(gamma-eta)>=max(abs(j-k)-1,0)$. With $w_d=exp(-max(abs(d)-1,0)^2/4)$ this gives
$ integral_u^(u+1) abs(P_R(t))^2 dd t << sum_(j,k) w_(j-k)b_j b_k
  <= (sum_(d in ZZ) w_d) sum_j b_j^2 << (log^2 R)/R. $ <schur>
The middle inequality follows from $2b_j b_k<=b_j^2+b_k^2$ and symmetry. Both signs, repeated ordinates and pairs separated by less than one are included. The bound is uniform in the phases, the translate and any subset of the block.

#sub[Passage to higher powers]
Summing absolute coefficients gives $norm(P_R)_infinity << log R$. For $q>=2$, use $abs(P_R)^q<=norm(P_R)_infinity^(q-2) abs(P_R)^2$ on each interval. For $1<=q<=2$ use Hölder on an interval of length one. Thus
$ norm(P_R)_(S^q) <<_q (log R) R^(-1/max(q,2)). $ <block>
For fixed finite $q$ this is summable at $R=2^j$. The low frequencies form a finite sum. The Cauchy limits on compact intervals agree on overlaps. Passing the same tail bound to the limit gives convergence in $S^q$. Uniqueness in local $L^1$ identifies the limits for different $q$. A partially filled last block satisfies @schur as well. We denote the resulting function by $Z_z$, interpreted up to equality almost everywhere.

#pagebreak()
= Recurrence of a concrete arithmetic profile
For all phases equal to one write $Z=Z_1$. The classical symmetric explicit formula identifies it for almost all $t>0$ by
$ Z(t)=e^(-t/2)G(e^t), quad
  G(x)=psi(x)-x+c(x), quad c(x)=log(2pi)+1/2 log(1-x^(-2)). $ <explicit>
Indeed the symmetric finite sums have the pointwise limit in [4] whenever $e^t$ is not an integer, and their local $L^2$ limit agrees with it by passage to an almost-everywhere convergent subsequence. The convention for $psi$ at its jumps does not affect the integrals. The finite term $c$ decays after normalization at infinity but has a logarithmic singularity at one. Both features matter.

Let $z(y)=(e^(i gamma y))_gamma$ and let $K$ be the closure of its image in the product of unit circles. The estimate @block is uniform in $z$, hence $z mapsto Z_z$ is continuous from $K$ to $S^q$ for every finite $q>=1$. To see this, truncate the common tail and use continuity in finitely many coordinates. Also $Z_(z(y))(t)=Z(y+t)$ almost everywhere by translation of the partial sums.

For $a=log r$ define
$ W_(p,r)(z)=integral_0^a e^(alpha t) abs(Z_z(t))^p dd t. $ <observable>
This map is continuous. For $p>=1$ use continuity of the weighted $L^p$ norm on the fixed interval and take its $p$th power. For $0<p<1$ use $abs(abs(U)^p-abs(V)^p)<=abs(U-V)^p$ and Hölder to pass from local $L^1$. An interval of length $a$ is covered by finitely many unit intervals. Substituting $x=e^(y+t)$ in @moment and using @explicit yields
$ M_(p,r)(e^y)=W_(p,r)(z(y))+o(1) quad (y->infinity). $ <asym>
In fact the error in the normalized integrand before taking its power is bounded by $O_r(e^(-y/2))$ on the whole window, since $c$ is bounded there. Local norms of $Z$ are uniformly bounded by @block. These facts justify the passage to powers also for $p>1$.

Choose an increasing integer subsequence $m_n$ along which $z(m_n)$ converges coordinatewise, thinning it so that $m_(n+1)-m_n>=n$. This is possible by diagonal compactness since the ordinates are countable. Then $y_n=m_(n+1)-m_n->infinity$ and $z(y_n)->1$. With $T_n=e^(y_n)$, @explicit–@asym give, for every fixed $b>1$,
$ M_(p,r)(b T_n) -> K_(p,r)(b):=b^(-alpha)integral_b^(r b) abs(G(x))^p dd x. $ <returns>
The same sequence works for every $b,p,r$. No rate of recurrence is used.

#pagebreak()
= Why the profile varies
Set $h(x)=abs(G(x))^p$. As $x$ decreases to one, $psi(x)=0$, and factoring $1-x^(-2)=(x-1)(x+1)/x^2$ gives $G(x)=1/2 log(x-1)+O(1)$. Thus $h(x)->infinity$. On the other hand $h$ is bounded on a right neighborhood of every fixed $r>1$, including prime powers. It is integrable on every compact subinterval of $(1,infinity)$.

Put $A(u)=integral_u^(r u)h(x)dd x$. For $1<u<v$, additivity gives the exact balance
$ A(v)-A(u)=integral_(r u)^(r v) h(x)dd x-integral_u^v h(x)dd x. $ <balance>
Choose a bound $D>=0$ near $r$ on the right. Take $u,v$ sufficiently close to one that $h>=r D+1$ on $[u,v]$ and $h<=D$ on $[r u,r v]$. The right side of @balance is at most $-(v-u)$. Since $A>=0$ and $u^alpha$ increases strictly, $K_(p,r)(v)<K_(p,r)(u)$. By @returns these are distinct subsequential limits. This proves nonconvergence even when the analysis window has a jump at its upper endpoint in the small-scale model.

#sub[The whole limit set and its probability law]
The compact group $K$ is connected, being the closure of the continuous image of the connected group $RR$. Let $m_K$ be its Haar probability measure. For every continuous $f$ on $K$,
$ lim_(Y->infinity) 1/Y integral_0^Y f(z(y))dd y =integral_K f(z)dd m_K(z). $ <haar>
For a finite-coordinate Laurent monomial the integrand on the left is $e^(i omega y)$, where $omega$ is an integer combination of ordinates. If $omega=0$, the monomial is one on $K$ by density. Otherwise translation invariance forces its Haar integral to vanish, and its Cesàro average tends to zero. Finite sums of these monomials form a conjugation-closed algebra separating points of $K$. Stone–Weierstrass proves @haar.

By @asym and @haar, for each bounded continuous test function $j$ the limit of $(log B)^(-1) integral_1^B j(M_(p,r)(X)) dd X/X$ is $integral_K j(W_(p,r)(z))dd m_K(z)$. Uniform continuity on the relevant compact range justifies the $o(1)$ substitution, and a bounded initial interval has vanishing logarithmic weight. Every nonempty open subset of $K$ has positive Haar measure by compactness and translation invariance. Hence the support of this law is precisely $W_(p,r)(K)$. Each support point occurs as a subsequential limit by testing in its neighborhoods. Equation @asym precludes limit points outside the image. This compact connected subset of the line contains the two distinct values above, proving Theorem 1.

#pagebreak()
= Two certificates for the fourth moment
For $p=4$, $r=2$, put $b_H=1+2^(-20)$ and $b_L=4/3$. Each interval $[b,2b]$ crosses exactly one prime power, namely 2. Away from that point the fourth power in @returns is
$ (log(2pi)+s log 2-x+1/2 log(1-x^(-2)))^4, $
where $s=0$ for $x<2$ and $s=1$ for $x>2$. Integrate on the two pieces and divide by $b^3$. The following closed intervals use outward rounding.

#figure(table(columns:(1fr,1.15fr,1.7fr,1.7fr),align:(left,right,right,right),stroke:none,inset:4pt,
table.hline(),table.header([Base],[Cells],[Lower endpoint],[Upper endpoint]),table.hline(stroke:.4pt),
[$b_H$],[10,752],[0.142625870837],[0.142846660788],
[$b_L$],[1,536],[0.001169770619],[0.001191230170],table.hline()),
caption:[Exact rational enclosures for the two values of $K_(4,2)$.])

#figure(image("profile.svg",width:86%),caption:[The recurrent profile as a function of $b-1$ on logarithmic axes. The curve is illustrative quadrature. The table certifies the two marked bases.])

The first lower endpoint exceeds $7/50$, and the second upper endpoint is below $3/2500$. By @returns, the limsup is at least the first profile and the liminf at most the second. This proves Theorem 2. Theorem 1 gives positive lower logarithmic density to each strict threshold event, since each is open and contains a support point. The exact extrema and effective crossing scales remain unknown.

#sub[An independent calculation]
At 160 bits, a separate Arb program uses geometric ratio $3/2$ for $x-1$, 768 cells per band and the factored log formula. It encloses the profiles respectively in $[0.14269268,0.14277970]$ and $[0.00116787,0.00119306]$ (widened decimal endpoints). Both computations split at 2 before taking fourth powers. Neither calculation uses sampled primes at large $X$ or a finite list of zeta zeros.

#pagebreak()
= Reproduction and verification
#sub[Exact interval sums]
Left of 2, double $x-1$ at successive band endpoints, stopping at 2. Use one final band on the right. Divide each band into 512 equal rational cells. On a cell $[u,v]$, bound $-x$ between $-v$ and $-u$ and bound $log(1-x^(-2))$ by its ordered endpoint values. For an interval $[l,h]$ that encloses the bracket before the fourth power, a lower bound on its absolute value is $max(l,-h,0)$ and an upper bound is $max(abs(l),abs(h))$. Multiply the fourth powers by cell width and $b^(-3)$. Round each band's total outwards in units of $10^(-12)$ and sum as integers.

For rational $q>0$, reduce $q=2^m u$ with $1<=u<=2$ by exact comparisons. For $z=(u-1)/(u+1)$, sum the first $n=24$ terms of $log u=2sum_(j>=0) z^(2j+1)/(2j+1)$. The omitted positive remainder is at most $9/(4(2n+1)3^(2n+1))$. All products and divisions in the positive series are rounded outwards on the integer grid $2^(-64)$. The same computation encloses $log 2$. Machin's identity $pi=16arctan(1/5)-4arctan(1/239)$ and adjacent alternating partial sums bound $pi$ before taking its log. The exact checker uses only Python's standard library.

#sub[What a reader can replay]
The repository contains both manuscripts, figure source, the two numerical checkers and their outputs. The Lean project verifies the finite symmetric row estimate, the moving-window identity and strict decrease for the actual arithmetic profile at all $p>0,r>1$. Lean derives simultaneous returns and nonconvergence from a continuous compact-group model, its approximation along integer log-shifts, and its values at the small bases. Sections 2–3 construct and identify that model. Section 4 proves the Haar-law assertion. Lean also checks the final integer comparisons. The interval programs link those integers to the integrals. Instructions and the exact printed theorem types accompany the source.

#sub[References]
[1] R. P. Brent, D. J. Platt and T. S. Trudgian. The mean square of the error term in the prime number theorem. _J. Number Theory_ *238* (2022), 740–762. #link("https://doi.org/10.1016/j.jnt.2021.09.016")[Journal article].

[2] _A band-limited upper bound for the dyadic mean square in the prime number theorem_. Companion preprint and code (2026). #link("https://github.com/SHIN09-git/dyadic-prime-mean-square")[Repository].

[3] L. Alpöge. Riemann theorem proof announcement (2026). #link("https://alpo.ge/remark.pdf")[Announcement]. Lean and Mathlib communities. #link("https://leanprover-community.github.io/blog/posts/riemann-hypothesis/")[Verification statement].

[4] T. Tao. 246B, Notes 4. The Riemann zeta function and the prime number theorem (2021), Theorem 8. #link("https://terrytao.wordpress.com/2021/02/12/246b-notes-4-the-riemann-zeta-function-and-the-prime-number-theorem/")[Lecture notes].

[5] A. Iksanov, Z. Kabluchko and A. Marynych. Almost periodic stochastic processes with applications to analytic number theory (2025). #link("https://arxiv.org/abs/2502.04969")[arXiv:2502.04969].

[6] J. Kaczorowski and O. Ramaré. Almost periodicity of some error terms in prime number theory. _Acta Arith._ *106* (2003), 277–297. #link("https://doi.org/10.4064/aa106-3-6")[Journal article].
