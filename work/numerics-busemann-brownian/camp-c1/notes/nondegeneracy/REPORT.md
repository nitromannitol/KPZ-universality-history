# A one-sided estimate on a single dyadic sequence

Let $S_n$ be the sum of the first $n$ variables of a centered weakly stationary square-integrable sequence, let $v(n)=\mathbb E S_n^2$ for $n\geq0$ and set
$$
d_j=2^{-j}v(2^j),\qquad c_j=\mathbb E[S_{2^j}(S_{2^{j+1}}-S_{2^j})]\qquad(j\geq0)\,.
$$
Every proof here has author status pending the coordinator's check and independent review.

[Spatial tests and the spectral lower bound (NY15)–(NY23)](smooth.md) give $s(\theta)\ge c_\epsilon n^{-1-\epsilon}\Lambda(n)^2$ at $n=\lfloor1/|\theta|\rfloor$ for almost every small nonzero $\theta$. At $t_*$ this implies $s(\theta)\ge c|\theta|^{1/3-\eta}$ and a lower variance bound with exponent $2/3+\eta$ on level-set cardinalities for all weighted spatial sums. There is no (WC1) hypothesis. The new steps are [slope and displacement control at records (NY3)–(NY5)](record-cost.md), [high scores for simultaneous endpoints (NY11)](record-high.md) and [the Bessel estimate (NY17)](smooth.md) at every multiple of a record height. See [my second pass](smooth-check.md), including the quantile input (IGQ2). A positive lower bound for the spectral density independent of frequency remains open.

[Conditional density of an inner maximum (NX5)–(NX14)](density.md) assumes [21, (WC1)](../../results/21-counts/growth.md) at one mean with exponent $0<\alpha<1$. Given the entire exterior at distance $N$ or more, even the maximum over a central interval with arbitrary exterior-measurable offsets has density at most $K_N/N^\alpha$ with $\|K_N\|_p\le C_p$ for every fixed $p$ and $N\ge N_p$. The lattice bound has no error term. It uses [the row-zero conditioning estimate (NX1)](smoothing.md), valid without (WC1). The limiting version gives uniqueness of the maximum with every fixed continuous offset. The application to the selected label with exponent $1/2$ needs both sides of (WC1).

[Exterior prediction (NB1)–(NB9)](bridge.md) allows the center of the tested interval to be any function of the entire profile outside $[-N,N]$, including the total increment across that interval. In particular at $t_*$, $\mathbb E\operatorname{Var}(S_N\mid\mathcal O_N)\ge c N^{2/3+2\delta}$ at all sufficiently large lengths. At a record of $h(N)/N^\alpha$ the same lower bound holds at scale $h(N)^2$. Under [22, (GT1)](../../results/22-gaussian/proof.md) this gives a uniform lower bound of order $r$ on the expected error variance in predicting any point of any subsequential limit from its exterior at distance $r$ or more, when the pin is outside. It also gives a positive power for the concentration function of the prediction error.

[Localization at records (NR1)–(NR8)](local-records.md) and [power bounds on interval probabilities (NP1)–(NP9)](power-concentration.md) strengthen the vanishing concentration estimate below. At $t_*$ there exist $c,C,\delta>0$ such that $\sup_y\mathbb P(|S_N-y|\le N^{1/3+\delta})\le C N^{-c}$ for every $N$. The uniform estimate over a compact interval of means uses radius $N^{-\epsilon} h(N)$ for any $\epsilon>0$. If $h(N)\asymp N^\gamma$ at a label, the interval probability at radius $s N^\gamma$ is bounded by $C s^c$ for all $s\in(0,1]$. The proof repeats one earlier slab at an intermediate record and applies the counting argument of [21](../../results/21-counts/counts.md) with a polynomial loss in the number of repetitions. It needs no moment lower bound on the intervening lengths.

[Conditional variance at record lengths (NL1)–(NL9)](tails.md) and [vanishing interval probabilities (NS1)–(NS8)](concentration.md) use [19](../../results/19-tilts/basic.md) and [20](../../results/20-profile/proof.md). Uniformly over compact mean intervals the concentration function of $S_N$ at radius $N^{-\epsilon} h(N)$ tends to zero for every $\epsilon>0$, where $h(N)=\mathbb E\max_{i\le N}(-S_i)$ for $0\le i\le N$. At $t_*$ the same conclusion holds at radius $N^{1/3+\delta}$ for some $\delta>0$ by [17](../../results/17-variance-power/proof.md). If $h(N)\asymp N^\beta$ for all lengths, subsequential marginals at scale $N^\beta$ have no atoms. Tightness of $S_N/\sqrt N$ alone would imply bounded moments of all finite orders at that scale and process tightness. The required tightness or a corresponding lower bound at exponent $1/2$ remains open.

