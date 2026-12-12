# A power above one half at every length

Take the independent uniform $[0,1]$ weights, passage times omitting the final vertex, shape, cocycle and direction of [the square-root estimate](../13-ranks/proof.md). In particular $0<t<1$, the function $f(t)=g(t,1-t)$ is differentiable at $t$ and
$$
 f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq1)
\tag{PH1}
$$
for some $\kappa>0$. In direction $(t,1-t)$ write $\mu=\nabla g(t,1-t)$, $S_j=B(0,je_1)-\mu_1 j$, $v(j)=\mathbb E S_j^2$.

**Theorem 1.** Proved, author claim. There are $\eta>0$ and $c>0$ such that
$$
 v(N)\geq c N^{1/2+\eta}\qquad(N\geq1).
\tag{PH2}
$$
In particular this holds at the smallest maximizer $t_*$ of $f(u)+(u-1/2)^2$ with $\kappa=1$, using [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf) for differentiability.

This proof uses [the square-root analysis, (HA3)–(HA15)](../13-ranks/proof.md), [the translated path comparison, (PM3)–(PM6)](../12-period/proof.md), and [the fixed-terminal variation estimate, (GR3)](../../checks/r04-nondegeneracy/grid.md). A shorter upper cutoff for the coalescence probability is given by [(IPM3)](../../checks/r06-idle/period.md). We use the equivalent method of translating a far terminal column. Log-concavity for a single endpoint is as in [the reward estimate (IN9)](../../checks/r05-sign/intrinsic.md). We also use the [row test, proof of (P16)](../../results/04-spread/proof.md) and the inputs from [01](../../results/01-moments/proof.md), [02](../../results/02-variance/proof.md), [03](../../results/03-exits/proof.md), [05](../../results/05-slab/proof.md), [09](../../results/09-labels/proof.md) cited at the start of the square-root analysis. All supplementary estimates used below are derived from those inputs.

The argument supposes $v(N)\leq N^{1/2+o(1)}$ on a sequence. We first use an interval of $N$ starts in a slab of height $N^{3/2+o(1)}$. It gives many deterministic terminal columns of low mean cost. Variations of the cost at a fixed terminal then control the part of a horizontal profile predicted by the upper rows. The part due to the fresh slab is bounded by comparing paths from translated starts. Together these local estimates give a tighter bound on the cost of reaching a deterministic interval of columns at a much smaller height. Applied to the original slab, this second interval improves both the cost of selecting a start before seeing the slab and the cost of translating an exceptionally high terminal score by whole periods. The original test of two paths then contradicts the assumed variance.

## Proof

**Step 1. Two scales and notation, proved under the contrary assumption.** Suppose there is a sequence tending to infinity with $v(N)\leq N^{1/2+o(1)}$. All estimates below are along this sequence. We use decimal exponents as exact rational numbers. Constants may depend on $t,\kappa$. Write
$$
 \ell=\log(2N),\quad V=\max(\sqrt N,\ell v(N)),\quad T=\lfloor NV\rfloor,
 \quad D=(NV)^{1/3},\quad J=(NV^2\ell)^{1/4}.
$$
Thus $V,D,J=N^{1/2+o(1)}$, $v(N)=o(V)$, $T=N^{3/2+o(1)}$. Take the two ranges of heights
$$
 \mathcal H=[(1-t)T/2,2T]\cap\mathbb Z,\qquad
 \mathcal M=[m_0,2m_0+1]\cap\mathbb Z,\qquad
 m_0=\lfloor N^{1.005}\rfloor.
$$
An estimate for such a range is uniform per height unless stated otherwise. We use absolute columns, $\rho=t/(1-t)$, $k_s=\lfloor\rho(s-1)\rfloor$. In a slab of height $s$ put
$$
\begin{aligned}
 R^s_x(y)&=L((x,0),(y,s-1))+\omega_{(y,s-1)}
                         -\mu_1(y-x)-\mu_2 s,\qquad y\geq x,\\
 U^s_x&=\max_{y\geq x} R^s_x(y),\qquad
 H_s(y)=-B((k_s,s),(y,s))+\mu_1(y-k_s),\\
 F^s_x&=\max_{y\geq x}\{R^s_x(y)+H_s(y)\}
       =B((x,0),(k_s,s))-\mu_1(k_s-x)-\mu_2s,\\
 q^s_x&=\mathbb E_s F^s_x,\qquad W_s=\sqrt{s}\,\ell^8.
