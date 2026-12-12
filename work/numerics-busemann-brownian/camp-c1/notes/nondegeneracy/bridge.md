# Prediction from the exterior of a horizontal interval

Use the uniform model at a horizontal mean $a$ in a compact interval $I\subset(1/2,\infty)$. Let $S_j=B_a(0,j e_1)-aj$ for all integers $j$, and $h(n)=\mathbb E\max_{0\le j\le n}(-S_j)$. For $N\ge1$ put
$$
 \mathcal O_N=\sigma(S_i-S_N: |i|\ge N).
$$
This observes all horizontal increments outside the interval $[-N,N]$, and also the total increment over that interval. The value $S_N$ specifies the missing height at its center relative to the observed heights.

**Theorem. Author claim pending checks.** For every $\epsilon>0$ there are $C,c>0$ uniform over $a\in I$ with
$$
 \sup_{Z\text{ measurable in }\mathcal O_N}
 \mathbb P\{|S_N-Z|\le N^{-\epsilon}h(N)\}
 \le C N^{-c}.
 \tag{NB1}
$$
Here and below a predictor $Z$ is real valued. If $N$ satisfies [the record condition (NR1)](local-records.md) for fixed $\alpha>0,C_0\ge1$, there are $C,c>0$ depending only on $\alpha,C_0,I$ with
$$
 \sup_{Z\text{ measurable in }\mathcal O_N}
 \mathbb P\{|S_N-Z|\le s h(N)\}\le C s^c
 \qquad(N^{-1}\le s\le1).
 \tag{NB2}
$$
At $t_*$ there exist $\delta,c,C>0$ such that
$$
 \sup_{Z\text{ measurable in }\mathcal O_N}
 \mathbb P\{|S_N-Z|\le N^{1/3+\delta}\}\le C N^{-c},
 \qquad
 \mathbb E\operatorname{Var}(S_N\mid\mathcal O_N)\ge c N^{2/3+2\delta}
 \tag{NB3}
$$
for all sufficiently large $N$. At all sufficiently large records $N$ as above,
$$
 \mathbb E\operatorname{Var}(S_N\mid\mathcal O_N)\ge c h(N)^2.
 \tag{NB4}
$$

The proof modifies [the tests in (NP4)](power-concentration.md) by releasing only weights inside a tube. This allows an arbitrary predictor measurable outside. The horizontal data can be computed there on the event that paths from the two extremes avoid the tube.

## Proof

**Step 1. Conditional tests inside a tube.** Use a list of records $n_1<\cdots<n_J$ as in [Step 1 of (NP4)](power-concentration.md), with $h_i=h(n_i)$ satisfying $h_{i+1}\ge L h_i$. For now the exponent and constant of the record condition are any fixed $\alpha_1>0$, $C_1\ge1$. Fix $b\in(0,1)$ small as in [Step 3 of (NP4)](power-concentration.md). Choose the heights and displacements of that proof,
$$
 H_i=q l(n_i),\qquad
 T_i=\sum_{k=1}^i H_k,\qquad z_i=\sum_{k=1}^i j_{H_k}
 \quad(0\le i\le J),
$$
using the empty sums at zero. Use the upper exception probability $b/2$ in [Step 1 of (NS1)](concentration.md) to choose $q$ and the constants in these tests. We assume $N\ge K n_J$ for a sufficiently large fixed $K$. By (NS5),
$$
 A_{H_i}\asymp h_i,\qquad w_{H_i}\asymp n_i.
$$
For large enough $L$, the heights $H_i$ grow by factors of at least two by (TU1), (TU14), since the costs grow by at least $c L$ per step. The lengths $n_i$ do as well by (PF2), (PF11). Thus (TU1), (TU15) give
$$
 |z_i-\rho T_i|\le C\sum_{k=1}^i w_{H_k}\le C' n_i,
 \qquad w_{T_J}\le C w_{H_J}\le C' n_J.
 \tag{NB5}
$$

