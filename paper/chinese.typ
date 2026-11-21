#import "layout.typ": *
#show: layout.with("zh","素数定理误差的高阶矩振荡","素数定理误差的高阶矩振荡")

#text(weight:"bold")[摘要。] 对任意实数 $p>0$ 和固定倍率 $r>1$，本文证明 $psi(x)-x$ 在 $[X,r X]$ 上的归一化 $p$ 阶绝对矩有一整个非退化紧区间的子列极限。其对数极限分布也存在，支撑恰为这个区间。我们利用黎曼定理和局部零点计数，控制零点展开在所有平移窗口上的高频尾项，再构造同一列趋向无穷的尺度，使可显式计算的小尺度积分在远处重现。对二倍区间四阶矩，两套区间算法分别证实其下极限小于 $0.0012$、上极限大于 $0.14$。

= 研究问题与主要结论
记 $psi(x)=sum_(p_0^k<=x)log p_0$，其中 $p_0$ 取遍素数，$k>=1$。对 $p>0$、$r>1$、$X>1$，定义
$ alpha=1+p/2, quad M_(p,r)(X)=X^(-alpha) integral_X^(r X) abs(psi(x)-x)^p dd x. $ <moment>

Brent、Platt 和 Trudgian [1, §1] 已证明 $p=r=2$ 时这个量没有极限，并提出研究更高偶数阶矩。在 @moment 中取 $p=2k$、$r=2$，就得到他们所写的 $I_k(X)/X^(k+1)$。上一篇工作 [2] 控制二阶均方的上界。要判断是否收敛，还需要区分不同的子列极限。

#theorem[定理 1。][固定任意 $p>0$、$r>1$。当 $X$ 充分大时，$M_(p,r)(X)$ 有界，其在 $X->infinity$ 时的全体子列极限构成有正长度的紧区间。对数极限分布存在，其支撑恰为该区间。]
#theorem[定理 2。][令 $M=M_(4,2)$。则 $liminf_(X->infinity) M(X)<3/2500$，$limsup_(X->infinity) M(X)>7/50$。两者之差严格大于 $347/2500$。]

黎曼定理给出全部非平凡零点的实部 $1/2$ [3]。局部零点计数见 [1, §2]，经典显式公式见 [4, 定理 8]。零点按重数计入，纵坐标之间允许存在有理线性关系。Kaczorowski 和 Ramaré 已证明修正误差的 Stepanov 二阶几乎周期性 [6, 定理 1(e)]。本文对每个有限 $q>=1$ 给出 $S^q$ 尾项估计，再利用 $x=1$ 处的奇性区分可重现的积分值。文献 [5] 给出了 Besicovitch 框架下的函数型极限定理。

#pagebreak()
= 高频零点在移动窗口上的一致估计
写 $rho=1/2+i gamma$，$gamma$ 同时取正、负纵坐标。对实数 $q>=1$，定义 $norm(f)_(S^q)=sup_(u in RR)(integral_u^(u+1) abs(f(t))^q dd t)^(1/q)$。取任意模为 1 的复数 $z_gamma$，对频带 $R<=abs(gamma)<2R$（$R>=2$）令
$ P_R(t)=-sum_(R<=abs(gamma)<2R) z_gamma e^(i gamma t)/rho. $

黎曼–冯·曼戈尔特计数公式的余项为 $O(log T)$，其主项在单位区间内的变化量为 $O(log R)$。故每个与该频带相交的单位格内至多有 $O(log R)$ 个零点。把格 $[j,j+1)$ 中、属于本频带的 $abs(1/rho)$ 相加，记为 $b_j$。则 $b_j << (log R)/R$，且只有 $O(R)$ 个格非空。

#sub[先估计单位窗口上的平方积分]
在 $[u,u+1]$ 上，高斯函数 $e^(1/4) exp(-(t-u-1/2)^2)$ 至少等于 1。在角频率 $xi$ 处，其傅里叶变换的模为 $sqrt(pi)e^(1/4) exp(-xi^2/4)$。展开有限平方和，逐项积分后取绝对值。分属第 $j$ 格和第 $k$ 格的两个纵坐标满足 $abs(gamma-eta)>=max(abs(j-k)-1,0)$。令 $w_d=exp(-max(abs(d)-1,0)^2/4)$，则
$ integral_u^(u+1) abs(P_R(t))^2 dd t << sum_(j,k)w_(j-k)b_j b_k
 <= (sum_(d in ZZ) w_d)sum_j b_j^2 << (log^2 R)/R. $ <schur>