\end{aligned}
$$
Here $\mathbb E_s$ denotes expectation over the slab with rows at or above $s$ fixed. Write $K_s(x)$ for the terminal column attaining $F^s_x$, $Y_s=\mathbb E|K_s(0)-\rho s|$, and $y_s=1+Y_s/N$. When there is no ambiguity we omit the height superscripts and subscripts. Write $\Delta_s(k)=\mu_1k+\mu_2s-g(k,s)$ as in (HA4).

In each of the two ranges and for every fixed number of consecutive periods, the error $Z$ for centered horizontal sums over integer multiples $pN$, divided by $|p|$, satisfies
$$
 \|Z\|_2\leq C D,\qquad
 \mathbb P(Z>u)\leq C N V\ell^6/u^3+C N^{-20}\quad(0<u\leq N).
\tag{PH3}
$$
The maximization uses that many periods of possible starting columns on a fixed row. This follows from (HA3) and (PM3). Only $v(N)\leq V$, $N^{1/3}\leq D\leq N$ and the indicated growth rates are needed there. We shall also use that $\mathbb P(Z>cN)$ is smaller than any inverse power for fixed $c>0$. For each $p$ this follows from (L1) of 09 at length $|p|N$. Sum over $p$ and the starting columns. The fourth moment of $Z$ is polynomially bounded, for instance by applying the maximal argument of (HA3) to squared absolute block sums and summing over starts.

We use (HA5) for ordinary rewards. The shape alternative (HA6) must hold. Otherwise (HA7) and Step 8 of that argument yield $v(N)\geq cT/N$, contrary to $v(N)=o(V)$. For $h\in\mathcal H$ use (HA8)–(HA15) with the following changes. First take $J\leq u\leq W_h$ in (HA8). The smaller slab height starts at $N^{1+o(1)}$, the number of competitors is between one and $N/2$ and $N^{2/3}/\sqrt{T\ell}\to0$. The proof of (HA9) applies. The conditional comparison (HA11) is independent of the values of $D,J$. In Step 5 of 13 integrate its rank estimate from $J$ up. The part from $J$ to $N^{2/3}$ costs at most
$$
 C y_h^{2/3}\int_J^\infty(J/u)^{4/3}\,du=3C y_h^{2/3}J.
$$
The exceptional probability contribution and the last part cost at most
$$
 C W_h D^2/N^{4/3}+C y_h^{2/3}J^{4/3}N^{-4/9}W_h^{1/3}+o(1)
 \leq N^{17/36+o(1)}y_h^{2/3}.
$$
The singleton estimate costs $N^{5/12+o(1)} y_h^{2/3}$. Consequently (HA12)–(HA15) hold with $L_0=J y_h^{2/3}$ in place of $L_*y_h^{5/7}$. The small prefactor in $V$ in 13 was used only after (HA15), in closing its displacement estimate.

For the two pairs of intervals in Step 7 of 13, write $x_+,x_-$ for the maximizers of $q_x$ in $[0,5N]$ and $[-5N,0]$ respectively, taking the least maximizer. Thus the selected starts are independent of the slab. By (HA15),
$$
 y_h\leq6+C(\sqrt{hE_0}+E_0)/N,\qquad
 E_0=J y_h^{2/3}+D+D^2 h/N^2\leq N^{1/2+o(1)}y_h^{2/3}.
$$
It follows that $y_h\leq N^{o(1)}$, since the powers of $y_h$ on the right are at most $2/3$. In particular (HA13) and (HA15) give
$$
 \mathbb E|K_h(x_\pm)-x_\pm-\rho h|\leq N^{1+o(1)},\qquad
 \mathbb E|R^h_{x_\pm}(K_h(x_\pm))|+\mathbb E|U_0^h|
       \leq N^{1/2+o(1)}.
\tag{PH4}
$$
For the absolute reward use the mean bound in (HA15), the upper bound by $U^h_{x_\pm}$ and independence of the start.

**Step 2. Fluctuations in the fresh slab, proved.** For a deterministic interval $I$ of at most $C R$ consecutive starts, set
$$
 X_I=\max_{x\in I}(F_x-q_x)^+,\qquad D_R=(R V)^{1/3}\ell^2 .
$$
We will use $N^{.82}\leq R\leq 2N$ for $h\in\mathcal H$ and $R=N^{.75}$ for $m\in\mathcal M$. The number of starts is always at least one. The estimates are translation uniform since the scores and conditional means acquire the same additive change under a change of the top reference point.

For $0<u\leq W_s$ and integer $p\geq4$, the conditional comparison of (PM6) and (HA10) gives
$$
 \mathbb P(X_I>u)\leq C\{(p D_R/u)^3+\mathbb P(\mathcal C_p)\}+C N^{-20}.