Let $\mathcal T$ be the deterministic set of vertices $(x,r)$ with $0\le r<T_J$ and $|x-\rho r|\le N/3$. Write $\mathcal A$ for the weights outside $\mathcal T$ and $\mathcal F_i$ now for $\mathcal A$ joined with the weights on and above row $T_i$. Let $v=(z_J,T_J)$, $\mu=(a,\mathfrak b(a))$, and define
$$
 Y_i=B_a((z_i,T_i),v)-\mu\cdot(v-(z_i,T_i)),
 \qquad Z_i=(Y_{i-1}-Y_i)/h_i
 \quad(i\ge1\text{ for }Z_i).
$$
We use $Y_0,Y_J$ as well. By future measurability $Y_i$ is $\mathcal F_i$-measurable. By the cocycle identity $h_i Z_i$ is a translate of $X_{H_i}(0)$ in [20, Theorem 2](../../results/20-profile/exits.md), so $\|Z_i\|_2\le C$.

Let $\widetilde Z_i$ use a second conditionally independent draw of the weights in $\mathcal T$ in rows $[T_{i-1},T_i)$, keeping every other weight fixed. Set
$$
 G_i=\mathbb E[\min(1,|Z_i-\widetilde Z_i|)\mid\mathcal F_i].
$$
We verify
$$
 \mathbb P(G_i<2p)\le b
 \tag{NB6}
$$
for a fixed $p>0$. First consider $G_i^{\rm all}$ for two independent draws of the *whole* slab between those rows, conditioned only on weights on and above row $T_i$. The proof of (NL9) in [Step 3 of (NL1)](tails.md), with (NL11) given probability at least $1-b/2$, implies that $G_i^{\rm all}\ge4p$ outside upper probability at most $b/2$. In fact given that upper event one draw gives $X_{H_i}(0)\le-8 A_{H_i}$ with uniformly positive probability and the other gives $X_{H_i}(0)\ge-4 A_{H_i}$ with probability at least $1/2$.

Compare these two tests by drawing in simulation two entire independent slabs given the upper rows and the original exterior weights, then restoring the original exterior to both slabs. Each of the four resulting fields has product marginal on the rows at issue. By [20, (PF16)](../../results/20-profile/exits.md), (NB5) and $K$ sufficiently large, the probability that any of the four recovering paths through this slab leaves the tube on its counted rows is at most $C\exp[-c (N/n_i)^\eta]$. If all stay inside, the scores agree before and after restoration in each pair, by the maximum representation with unchanged top data. Hence $\mathbb E|G_i-G_i^{\rm all}|$ is at most this error, since conditional averaging of the original whole-slab draws gives $G_i^{\rm all}$ and that of the restored draws gives $G_i$. Take $K$ large enough for the error to be at most $pb$. Markov's inequality proves (NB6).

**Step 2. An exterior predictor.** In [Step 2 of (NP4)](power-concentration.md), the approximations in (NP6) use all weights in $[T_{i-1},T_{i+r})$, extending to infinity when $i+r=J$. The same conclusion holds with the present $Z_i,G_i$. Indeed $Z_i$ has one pin on row $T_i$, its optimizing column is within $u n_i$ of that pin except with probability at most $C e^{-c u^\eta}$, and an independent replacement at and above $T_{i+r}$ leaves in common at least $l(n_{i+r})$ rows starting at $T_i$. Apply (NR4) with $u=L^{c_2 r}$ for its exponent $c_2$, as in the proof of (NP6). For $G_i$ keep the same two draws inside the tube and the same shared exterior on this slab in the comparison. The two terms obey the identical bound by their product marginals. In particular $G_i$ is a function of the original weights at heights at least $T_{i-1}$ even though its conditioning field includes lower exterior weights.

Consequently (NP8) and (NP9) hold by the arguments in [Steps 3–4](power-concentration.md), which use only (NP5)–(NP6) and independence on disjoint row intervals. Now in Step 5 there use any $\mathcal A$-measurable predictor $Z$ in place of $y$. The comparison of two independent draws of $Y_{i-1}$ given $\mathcal F_i$ is valid since $Z,Y_i$ are measurable there and $Y_{i-1}=Y_i+h_i Z_i$. Hence the conclusion (NP4) becomes
$$
 \sup_{Z\text{ measurable in }\mathcal A}
 \mathbb P\{|Y_0-Z|\le c_* h_1\}\le C e^{-c J}.
 \tag{NB7}