[Moment transfer at a single slope (HM1)–(HM3)](moment.md) is conditional on [19, (TU21)](../../results/19-tilts/proof.md). Uniformly on a compact interval of interior slopes, the expected positive maximum $h_a(n)$ of the centered height controls all fixed moments of the centered horizontal increment at that length, with a stretched exponential upper tail. The proof uses a shorter interval at the original slope before taking any shifted label in [the propagation argument](../moments/linear.md). The estimate $h_a(n)\leq C\sqrt n$ at the selected slope remains open. [The quadratic cost (SH2)–(SH3)](sharp.md) assumes a linear upper variance bound and gives quantitative estimates on ordinary and stationary path deviations.

[Exponential estimates at every height (AB3)–(AB5)](boxes.md) and [the ordinary cost comparison (AV2)–(AV3)](equivalence.md) give a bound on the expected maximum of the stationary profile using the variances on lengths up to twice the tested one. In particular a global linear variance upper bound implies $h(n)\leq C\sqrt n$ and $C_m\leq C m^{1/3}$ without logarithms. [One-sided records (LR1)–(LR4)](records.md) give a separate criterion for a linear variance lower bound under that same upper bound. The required upper bound (LR5) on the expected product remains open.

[The slope interval (SW1)–(SW3)](shape-width.md) compares the ordinary width to the interval in the shape and centers (AB4) exactly on the characteristic. [The characteristic cost (CH1)–(CH2)](characteristic.md) controls ordinary point-to-point costs there by the maximum of ordinary scales at all prior heights. The sign helper extends this to [every displacement (AE1)](../sign/all-endpoints.md). [Longitudinal tails (LT1)–(LT3)](longitudinal.md) give a weak third moment for the centered characteristic cocycle at the cube root of the height, and a weak second moment at the square root of the affordable width, under a global linear bound on horizontal variance.

The strongest [all-length estimate, (PA2)](power-all.md) gives $v(N)\geq c N^{2/3+\eta}$ for some $c,\eta>0$ and every $N\geq1$ at $t_*$. It combines the proof of (AT2) with [the bounded tests in disjoint future slabs](../sign/power.md). The separate [critical estimate, (EX2)](exact.md) gives $v(N)/N^{2/3}\to\infty$ over all lengths without using those tests. The earlier [estimate, (AT2)](two-thirds.md) gives $v(N)\geq c_\epsilon N^{2/3-\epsilon}$ for every $N$ at $t_*$ and every $\epsilon>0$. It strengthens [the fixed gain above a square root, (PH2)](beyond-half.md), [the square-root estimate, (HA2)](half.md) and [the translated interval bound, (PM2)](period.md). The earlier [critical theorem, (CR2)](critical.md) gives $\limsup_n v(n)/n^{2/3}=\infty$ for the uniform model at $t_*$. Its [endpoint input, (EN3)](endpoint.md) gives the required uniform estimates under the contrary assumption. The [work log](log.md) records the check of the inputs. A separate [grid approximation, (GR1)](grid.md) estimates a horizontal cocycle difference by finite slab data, using the ordinary mean deficit and a grid success probability.

**Theorem 1.** Proved at author level. Suppose $A\geq0$ and $0\leq\gamma<1$ satisfy
$$
 c_j\geq-A2^{(j+1)\gamma}\qquad(j\geq0)\,.
\tag{ND1}
$$
Define $K=2^\gamma A/(1-2^{\gamma-1})$. Then $d_j$ has a limit $d\in[0,\infty]$, and
$$
 d=\sup_{j\geq0}\{d_j-K2^{-j(1-\gamma)}\}\,.
\tag{ND2}
$$
The following statements hold.

1. If $d=0$ and $0<\gamma<1$, then $v(n)\leq K n^\gamma/(1-2^{-\gamma/2})^2$ for every positive integer $n$. If $d=\gamma=0$, then $v(n)\leq K(1+\log_2 n)^2$ for every such $n$.
2. If $0<d<\infty$, then
$$
 \frac d{256}\leq\liminf_{n\to\infty}\frac{v(n)}n\leq d\leq\limsup_{n\to\infty}\frac{v(n)}n\leq(1-2^{-1/2})^{-2}d\,.
\tag{ND3}
$$
3. If $d=\infty$, then $v(n)/n\to\infty$. In either case $d>0$, one has $\inf_{n\geq1}v(n)/n>0$.