\tag{PH5}
$$
Here $\mathcal C_p$ is the event that for some $x\in I$ the maximizing paths from $x,x+pN$ intersect in the slab. For clarity, choose the optimizing path for $\max_{x\in I}(F_x-q_x)$. Given the upper rows and the weights on this path, the winning condition is decreasing outside it. For the partner starting at $x+pN$ the avoiding event above threshold $q_x+u/2$ is increasing there. Its unrestricted conditional probability is at most $1-e^{-1}+d_s$ by (HA10), where $d_s$ is the conditional probability of $\max_{x\in I}|F_x-F_{x+pN}|>u/2$. Harris's inequality and summation over candidate paths give the bound $C(\mathbb E d_s+\mathbb P(\mathcal C_p))$ just as in (HA11). The estimate for $\mathbb E d_s$ follows from the single-start bound $4p^2 V/u^2$ and the neighboring-start comparison used for (PM3). More explicitly, if a discrepancy exceeds $u/2$ at one index, the difference changes by at most $C\ell^6$ per index except with probability $O(N^{-20})$, by the one-step moment tail (M1) at both endpoints. Extend the deterministic interval to length between $R$ and $C'R$ if necessary. At least $c(1+u/\ell^6)$ indices then have discrepancy above $u/4$, since $W_s\leq R$ in the ranges specified. This gives $C p^2 R V\ell^6/u^3+C N^{-20}$, which suffices. As in (HA12), the expected excess above $W_s$ is $o(1)$ by (M3), (L1) and conditional Jensen.

For $h\in\mathcal H$ the estimate $\mathbb P(\mathcal C_p)\leq C y_h/p$ holds once $p$ is larger than a fixed constant, by monotonicity as in (PM5). We also have, with a sufficiently large fixed $C_0$,
$$
 p_0=\left\lceil C_0\sqrt{h W_h}/N\right\rceil=N^{1/8+o(1)},\qquad
 \mathbb P(\mathcal C_{p_0})\leq N^{-3/8+o(1)}.
\tag{PH6}
$$
To verify this version of (IPM3), intersection implies equality of terminals. Thus for two deterministic starts separated by at least $p_0 N/2$ the terminals agree, using the right endpoint of $I$ and the left endpoint translated by $p_0N$. One of their displacements differs from $\rho h$ by at least $p_0N/4$. For a fixed start, let a possible terminal displacement $k$ be at such a distance. Unless $k>C_2 h$, whose occurrence as an exit has any inverse power bound by (L1) as in HA Step 5, shift it toward $\rho(h-1)$ by an integer number $j$ of whole periods to within $N$ on the same side. The shifted displacement is nonnegative for large $N$. Convexity gives a reduction in $\Delta_{h-1}$ of at least half its value. By (HA4) this is at least $c j^2 N^2/h$, with $j\geq c p_0$. The errors from (HA5) can be absorbed since $p_0^2N^2/h\geq C_0^2 W_h$. To be maximizing, such a terminal requires a period error $Z\geq c p_0N^2/h=N^{5/8+o(1)}$ on the top row, using the nearest residue representatives. Apply (PH3). This proves (PH6).

For $m\in\mathcal M$, the same argument with a fixed $p=20$ gives
$$
 \mathbb P(\mathcal C_{20})\leq N^{-1.485+o(1)}.
\tag{PH7}
$$
Indeed the intervals then have length $o(N)$, and a displacement forced to exceed $8N$ in absolute deviation requires $Z\geq cN^2/m=N^{.995+o(1)}$. This holds also for a singleton.

For $h\in\mathcal H$ integrate (PH5) using the better of $p=p_0$ and the optimizing choice of $p$ for the bound $C y_h/p$. Up to a factor $N^{o(1)}$ the integrand is at most
$$
 C\min\{(D_R/u)^{3/4},\ (p_0D_R/u)^3\}
       +N^{-3/8+o(1)} .
$$
For the first term, take $p$ of order $(u/D_R)^{3/4}$ when this exceeds the required fixed constant, and the trivial probability bound at smaller $u$. Splitting the integral at $D_R p_0^{4/3}$ gives
$$
\begin{aligned}
 \mathbb E X_I&\leq N^{o(1)} D_R p_0^{1/3}+N^{3/8+o(1)},\\
 \mathbb E(X_I-z)^+&\leq C(p_0D_R)^3/z^2+N^{3/8+o(1)}\qquad(z>0).
\end{aligned}
\tag{PH8}
$$
The second estimate integrates only the $p_0$ bound. The singleton bound of HA Step 5 gives $\mathbb E|F_0-q_0|\leq N^{5/12+o(1)}$. For $m\in\mathcal M$, use $p=20$ and (PH7) in (PH5), with the trivial bound at small $u$. This gives
$$
 \mathbb E X_I\leq N^{5/12+o(1)}\qquad(|I|\leq C N^{.75}).