中间一步由 $2b_j b_k<=b_j^2+b_k^2$ 和对称性得到。即使两零点间距小于 1，或同一纵坐标重复出现，也已计入估计。任取频带子集、任意相位和任意平移 $u$ 均可使用同一上界。

#sub[再估计高阶矩]
直接相加绝对值得 $norm(P_R)_infinity << log R$。当 $q>=2$ 时，在单位窗口内用 $abs(P_R)^q<=norm(P_R)_infinity^(q-2) abs(P_R)^2$。当 $1<=q<=2$ 时，用单位窗口上的 Hölder 不等式。于是
$ norm(P_R)_(S^q) <<_q (log R) R^(-1/max(q,2)). $ <block>
固定任意有限的 $q$ 后，取 $R=2^j$ 所得级数收敛。低频只有有限项。每个紧区间上的柯西极限在相互重叠的部分一致，把同一尾项上界传到极限即得 $S^q$ 收敛。局部 $L^1$ 极限唯一，故各个 $q$ 给出同一个函数。任意高度截断所留下的不完整频带同样满足 @schur。记和函数为 $Z_z$，相差零测集的函数视为相同。

#pagebreak()
= 从零点相位的回归得到算术轮廓
令所有相位为 1，记 $Z=Z_1$。对几乎所有 $t>0$，对称截断的经典显式公式给出
$ Z(t)=e^(-t/2)G(e^t), quad G(x)=psi(x)-x+c(x), quad
 c(x)=log(2pi)+1/2 log(1-x^(-2)). $ <explicit>
当 $e^t$ 不是整数时，有限零点和的逐点极限见 [4]。局部 $L^2$ 收敛可抽取几乎处处收敛的子列，故二者一致。$psi$ 在跳点处取左值、右值或平均值均不影响积分。修正项 $c$ 在大尺度经归一化后趋零，却在 $x=1$ 的右侧具有对数奇性，后者将给出不同的子列极限。

把 $z(y)=(e^(i gamma y))_gamma$ 的全体值在单位圆乘积空间中的闭包记为 $K$。式 @block 对相位一致。先截去一致小的尾项，再用有限个坐标的连续性，即知对每个有限 $q>=1$，映射 $z mapsto Z_z$ 从 $K$ 到 $S^q$ 连续。平移有限和后取极限，还有 $Z_(z(y))(t)=Z(y+t)$ 几乎处处成立。

令 $a=log r$，定义窗口函数
$ W_(p,r)(z)=integral_0^a e^(alpha t) abs(Z_z(t))^p dd t. $ <observable>
当 $p>=1$ 时，有限窗口上的加权 $L^p$ 范数连续，取 $p$ 次幂后仍连续。当 $0<p<1$ 时，用 $abs(abs(U)^p-abs(V)^p)<=abs(U-V)^p$ 及 Hölder 不等式，把局部 $L^1$ 收敛传入该积分。长度 $a$ 的窗口总能用有限个单位窗口覆盖，所以 $W_(p,r)$ 连续。把 $x=e^(y+t)$ 代入 @moment，得到
$ M_(p,r)(e^y)=W_(p,r)(z(y))+o(1) quad (y->infinity). $ <asym>
这里，取幂之前两个归一化误差的差在整段窗口上为 $O_r(e^(-y/2))$，因为 $c(e^(y+t))$ 有界。$Z$ 的局部范数由 @block 一致控制，故 $p>1$ 时同样可以取幂。

纵坐标可数。由对角紧性，存在递增整数列 $m_n$ 使 $z(m_n)$ 逐坐标收敛，且可进一步取 $m_(n+1)-m_n>=n$。于是 $y_n=m_(n+1)-m_n->infinity$，$z(y_n)->1$。令 $T_n=e^(y_n)$，则对每个固定 $b>1$，由 @explicit 至 @asym 得
$ M_(p,r)(b T_n) -> K_(p,r)(b):=b^(-alpha) integral_b^(r b) abs(G(x))^p dd x. $ <returns>
同一列 $T_n$ 适用于所有 $b,p,r$。这个构造只需相位能够回归，无需知道多久会回归。