$$
The order of choices is as in that proof. Fix $b$, then $q,p$ and $K$, then take $L$ sufficiently large.

**Step 3. Recovering the exterior horizontal data.** By (NB5) and (PF16), except on probability at most $C e^{-c (N/n_J)^\eta}$, the paths from $(-N,0)$ and $(N,0)$ through row $T_J$ stay strictly to the left and right of $\mathcal T$ respectively. It suffices that each has maximum deviation at most $N/2$ from its own characteristic line. By planarity and coalescence after intersection, all paths from $(i,0)$ with $|i|\ge N$ then stay outside through this row. The centered values
$$
 W_i=B_a((i,0),v)-\mu\cdot(v-(i,0))
 \qquad(|i|\ge N)
$$
are computable on this event using only $\mathcal A$. Indeed restrict each ordinary maximum with the given top data to paths avoiding the tube until first entrance, and use the restricted values. Use zero for an absent or nonfinite value. These variables are simultaneously equal to the true ones on the stated event. We have $S_N=Y_0-W_N$ and $S_i-S_N=W_N-W_i$. For any $\mathcal O_N$-measurable $Z$ use a Borel representation in the countable list of the latter differences and substitute the restricted values. Adding the restricted value of $W_N$ gives an $\mathcal A$-measurable predictor equal to $Z+W_N$ on the event. Thus
$$
 \sup_{Z\text{ measurable in }\mathcal O_N}
 \mathbb P\{|S_N-Z|\le c_* h_1\}
 \le C e^{-c J}+ C e^{-c (N/n_J)^\eta}.
 \tag{NB8}
$$


**Step 4. Choosing the lists.** For (NB1) reduce $\epsilon$ to at most one. First handle $h(N)\le N^{\epsilon/2}$. With probability at least $1-C e^{-c N^\nu}$ the recovering path from $(-N,0)$ avoids $(0,0)$ for some fixed $\nu>0$. Otherwise the horizontal increment of length $N$ equals the sum of the $N$ weights there. This has exponentially small probability of exceeding $(a+1/2)N/2$ by the uniform axis gap, whereas the increment has probability at most $C e^{-c N^\nu}$ of falling below that threshold by (PF2). Here and below the thresholds may be taken with weak inequalities. On the avoidance event no path starting at $(i,0)$ with $|i|\ge N$ meets the origin. Any such path doing so would traverse $(-N,0)$ and then follow its recovering path. As in Step 3, now taking the first entrance on row one and avoiding only the origin, each exterior predictor has a version computed without the initial weight, agreeing on the avoidance event. Since $S_N$ contains that weight as an independent additive term, the probability in (NB1) is at most $2N^{-\epsilon/2}+C e^{-c N^\nu}$.

For $h(N)>N^{\epsilon/2}$ put $\alpha_1=\kappa=\epsilon/16$, $C_1=1$, $M=\lfloor N^{1-\kappa}\rfloor$. For all large $N$ we have $N\ge K M$ and
$$
 h(M)/M^{\alpha_1}\ge c h(N) N^{-\epsilon/8}
$$
by subadditivity and monotonicity. As in [Step 6 of (NP4)](power-concentration.md), use the first crossings by $h(n)/n^{\alpha_1}$ of the levels
$$
 u_i=h(N) N^{-\epsilon/4}(2L)^{i-1}
 \le c h(N)N^{-\epsilon/8}.
$$
Each $n_i$ is a record with constant one and exponent $\alpha_1$. The first level tends to infinity and the overshoot is bounded by a factor two, giving strict ordering and $h_{i+1}\ge L h_i$. There are at least $c_\epsilon\log N$ levels. Also $N^{-\epsilon}h(N)\le c_* h_1$ for all sufficiently large $N$. Apply (NB8) with $n_J\le M$ to prove (NB1).

For (NB2) reduce the given record exponent $\alpha$ to at most one and put $\alpha_1=\alpha/2$, $C_1=1$, $v=\alpha/8$, $\kappa=v/2$. Take $M=\lfloor s^\kappa N\rfloor$. We need only treat sufficiently small $s$ and sufficiently large $N$, so $N\ge K M$ and $M\ge s^\kappa N/2$ by $s\ge N^{-1}$. Again by subadditivity and monotonicity
$$
 \frac{h(M)}{M^{\alpha_1}}\ge c s^\kappa\frac{h(N)}{N^{\alpha_1}}.