\tag{PH9}
$$
For either height the same upper bounds on $\mathbb E X_I$ hold for $\mathbb E\max_{x\in I}(U_x)^+$. Indeed, average over the upper rows with the slab fixed. This average of $F_x$ dominates $U_x$ by testing the ordinary maximizing column against the independent centered profile, and the average of $q_x$ is zero.

**Step 3. Many deterministic terminal columns at the large height, proved.** We record two tools used also at the smaller height.

First, if at every height $j$ in $[s,2s]$ the first entrance from zero lies at distance strictly less than $n$ from its integer median with probability at least $7/8$, then
$$
 \mathbb E\operatorname{Var}(S_n\mid\mathcal F_{2s+1})\geq c s/n\,,
\tag{PH10}
$$
where $\mathcal F_r$ denotes the rows at or above $r$. Indeed the test in the proof of (P16) of 04 uses only rows $s,\ldots,2s$, has mean zero, variance at most $Csn$ and covariance of magnitude at least $cs$ with $S_n$. The expected length hypothesis there holds by (B6). Since the test is independent of $\mathcal F_{2s+1}$ one can subtract the conditional expectation of $S_n$ before Cauchy–Schwarz. In particular if the reverse strict inequality holds in (PH10), there is a height where the lower and upper tails of probability $1/16$ are separated by at least $n$, using the median and one of its two tails.

Second, any fixed endpoint reward $R$ has log-concave distribution function by the argument of (HA10). If $\mathbb P(R\geq-A)\geq c_3>0$ and $\mathbb E R^+\leq A$ then
$$
 -\mathbb E R\leq C(c_3)A,\qquad
 \mathbb P(R<-A-u)\leq C\exp(-c u/A)\quad(u\geq0).
\tag{PH11}
$$
Here $A>0$. Indeed the distribution function at $-A$ is at most $1-c_3$ and at $2A/c_3$ at least $1-c_3/2$. Extend the secant inequality for its logarithm to the left as in (IN9) and integrate.

Apply (PH10) with $s=T$, $n=100N$. The left side is at most $v(100N)\leq10^4v(N)=o(T/N)$ by stationarity and the triangle inequality. Choose the resulting height $h\in[T,2T]$ and two thresholds $b_-,b_+$ separated by at least $100N$. At this height
$$
 \mathbb P(K_h(0)\leq b_-)\geq1/16,\qquad
 \mathbb P(K_h(0)\geq b_+)\geq1/16.
$$
Since $K_h(x_-)\leq K_h(0)\leq K_h(x_+)$, (PH4) and Markov's inequality yield deterministic ranges $\mathcal I_-$ and $\mathcal I_+$ of displacements, lying respectively at or below $b_-+5N$ and at or above $b_+-5N$, within distance $N^{1+o(1)}$ of $\rho h$. For each sign separately, with probability at least $1/32$ there is an ordinary path from zero of displacement in the corresponding range and reward at least $-N^{1/2+o(1)}$. Indeed each of the selected starts is independent of the slab, so the ordinary existence event has the same probability there as at zero. The cutoffs in the two estimates may be taken as sufficiently large fixed multiples of the bounds in (PH4), adding one if necessary.

For each integer $y$ between the two ranges use the crossing in [04, Step 5](../../results/04-spread/proof.md). By a half turn and reversal in the slab the event for $\mathcal I_-$ can be required instead for some displacement $l$ from $y-l$ to $y$. Both end weights in the slab are counted. This event and a high path from zero to some $k\in\mathcal I_+$ are increasing, so by Harris's inequality they hold together with probability at least $1/1024$. Exchanging their tails at an intersection gives
$$
 R_0^h(y)+U_{y-l}^h\geq -N^{1/2+o(1)}.
$$
The possible $y-l$ lie in an interval of length $N^{1+o(1)}$. Cover it by $N^{o(1)}$ intervals of length $N$ and use (PH8). The expected maximum positive part of $U$ there is at most $N^{13/24+o(1)}$, since $(1+.5)/3+1/24=13/24$. By Markov's inequality and (PH11) we obtain a deterministic interval of at least $80N$ consecutive displacements with
$$
 -\mathbb E R_0^h(k)\leq C N^{.55}
 \qquad\text{for every }k\text{ in that interval}.
\tag{PH12}
$$
Fix this height $h$ through Step 5.

![Two heights and the two terminal ranges](scales.svg)