#pagebreak()
= 轮廓严格下降与极限分布
记 $h(x)=abs(G(x))^p$。当 $x$ 从右侧趋近 1 时，$psi(x)=0$，且 $1-x^(-2)=(x-1)(x+1)/x^2$，故 $G(x)=1/2 log(x-1)+O(1)$，从而 $h(x)->infinity$。对任意固定 $r>1$，即使 $r$ 本身是素数幂，$h$ 在 $r$ 的一个右邻域仍有界。在 $(1,infinity)$ 的每个紧子区间上，$h$ 均可积。

设 $A(u)=integral_u^(r u) h(x)dd x$。对 $1<u<v$，积分可加性给出精确恒等式
$ A(v)-A(u)=integral_(r u)^(r v) h(x)dd x-integral_u^v h(x)dd x. $ <balance>
取 $D>=0$ 为 $h$ 在 $r$ 右侧的局部上界。让 $u,v$ 充分靠近 1，可使 $[u,v]$ 上有 $h>=r D+1$，且 $[r u,r v]$ 上有 $h<=D$。于是 @balance 右侧至多为 $-(v-u)$。因为 $A>=0$ 且 $u^alpha$ 严格递增，所以 $K_(p,r)(v)<K_(p,r)(u)$。由 @returns，这两个数都是子列极限。窗口上端恰落在小尺度模型的一个跳点时，论证依然成立。

#sub[支撑为何是完整区间]
紧群 $K$ 是连通群 $RR$ 的连续像的闭包，故连通。记 $m_K$ 为其 Haar 概率测度。对 $K$ 上每个连续函数 $f$，
$ lim_(Y->infinity) 1/Y integral_0^Y f(z(y))dd y= integral_K f(z)dd m_K(z). $ <haar>
先对有限坐标的洛朗单项式验证。沿轨道的值为 $e^(i omega y)$，其中 $omega$ 是纵坐标的某个整数线性组合。若 $omega=0$，该单项式在稠密轨道上恒为 1，故在 $K$ 上也恒为 1。若 $omega!=0$，时间平均趋零，Haar 积分也因平移不变性而为零。这些单项式的有限线性组合构成含常数、在共轭下封闭且能分离点的代数。Stone–Weierstrass 定理遂将等式推广到所有连续函数。

对任意有界连续测试函数 $j$，由 @asym 和 @haar，$(log B)^(-1) integral_1^B j(M_(p,r)(X)) dd X/X$ 趋于 $integral_K j(W_(p,r)(z))dd m_K(z)$。相关值域有界，故测试函数在其闭包上一致连续。初始有限区间的对数权重趋零。紧性及平移不变性保证 $K$ 中每个非空开集的 Haar 测度为正。因此所得分布的支撑恰为 $W_(p,r)(K)$。用支撑点邻域内的连续测试函数可知每个支撑点均为子列极限，@asym 也保证像集以外没有子列极限。该像集是实轴上包含两个不同点的紧连通集，定理 1 得证。

#pagebreak()
= 二倍区间四阶矩的两个数值证书
现在取 $p=4$、$r=2$，并选 $b_H=1+2^(-20)$ 和 $b_L=4/3$。这两个 $[b,2b]$ 都恰好跨过一个素数幂 2。除了这个跳点，@returns 中待积的四次幂就是
$ (log(2pi)+s log 2-x+1/2 log(1-x^(-2)))^4, $
其中 $x<2$ 时 $s=0$，$x>2$ 时 $s=1$。分别积分再除以 $b^3$，得到下表。所有端点都已向外取整。

#figure(table(columns:(1fr,1.15fr,1.7fr,1.7fr),align:(left,right,right,right),stroke:none,inset:4pt,
table.hline(),table.header([基点],[小区间数],[下端点],[上端点]),table.hline(stroke:.4pt),
[$b_H$],[10,752],[0.142625870837],[0.142846660788],
[$b_L$],[1,536],[0.001169770619],[0.001191230170],table.hline()),
caption:[精确有理运算得到的 $K_(4,2)$ 的两个闭区间。])

#figure(image("profile.svg",width:86%),caption:[可重现的四阶矩轮廓，横轴为 $b-1$，两轴均为对数尺度。曲线来自数值积分。两个标记点的严格界见表。])

