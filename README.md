# Oscillation of higher moments of the prime number theorem error

> **数论系列 / Number theory series**
>
> - **二进区间均方 / Dyadic mean square**：素数定理误差在倍增区间的均方上界。 A dyadic mean-square bound for the prime-counting error. [中文](https://github.com/SHIN09-git/dyadic-prime-mean-square/blob/1cea164bd25696723c376c48aaa677fbea7ea188/dyadic-mean-square-zh.pdf) · [English](https://github.com/SHIN09-git/dyadic-prime-mean-square/blob/1cea164bd25696723c376c48aaa677fbea7ea188/dyadic-mean-square-english.pdf) · [Lean 范围 / scope](https://github.com/SHIN09-git/dyadic-prime-mean-square/blob/1cea164bd25696723c376c48aaa677fbea7ea188/formal/README.md)
> - **短区间符号相关 / Short-interval sign correlations**：素数短区间计数的符号相关及首次反转。 Short-interval joint excesses and their first reversal. [中文](https://github.com/SHIN09-git/prime-sign-correlations/blob/eebd079db5731deb24be8a3f885865e6b9b33a62/paper-chinese.pdf) · [English](https://github.com/SHIN09-git/prime-sign-correlations/blob/eebd079db5731deb24be8a3f885865e6b9b33a62/paper-english.pdf) · [Lean 范围 / scope](https://github.com/SHIN09-git/prime-sign-correlations/blob/eebd079db5731deb24be8a3f885865e6b9b33a62/formal/README.md)
> - **高阶矩振荡 / Higher-moment oscillation**（本仓 / this repository）：归一化高阶矩的子序列极限与振荡。 Subsequential limits and oscillation of normalized higher moments. [中文](https://github.com/SHIN09-git/prime-error-moment-oscillation/blob/20e81e38eb15677fa2d84aa9d8a0e0a3df7c1a80/paper-chinese.pdf) · [English](https://github.com/SHIN09-git/prime-error-moment-oscillation/blob/20e81e38eb15677fa2d84aa9d8a0e0a3df7c1a80/paper-english.pdf) · [Lean 范围 / scope](https://github.com/SHIN09-git/prime-error-moment-oscillation/blob/20e81e38eb15677fa2d84aa9d8a0e0a3df7c1a80/formal/README.md)
>
> The papers are related, not interchangeable: consult each pinned verification guide for hypotheses and what Lean checks. 各篇的假设与形式化范围不同，以各自的固定说明为准。

**GPT-6.2 Astra and JIN HANZHE**  
Research preprint · 22 November 2026

[English paper](paper-english.pdf) · [中文论文《素数定理误差的高阶矩振荡》](paper-chinese.pdf) · [Lean proofs](formal/) · [Numerical certificates](evidence/)

For Chebyshev's function $\psi(x)=\sum_{n\leq x}\Lambda(n)$, consider the normalized absolute moment on a fixed multiplicative window,

$$
M_{p,r}(X)=\frac{1}{X^{1+p/2}}\int_X^{rX}|\psi(x)-x|^p\,dx.
$$

The paper proves that for every real $p>0$ and fixed $r>1$, the subsequential limits of $M_{p,r}(X)$ as $X\to\infty$ form a compact interval of positive length. Its logarithmic limiting distribution has this entire interval as support. This includes the higher even dyadic moments proposed by Brent, Platt and Trudgian. [Original question, end of §1](https://maths-people.anu.edu.au/~brent/pd/rpb274-final.pdf)

For $p=4$ and $r=2$, two recurrent small-scale profiles satisfy the following certified bounds. Each row encloses a particular subsequential limit.

| Base $b$ | Lower endpoint | Upper endpoint |
| --- | ---: | ---: |
| $1+2^{-20}$ | 0.142625870837 | 0.142846660788 |
| $4/3$ | 0.001169770619 | 0.001191230170 |

It follows that $\limsup M_{4,2}>0.14$ and $\liminf M_{4,2}<0.0012$. Each strict threshold event has positive lower logarithmic density. The exact endpoints of the support and effective scales for crossing either threshold remain open here.

## Proof and verification

The proof combines the Riemann theorem, the explicit formula and a uniform estimate over all translates for each dyadic block of zero ordinates. The resulting compact-group representation reproduces finite arithmetic profiles at arbitrarily large scales. The logarithmic singularity at one distinguishes two profiles for every $p,r$. The proof allows relations and multiplicities among zeros. The full argument and six references appear in both papers. [English source](paper/english.typ) · [中文源文件](paper/chinese.typ)

| Material | What it establishes |
| --- | --- |
| Paper §§2–4 | Frequency-block bounds for every finite Stepanov exponent, the arithmetic phase model, simultaneous returns, the limit set and its Haar pushforward law |
| Lean | The finite row-sum estimate, strict decrease of the actual arithmetic profile, recurrence in a compact group, the implication from an explicit analytic model to returns and nonconvergence, and final integer inequalities |
| Integer-arithmetic and Arb programs | Outward enclosures of two integrals on either side of the jump at 2, using different meshes and logarithm evaluations |
| Printed declarations and axioms | The precise hypotheses of the Lean results, including the analytic inputs to the compact-group argument. [Audit](evidence/lean-audit.txt) |

This is a public preprint. The analytic construction of the phase model, the distribution theorem, and the link between the quadratures and the exact real integrals are documented in the paper. The second-order Stepanov precedent and the earlier dyadic moment question are credited in §1. [Kaczorowski and Ramaré](https://doi.org/10.4064/aa106-3-6) · [Brent, Platt and Trudgian](https://doi.org/10.1016/j.jnt.2021.09.016)

The [proof review notes](evidence/proof-review.md) check the zero tail, the moving-window endpoints, subunit powers, and the interpretation of both certificates.

## Reproduce the numerical bounds

From the repository root, Python 3.10 or newer suffices for the integer certificate. The command recomputes all bands and the Lean integer lists.

```sh
python replication/exact.py --json fourth-exact.json --lean BandData.lean
```

The reference outputs are [fourth-exact.json](evidence/fourth-exact.json) and [BandData.lean](formal/Moment/BandData.lean). The independent Arb run uses 160-bit arithmetic and a geometric mesh with ratio $3/2$.

```sh
python -m pip install -r replication/requirements.txt
python replication/arb_check.py --json fourth-arb.json
```

Compare the second result with [fourth-arb.json](evidence/fourth-arb.json). To regenerate the illustrative figure, install Matplotlib, NumPy and SciPy and run `python replication/plot_profile.py paper/profile.svg`. The interval certificates supply the rigorous bounds.

## Build the Lean project

Install Lean through elan. The toolchain and manifest pin Lean and Mathlib to v4.24.0. The cache command downloads the compiled upstream dependencies.

```sh
cd formal
lake exe cache get
lake build
lake env lean Audit.lean
```

The seven project modules, root import, formal hypotheses and kernel replay details are documented in the [Lean directory](formal/README.md) and [verification record](evidence/verification.json).

## Build the papers

The PDFs were typeset with Typst 0.15.2. The Chinese edition was built with SimSun. A different installed CJK font can be selected with the Typst input `cjk`, for example `--input cjk="Noto Serif CJK SC"`.

```sh
typst compile --root paper paper/english.typ paper-english.pdf
typst compile --root paper paper/chinese.typ paper-chinese.pdf
```

The repository's [SHA-256 manifest](SHA256SUMS) covers every distributed file except the manifest itself. On a system with GNU coreutils, run `sha256sum -c SHA256SUMS` from a clean checkout.

## 授权 / License

本版采用 [SHIN09 Research License 1.0](LICENSE)。符合条件的独立用户可以借助 Claude 开展研究，也可以自行评测 Claude 并发表结果。Anthropic 及代其行事者不得使用许可覆盖的材料训练或评测 AI 模型或系统。[基础条款](MITNC-1.1.txt)和[适用范围](LICENSING.md)列出具体条件和例外。

This release uses the [SHIN09 Research License 1.0](LICENSE). Eligible independent users can use Claude for research and publish their own evaluations of Claude. Anthropic and those acting for it may not use covered material to train or evaluate AI models or systems. See the [Base Terms](MITNC-1.1.txt) and [scope and exceptions](LICENSING.md).