At height $h$ the two tail events yield paths with displacements in disjoint ranges separated by at least $90N$. Exchanging tails gives the fixed endpoint comparison between these ranges. At height $m'$ a second use of the comparison gives $r$ displacements which fit a common terminal by shifting the starting point.

**Step 4. Short profiles and large values, proved.** Put $M_R=\max_{|i|\leq R}(-S_i)$ over integer indices. For $R\leq2N$ we have the following bound on the predicted part of the profile at height $h$:
$$
 \mathbb E\max_{|l|\leq R}|q_l-q_0|\leq C R N^{-.45}.
\tag{PH13}
$$
Choose a fixed terminal column $y$ so that $y-i$ lies in (PH12) for every $|i|\leq5N$. The nonnegative costs
$$
 d_i=F_i-R_i^h(y)-H_h(y)
$$
are nonincreasing and then nondecreasing as a function of $i$, by [the fixed-terminal comparison, proof of (GR3)](../../checks/r04-nondegeneracy/grid.md). Their expected total variation on $[-5N,5N]$ is therefore at most the sum of the expected endpoint costs, which is $O(N^{.55})$ by (PH12) and centering. Averaging over $-N\leq i\leq N$ gives some deterministic $i$ with
$$
 \mathbb E\max_{|l|\leq R}|d_{i+l}-d_i|\leq C R N^{-.45}.
$$
In fact each edge of the variation is counted at most $2\lfloor R\rfloor+1$ times. In $F_{i+l}-F_i$ the ordinary difference to the fixed endpoint uses only the slab, so its conditional expectation given the upper rows is a deterministic constant. The expectation of $F_{i+l}-F_i$ is zero. Subtracting that mean, using the last display twice and translating proves (PH13).

We have
$$
 M_R\leq X_{[-R,R]}+|F_0-q_0|+\max_{|l|\leq R}|q_l-q_0|
$$
by $F_l-F_0=-S_l$. Combining (PH8), (PH13) and the singleton estimate after (PH8) gives
$$
\begin{aligned}
 \mathbb E M_{N^{.82}}&\leq N^{.485},\\
 \mathbb E M_N&\leq N^{.56},\\
 \mathbb E(M_{2R}-c R^2/m)^+&\leq N^{.46}
 \quad(N^{.82}\leq R\leq N^{.90},\ m\in\mathcal M).
\end{aligned}
\tag{PH14}
$$
Here and below the third estimate holds for any fixed $c>0$ for sufficiently large $N$. The first estimate uses $(.82+.5)/3+1/24<.485$. For the third, the first term in the excess estimate (PH8) is at most $C(p_0D_{2R})^3m^2/R^4$, of power at most $3/8+.5+2.01-3\cdot.82+o(1)=.425+o(1)$. The predictor costs at most $C N^{.45}$.

We also need
$$
 \mathbb E(M_N-N^{.78})^+\leq N^{.40}.
\tag{PH15}
$$
For this purpose note that $\Delta_{h-1}(k)\leq C N^{.55}$ on (PH12), since $\mathbb E L\leq g$ and the additional terms are bounded. By convexity and its vanishing at $\rho(h-1)$, the same estimate holds from that point out to distance $20N$ on at least one side. Thus there is a common interval of $N$ terminal columns within $20N$ of $k_h$ that all starts $|x|\leq N$ can reach at ordinary reward at least $-C W_h$ on (HA5). Let $M^+$ be the maximum of $H_h$ on this interval. Every corresponding $F_x$ is at least $M^+-C W_h$. Conversely, by (HA4)–(HA5), (L1) and the period comparison with this interval, we have
$$
 \max_{|x|\leq N} F_x
 \leq M^++C W_h+C Z+C h Z^2/N^2
$$
except on probability $O(N^{-20})$. Here $Z$ uses the top interval as its set of starting columns. In fact a terminal with displacement $k$ costs at least $c|k-\rho h|^2/h-C W_h$ for $k\leq C_2 h$, while its upper score exceeds $M^+$ by at most $C(1+|k-\rho h|/N)Z$. Complete the square. The exits above $C_2h$ are excluded by (L1) as in HA Step 5. The resulting estimate for $M_N$ yields (PH15) by (PH3). More explicitly the relevant period thresholds start at $N^{.64+o(1)}$ for the quadratic term, so the integral for that term costs at most
$$
 N^{o(1)} (h/N^2)^{3/2} N V\,N^{-.39}=N^{.36+o(1)}.
$$
The linear term costs less by integrating the same tail from $cN^{.78}$. Above $Z=N$ and on the other exceptional events use the polynomial moment bounds and the high probability estimates from Step 1 and (M1).