**Corollary 2.** Conditional on (ND1). Let the vertex weights be i.i.d. uniform on $[0,1]$, the passage values $L(x,y)$ omit the last vertex and $g$ be their shape. Let $t_*$ be the smallest maximizer on $[0,1]$ of $g(t,1-t)+(t-1/2)^2$. In direction $(t_*,1-t_*)$ put $B(x,y)=\lim_z[L(x,z)-L(y,z)]$ and $S_n=B(0,ne_1)-n\mathbb E B(0,e_1)$. Let $\eta$ be the gain from (PA2). If (ND1) holds for some $A<\infty$ and $0\leq\gamma<2/3+\eta$, then $\inf_{n\geq1}v(n)/n>0$.

The dyadic iteration is from [R37, Theorem 1, Step 1](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md), which has [partial review](../../inputs/checks/2026-12-07-homogenization-lower-referee.md). That report uses all adjacent lengths in passing to general $n$. Compare [the two-sided equal-length result](../diffusivity/equal.md), which assumes an absolute defect bound at every integer. The change here is to write a larger dyadic length as a bounded number of copies of $n$ plus a shorter remainder. The upper bound on the remainder follows by reading the lower dyadic inequality backwards. No upper covariance estimate is required. The lower bound used in the corollary is [the fixed power gain, (PA2)](power-all.md).

## Proof of Theorem 1

**Step 1. Dyadic lengths, proved.** Set $b=2^{\gamma-1}\in(0,1)$. By stationarity,
$$
 d_{j+1}=d_j+2^{-j}c_j\geq d_j-K(1-b)b^j\,.
$$
Thus $d_j-Kb^j$ is nondecreasing, giving (ND2) since $Kb^j\to0$. For $j\leq J$ we also get $d_j\leq d_J+Kb^j$.

**Step 2. A remainder bound, proved.** Let $0\leq r\leq n\leq 2^J$. Put $C=(1-2^{-1/2})^{-1}<4$ and set
$$
 E_n=\sqrt K\begin{cases}
 n^{\gamma/2}/(1-2^{-\gamma/2})&\text{if }\gamma>0,\\
 1+\log_2 n&\text{if }\gamma=0\,.
 \end{cases}
$$
Decompose $r$ in binary and use stationarity and the triangle inequality for the $L^2$ norms of the corresponding blocks. With $n\geq1$ this gives
$$
 \sqrt{v(r)}
 \leq\sum_{0\leq j\leq\log_2 n}2^{j/2}\sqrt{d_j}
 \leq C\sqrt{n d_J}+E_n\,.
\tag{ND4}
$$
If $d<\infty$, pass to $J\to\infty$ with $r=n$ fixed. Since $E_n=o(\sqrt n)$ this proves the upper bound in (ND3), and the case $d=0$ gives part 1.

**Step 3. From a larger dyadic length to $n$, proved.** Assume $d>0$. For each integer $n\geq1$, choose $J$ with $32n\leq 2^J<64n$, and put $s=2^J/n$. Write $2^J=q n+r$ where $0\leq r<n$. Again by stationarity and the triangle inequality, (ND4) gives
$$
 \sqrt{sn d_J}\leq q\sqrt{v(n)}+C\sqrt{n d_J}+E_n\,.
$$
Since $q\leq s$, we obtain
$$
 \sqrt{v(n)/n}\geq \frac{\sqrt s-C}{s}\sqrt{d_J}-\frac{E_n}{s\sqrt n}\,.
$$
The function $(\sqrt s-C)/s$ on $[32,64]$ has its minimum at an endpoint, and the endpoint values are $(3\sqrt2-2)/32>1/16$ and $(6-\sqrt2)/64>1/16$. This proves the lower bound in (ND3), as well as divergence when $d=\infty$. The middle inequalities in (ND3) follow by taking the dyadic subsequence. A finite length $l\geq1$ with $v(l)=0$ would give $v(kl)=0$ for every integer $k\geq1$ by the triangle inequality, contradicting the positive lower limit. Thus the infimum over all lengths is positive.

## Proof of Corollary 2

**Proved under (ND1) at author level.** Existence, stationarity, moments and the contact coefficient one at this interior direction follow from [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md), using [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf) for differentiability. This direction lies outside every closed flat edge. Uniform weights are bounded with sixth moment $1/7$ and top mass zero. By [the fixed power gain, (PA2)](power-all.md) one has $v(n)\geq c n^{2/3+\eta}$. This excludes part 1 of Theorem 1 for every $0\leq\gamma<2/3+\eta$, proving the corollary.

## What remains

The estimate (ND1) for $\gamma\leq2/3$ is open. The exact [target (B4)](../../results/05-slab/proof.md) requires all positive lengths and some $0\leq\gamma<1/4$. Neither convergence of $v(n)/n$ to a finite positive constant nor a functional limit follows here. At the level of stationary sequences, [the example for equal lengths](../diffusivity/equal.md) already precludes inferring convergence from an absolute equal-length defect of order one.