$$
Use the first crossings of
$$
 u_i=s^v\frac{h(N)}{N^{\alpha_1}}(2L)^{i-1}
 \le c s^\kappa\frac{h(N)}{N^{\alpha_1}} .
$$
Now $h(N)\ge c' N^\alpha$ by applying (NR1) at $r=1$, so $u_1\ge c' N^{\alpha_1-v}\to\infty$. The same argument gives ordered records with the required ratios and $J\ge c''\log(1/s)$. By the record hypothesis at $N$,
$$
 s^v\frac{h(N)}{N^{\alpha_1}}
 \le\frac{h(n_1)}{n_1^{\alpha_1}}
 \le C_0 \frac{h(N)}{N^{\alpha_1}}\left(\frac{n_1}{N}\right)^{\alpha_1}.
$$
Consequently $h_1\ge c s^{2v} h(N)$, so $s h(N)\le c_* h_1$ at small $s$. Apply (NB8) with $N/n_J\ge s^{-\kappa}$, proving (NB2).

As in (NP2), [17](../../results/17-variance-power/proof.md) and (PF3), (PF11) give $h(N)\ge c N^{1/3+\eta'/2}$ at $t_*$ for some fixed $\eta'>0$. Use $\epsilon+\delta<\eta'/2$ in (NB1) for (NB3), taking $Z=\mathbb E[S_N\mid\mathcal O_N]$ for the variance assertion. For (NB4) choose a small fixed $s$ making the bound in (NB2) at most $1/2$ and proceed in the same way.

## A property of process limits

Suppose at one label there are $0<\gamma<1$ and $0<c_1\le C_2$ with $c_1 N^\gamma\le h(N)\le C_2 N^\gamma$ at all lengths. In particular this holds with $\gamma=1/2$ under [22, (GT1)](../../results/22-gaussian/proof.md). For every subsequential limit $P$ in the topology of uniform convergence on compact sets of the linearly interpolated processes $-N^{-\gamma}S_{\lfloor N x\rfloor}$, every $t\ne0$, $0<r\le |t|$ and $0<s\le1$,
$$
 \sup_{Z\text{ measurable in }\sigma(P(x): |x-t|\ge r)}
 \mathbb P\{|P(t)-Z|\le s r^\gamma\}\le C s^c .
 \tag{NB9}
$$
The constants are independent of $t,r$ and the subsequence. In particular the conditional variance of $P(t)$ given these exterior values has expectation at least $c' r^{2\gamma}$.

Indeed every length is a record with exponent $\gamma$ and constant $C_2/c_1$. Test first a bounded continuous function of finitely many values at $x$ with $|x-t|\ge r$. At discrete size $N$, take the center $i_N=\lfloor Nt\rfloor$ and radius $m_N=\lfloor rN/2\rfloor$. All the tested mesh points and the origin are outside this interval for all sufficiently large $N$. Thus the data at the tested sites and at $i_N+m_N$, relative to the origin, are measurable in the translation of $\mathcal O_{m_N}$ to the center $i_N$. Subtracting the pinned value at $i_N+m_N$ turns the desired comparison into (NB2), since $h(m_N)\asymp (rN)^\gamma$. For each fixed $s>0$ the lower restriction on the relative radius in (NB2) holds eventually. Enlarge $C$ for large relative radii. Use the open event of strict error below $2s r^\gamma$ and the weak convergence along the subsequence, testing mesh points approaching the specified real arguments. This gives the claimed bound for the finite continuous tests. Approximate any real exterior predictor in probability by these tests via a countable dense set of exterior coordinates, continuity of $P$, and bounded continuous approximation for a finite-dimensional probability measure. Increasing the radius by another factor two in that passage changes only $C$. The conditional variance follows by testing the conditional mean, as all limit variables are square integrable by (PF2) and the upper growth hypothesis.

These tests bound the error of predicting a single central height. A positive error of order the square root under the additional two-sided moment bounds does not imply the adjacent covariance inequality.