**Step 5. Costs at a smaller height, proved.** For $m\in\mathcal M$ we claim
$$
 \mathbb E|R_0^m(K_m(0))|+\mathbb E|U_0^m|\leq N^{.486},
 \qquad Y_m\leq N^{.75}.
\tag{PH16}
$$
We show how the estimates for $M_R$ handle selection of the terminal column. In this step write $K=K_m(0)$ and $d=|K-k_m|$. The starting reference $k_m$ on the top row has centered height zero. Hence $F_0^m\geq R_0^m(k_m)\geq-C\sqrt{m\ell}$ on (HA5). Except on probability $O(N^{-20})$, (HA4), (HA5) and (L1) therefore imply
$$
 d\geq N^{.82}\quad\Longrightarrow\quad
 H_m(K)\geq c d^2/m,\qquad K\leq C_2m.
$$
Here $N^{1.64}/m$ has power $.635+o(1)$, strictly larger than the error power $.5025+o(1)$. Contributions of the exceptions to expected absolute values are $o(1)$. For example $|R_0^m(K)|\leq C(K+m)$ with moments from (B6), and $H_m(K)=F_0^m-R_0^m(K)$ has the needed second moment by (M1).

For $d\leq N^{.82}$ the expectation of $H_m(K)^+$ is bounded by the first estimate in (PH14), by stationarity. For successive annuli $R<d\leq2R$, $R=2^j N^{.82}\leq N^{.90}$, the contribution per annulus is at most
$$
 2\mathbb E(M_{2R}-c R^2/(2m))^+\leq 2N^{.46}
$$
excluding the preceding exceptional event. For $d>N^{.90}$ we need $H_m(K)\geq c N^{.795}$ and, since $K\leq C_2 m$, we have
$$
 H_m(K)\leq \widehat M_N+C(1+m/N) Z,
$$
where $\widehat M_N$ has the law of $M_N$ and $Z$ is a period error based in the same interval on row $m$. For nonnegative $x,y$ with $x+y\geq u$, one has $x+y\leq 2(x-u/4)^++2(y-u/4)^+$. By (PH15) the first contribution is $O(N^{.40})$. For the second use $\mathbb E(Z-v)^+\leq \mathbb E Z^2/v$ with $v=c' N^{.795}/(1+m/N)$, giving a bound of power $.215+o(1)$ by (PH3). Thus $\mathbb E H_m(K)^+\leq C N^{.485}$.

The mean of $F_0^m$ is zero, so $-\mathbb E R_0^m(K)=\mathbb E H_m(K)\leq C N^{.485}$. Also $R_0^m(K)\leq U_0^m$ and (PH9) bounds the expectation of its upper bound's positive part by $N^{5/12+o(1)}$. This proves the first estimate in (PH16). The tilted comparison of HA Step 6, now without conditioning, gives
$$
 \lambda Y_m\leq C(m\lambda^2+N^{.486})
$$
for all sufficiently small $\lambda>0$. With $\lambda=(N^{.486}/m)^{1/2}$ this implies the bound on $Y_m$.

**Step 6. A second interval of deterministic terminals, proved.** For $m\in\mathcal M$ and fixed $x$ one has
$$
 \mathbb E|F_x^m-q_x^m|^2\leq N^{.5+o(1)}.