第一行的下端点大于 $7/50$，第二行的上端点小于 $3/2500$。由 @returns，上极限至少等于第一个轮廓值，下极限至多等于第二个，故定理 2 成立。两个严格阈值事件都是包含支撑点的开集。由定理 1，各自的对数下密度都为正。整个支撑的端点及首次越过阈值的有效尺度 $X$ 仍待确定。

#sub[用不同方法复算]
另一份程序用 160 位 Arb 球算术，把 $x-1$ 按 $3/2$ 的公比分段，每段分成 768 个小区间，并改用因式分解后的对数公式。两个结果分别落在 $[0.14269268,0.14277970]$ 和 $[0.00116787,0.00119306]$ 内，所列十进制端点均再次向外放宽。两种算法都先在 2 处分段再取四次幂。这一计算只用小尺度上的一个素数幂。把它解释成大尺度子列极限的依据是第 3 节。

#pagebreak()
= 复算和形式化验证
#sub[精确区间和]
在 2 左侧相邻分段端点的 $x-1$ 逐次翻倍，末段截在 2，右侧只用一段。各段均分为 512 个有理端点小区间。在 $[u,v]$ 上，以 $-v,-u$ 包围 $-x$，以单调函数 $log(1-x^(-2))$ 的两个端点值包围其值域。设四次幂之前表达式的区间是 $[l,h]$，则绝对值的下、上界分别为 $max(l,-h,0)$ 与 $max(abs(l),abs(h))$。取四次幂、乘小区间宽度，再乘 $b^(-3)$。每段下、上界均按 $10^(-12)$ 单位向外取整，最后作整数加法。

对有理数 $q>0$，用精确比较找到 $q=2^m u$，其中 $1<=u<=2$。令 $z=(u-1)/(u+1)$，取 $log u=2sum_(j>=0) z^(2j+1)/(2j+1)$ 的前 $n=24$ 项。因 $0<=z<=1/3$，余项为非负且不大于 $9/(4(2n+1)3^(2n+1))$。计算正项级数时的每次乘除都在 $2^(-64)$ 的整数网格上双向包围。$log 2$ 用同一方法求界。先由 Machin 恒等式 $pi=16arctan(1/5)-4arctan(1/239)$ 与交错级数的相邻部分和包围 $pi$，再对端点求对数。主证书只需要 Python 标准库。

#sub[各项验证的范围]
仓库附有中英文稿、制图程序、两种数值核验程序及其输出。Lean 验证了有限对称矩阵的行和估计、窗口移动恒等式，以及实际算术轮廓对每个 $p>0$、$r>1$ 的严格下降。给定连续紧群模型、模型在整数对数平移下的逼近及在小尺度基点的取值，Lean 可推出同时回归和不收敛。第 2、3 节从零点展开构造并识别此模型。第 4 节证明 Haar 分布结论。Lean 还验证了证书最终的整数比较。整数上下界与实际积分之间的联系由区间程序建立。仓库给出了构建命令及完整的 Lean 定理签名。

#sub[参考文献]
[1] R. P. Brent, D. J. Platt, T. S. Trudgian. The mean square of the error term in the prime number theorem. _J. Number Theory_ *238* (2022), 740–762。#link("https://doi.org/10.1016/j.jnt.2021.09.016")[期刊论文]。

[2] 《黎曼定理与素数定理误差的二倍区间均方上界》，前篇预印本与代码（2026）。#link("https://github.com/SHIN09-git/dyadic-prime-mean-square")[公开仓库]。

[3] L. Alpöge。黎曼定理证明公告（2026）。#link("https://alpo.ge/remark.pdf")[作者公告]。Lean 与 Mathlib 社群。#link("https://leanprover-community.github.io/blog/posts/riemann-hypothesis/")[核验声明]。

[4] T. Tao. 246B, Notes 4. The Riemann zeta function and the prime number theorem（2021），定理 8。#link("https://terrytao.wordpress.com/2021/02/12/246b-notes-4-the-riemann-zeta-function-and-the-prime-number-theorem/")[课程讲义]。

[5] A. Iksanov, Z. Kabluchko, A. Marynych. Almost periodic stochastic processes with applications to analytic number theory（2025）。#link("https://arxiv.org/abs/2502.04969")[arXiv:2502.04969]。

[6] J. Kaczorowski, O. Ramaré. Almost periodicity of some error terms in prime number theory. _Acta Arith._ *106* (2003), 277–297。#link("https://doi.org/10.4064/aa106-3-6")[期刊论文]。