\tag{PH17}
$$
Use the comparison with a translated partner for the conditional median $q'_x$ of $F_x^m$. The singleton comparison of [the proof of (PM6)](../12-period/proof.md) uses the median to bound both tails. With $p=20$ its discrepancy cost uses only $\mathbb E|F_x^m-F_{x+20N}^m|^2\leq400V$. The probability of sharing is bounded by (PH7). Hence
$$
 \mathbb P(|F_x^m-q'_x|>u)\leq C V/u^2+N^{-1.485+o(1)}
 \qquad(0<u\leq W_m).
$$
For the cutoff in second moment, restrict the maximization to displacements at most $C_2m$ and replace the rewards by their shape values. By (L1) and (M3) this differs from $F_x^m$ by at most $W_m/4$ except with probability smaller than any inverse power, as in HA Step 5. The same estimate applies to the conditional median outside an upper-profile event of at most twice that probability, since the replacement depends only on the upper rows. Fourth moments of $F_x^m$ and its conditional median are polynomially bounded by (M1) and the median inequality. Integrating the tail estimate against $2u$ between $1$ and $W_m$ therefore costs $O(V\ell)+o(1)$. The conditional mean minimizes the error in second moment, proving (PH17).

Set $r=\lfloor N^{.504}\rfloor$. At $m=2m_0+1$ we have $S_r=F_0^m-F_r^m$. By (PH17),
$$
 \mathbb E\operatorname{Var}(S_r\mid\mathcal F_{2m_0+1})\leq N^{.5+o(1)}
       =o(m_0/r).
$$
Thus (PH10) gives a height $m'\in[m_0,2m_0]$ at which two exterior ranges of probability at least $1/16$ are separated by at least $r$. By (PH16), each contains an ordinary path from zero within $C N^{.75}$ of the characteristic displacement and of reward at least $-C N^{.486}$ with probability at least $1/32$. The crossing and Harris comparison in Step 3 now uses (PH9) on the possible mixed starting columns, in an interval of length at most $C' N^{.75}$. It follows that for some deterministic interval $\mathcal I$ of $r$ consecutive displacements, each $k\in\mathcal I$ satisfies
$$
 \mathbb P(R^{m'}_0(k)\geq-C N^{.486})\geq c>0 .
$$
By (PH9) and (PH11) we have, for every fixed $A>0$,
$$
 \sup_{k\in\mathcal I}\mathbb P(R^{m'}_0(k)<-N^{.49})\leq C_A N^{-A}.
\tag{PH18}
$$

**Step 7. The gap between the maximum and a lower rank, proved.** For a stationary horizontal profile with increments equal to the negatives of centered cocycle increments, let $G$ be the difference between the largest and the $r$th largest value among $N$ consecutive columns. It is independent of the choice of vertical reference for the heights. We have
$$
 \mathbb E G\leq N^{.492}.
\tag{PH19}
$$
Indeed take the bottom profile $F^{m'}$ and write $a_n=\mathbb E\max_{0\leq i<n}(-S_i)$. Its maximum on $N$ columns has mean $a_N$. There are $N-r+1$ consecutive terminal columns each of which can be reached by every displacement in $\mathcal I$ from a suitable start in the given interval. For each such terminal these are $r$ distinct starts. Simultaneously all those rewards are at least $-N^{.49}$ except with probability smaller than any inverse power by (PH18). On this event the $r$th largest bottom score is at least the maximum top height on those $N-r+1$ columns minus $N^{.49}$. The heights involved have polynomially bounded second moments by (M1), since $\mathcal I$ is within $C N^{.75}$ of the characteristic at $m'$, and we can translate the starting interval to begin at zero. Therefore
$$
 \mathbb E G\leq a_N-a_{N-r+1}+N^{.49}+o(1).
$$
The sequence $a_n$ is nondecreasing and concave since
$$
 a_{n+1}-a_n=\mathbb E\left(\min_{1\leq j\leq n} S_{-j}\right)^+
$$
by stationarity of increments. Consequently $a_N-a_{N-r+1}\leq C r a_N/N$, which is sufficiently small by (PH14). This proves (PH19).

We will also need a second-moment estimate. Let $G'$ be the positive part of the maximum on the original $N$ columns minus the $r$th largest value on those columns enlarged by $2N$ on each side. Then
$$
 \|G'\|_2\leq N^{.499}.
\tag{PH20}
$$
Clearly $0\leq G'\leq G$. Apply the proof of (HA9) at $u=N^{.504}$, with the original interval translated to start at zero. The lower slab in (HA8) has height $N^{1.008+o(1)}$, and the number of starts guaranteed there is $N^{.508+o(1)}\geq r$. The only exceptional event other than (HA5) requires a period error at least $c\min(N,N^2/m)=N^{.992+o(1)}$, where $m$ is that lower slab height. Here we use the first inequality in the far-column estimate of HA Step 3, before its relaxation to $c'N^{2/3}$. Hence (PH3) gives
$$
 \mathbb P(G'>N^{.504})\leq N^{-1.476+o(1)}.
$$
The eighth norm of $G'$ is at most $C N$ by (M1) and the triangle inequality. Thus the second moment above this cutoff is $O(N^{2-1.476\cdot3/4+o(1)})$. Below it the contribution is at most $N^{.504}\mathbb E G\leq N^{.996}$. This proves (PH20).

**Step 8. Improved selection and period errors in the original slab, proved.** Return to any $h\in\mathcal H$. Let $I,I',M,q,x_*$ be as in HA Steps 3 and 4, so the maximum $M$ is on $I$ of length $N$, and $q$ is the largest conditional mean on the enlarged interval $I'$. We claim
$$
 \mathbb E M-\mathbb E F_{x_*}\leq N^{.4999}.
\tag{PH21}
$$
The maximum on $I$ exceeds the $r$th largest score there by a variable of mean at most $N^{.492}$ by (PH19). For the $r$th score minus $q$, integrate the upper tail up to $u_1=N^{.502}$ using (HA11) at rank $r$, with $|I'|\leq 11N$, and optimizing over $p$ as in HA Step 5. This costs at most
$$
 C y_h^{2/3} (N V u_1/r)^{1/3}=N^{1.498/3+o(1)}.
$$
The better rank is needed only in this range. For larger $u$, bound the upper tail of the $r$th score by that of $M$ and use (HA9) and (HA11) with the rank in (HA8). From $u_1$ to $N^{2/3}$ the final term of the probability estimate in HA Step 5 integrates to at most
$$
 C y_h^{2/3}(NV^2\ell/u_1)^{1/3}=N^{1.498/3+o(1)} .
$$
Here $u_1>J$ for large $N$ and $y_h\leq N^{o(1)}$ by Step 1. The remaining contributions in that step have powers at most $17/36+o(1)$, from $W_h D^2/N^{4/3}$ and $J^{4/3}N^{-4/9} W_h^{1/3}y_h^{2/3}$, or are $o(1)$. Since $1.498/3<.4999$ and $\mathbb E q=\mathbb E F_{x_*}$, the claim follows.

For the top profile $H=H_h$ let $M_p$ be its maximum on the period $[k_h+pN,k_h+(p+1)N)$, and let $G'_p$ be the positive gap to the $r$th largest score in the corresponding enlarged interval of five periods as in (PH20). Write $S(i,j)$ for centered cocycle differences on this row relative to the origin $k_h$. Set
$$
 Z_1=\left(\frac1r\sum_{i=0}^{N-1}\sup_{j\in\mathbb Z\setminus\{0\}}
             |S(i,i+jN)/j|^2\right)^{1/2},\qquad
 Z_2=\sup_{p\in\mathbb Z} G'_p/(1+|p|).
$$
By the single-index maximal inequality in HA Step 1, $\mathbb E Z_1^2\leq C NV/r$. By summing squares in (PH20), $\mathbb E Z_2^2\leq C N^{.998}$. For every $p$,
$$
 M_p\leq M_0+C(1+|p|)(Z_1+Z_2).
\tag{PH22}
$$
Indeed take the $r$ highest columns in the enlarged interval. Each has score at least $M_p-G'_p$. Translate each by a whole number of periods to period zero. At most five of these columns use each given residue and their translation counts have absolute value at most $|p|+2$. Averaging the absolute discrepancies and using Cauchy–Schwarz gives at most $C(1+|p|)Z_1$, while each translated score is at most $M_0$. This proves (PH22). In particular the new period error has second norm at most $C N^{.499}$.

**Step 9. Contradiction, proved.** Use again the two selected starts $x_\pm$ of Step 1. The proof of (HA14)–(HA15) requires three bounds. The expected selection cost is at most $N^{.4999}$ by (PH21). The upper error in comparing the terminal height with $M_0$ is at most
$$
 C(1+|K_h(x_\pm)-x_\pm-\rho h|/N)(Z_1+Z_2)
$$
by (PH22), with second norm $O(N^{.499})$ for the upper-row variable $Z_1+Z_2$. Finally $\mathbb E(U_0^h)^+\leq N^{5/12+o(1)}$ by the singleton estimate after (PH8). Thus we may use $L_0=N^{.4999}$, $D_0=C N^{.499}$ in that proof, obtaining
$$
 \mathbb E|K_h(x_\pm)-x_\pm-\rho h|
 \leq C(\sqrt{h E_0}+E_0),\qquad
 E_0=L_0+D_0+D_0^2h/N^2.
$$
In fact the conditional tilted estimate uses only $\mathbb E|U_0^h|\leq-\mathbb E U_0^h+C L_0$. The two other bounds just supplied give the same estimate for the mean cost as in (HA15) by conditioning and Cauchy–Schwarz. Since $h=N^{1.5+o(1)}$, $hE_0/N^2=o(1)$, so both mean displacements from the characteristic are $o(N)$. Monotonicity now gives
$$
 \sup_{h\in\mathcal H}\mathbb P(|K_h(0)-\rho h|>6N)=o(1).
$$
The path test in HA Step 8 then yields $v(N)\geq cT/N$, contradicting $v(N)=o(V)$.

This excludes every sequence with $v(N)\leq N^{1/2+o(1)}$. Therefore $\liminf_{N\to\infty}\log v(N)/\log N>1/2$. At each finite length the variance is at least $1/12$ by the independent initial weight as in 02, so (PH2) follows.

## What remains

The lower bound concerns $v(N)$ for one length at a time. It does not control the negative part of $v(m+n)-v(m)-v(n)$ in [(B4)](../05-slab/proof.md). Even a linear lower bound would still require convergence and a functional limit argument.
