# Nearly linear variance exponents for Pareto weights

Let $\nu\in(5,6)$, and let the i.i.d. vertex law have density $\nu x^{-\nu-1}$ on $[1,\infty)$. Use the horizontal mean label $b$, cocycle $B^b$, ratio $\rho_b$ and variance $v_b(N)$ from [Lemma 12](slopeslab.md), with the extension to this range of $\nu$ explained in [Theorem 14](maximal.md). The top mass is zero and the absolute moment of order $(5+\nu)/2>5$ is finite.

**Theorem 15. Proved, author claim pending review.** There is a dense countable intersection of open sets in the horizontal mean label interval on which the supporting direction is a singleton and
$$
\limsup_{n\to\infty}\frac{v_b(n)}{n^\beta}=\infty
\quad\text{for every }\beta<\frac{6}{\nu+1}.
\tag{LC72}
$$
In particular one law with $\nu=21/4$ gives every exponent below $24/25$, and by varying the law we can approach the exponent one. This is a statement along subsequences.

More precisely, suppose $1/2<\beta\le1$ and
$$
v_b(n)\le C_0 n^\beta\quad(b\in J,\ n\ge1)
\tag{LC73}
$$
for a compact nontrivial interval $J$ of horizontal means. Then $\beta\ge 6/(\nu+1)$ and for any
$$
\gamma>\frac{\nu\beta-4}{2-\beta}
$$
there is $c>0$ such that
$$
\rho_b-\rho_{b'}\ge c (b'-b)^\gamma
\qquad(b<b',\ b,b'\in J') \tag{LC74}
$$
on each compact interval $J'$ in the interior of $J$. For $\beta=1$ this implies Hölder continuity of $f'$ with every exponent below $1/(\nu-4)$ on the corresponding compact interior ranges of directions.

## Proof

**Step 1. A local interval of labels, proved.** Assume (LC73). For $\beta<1$ fix $h\in(\beta/2,1/2)$ and $p>1$ as in [Theorem 14](maximal.md). For $\beta=1$ use $h=1/2$, $p=2$ and (LC47) with its logarithm instead. Choose a fixed real $q>1/(1-h)$.

Take an interval $[b,b']\subset J'$ of small length $s=b'-b$. Divide it into $m=\lceil200\log_2(1/s)\rceil$ cells of length $\delta=s/m$. As in Step 1 of [Theorem 13](pareto.md), a cell has mass given by the decrease of $\rho$ over it. Every mass is at least $(\delta/2)^3$ by (LC46) and the sum is bounded. Start near the middle of these cells. Repeatedly move to any of the five neighboring cells on either side with mass more than twice that of the current cell when possible. At most $4\log_2(1/s)$ moves are possible for small $s$ since $\delta=s/m$. Thus all tested cells lie inside $[b,b']$. At termination write $b_j=b_0+j\delta$, $-5\le j\le3$, for the labels around the chosen cell $[b_0,b_1]$, and put $\rho_j=\rho_{b_j}$. Then
$$
(\delta/2)^3\le w=\rho_0-\rho_1,\qquad
\rho_{-5}-\rho_3\le16w,\qquad
w\le \rho_b-\rho_{b'}.
\tag{LC75}
$$

**Step 2. Slab scale, proved.** Put
$$
N=\lfloor \delta^{-q}\rfloor,\qquad M=\delta N .
$$
For integers $T\in[N/w,2N/w]$ we have $\log T=O(\log(1/\delta))$. For $-4\le j\le2$, (LC65) for $\beta<1$ and (LC44) for $\beta=1$ give
$$
Y_{b_j}\le C N,\qquad D_{b_j}=o(M)
\tag{LC76}
$$
uniformly. In detail, $q>1/(1-h)$ ensures $(\log(2T)/\delta)^{1/(1-h)}=o(N)$ and $N^h\log^{5/2}(2T)=o(M)$. The latter is also sufficient for $\delta^{-2}\log^5(2T)=o(N)$ in the case $\beta=1$. The maximal estimate (LC64), or (LC47) at $\beta=1$, implies
$$
\mathbb P(M_{40N}^{b_j}>M)=o(1).
\tag{LC77}
$$
These estimates also hold after reflecting both spatial coordinates for a backward cocycle.

**Step 3. A single block with positive drift, proved.** We give the details where the comparison in [Theorem 13, (LC54) to (LC60)](pareto.md) uses probability bounds, to specify the one-sided maximal estimate needed here. For integer candidates $y=(u,T)$ with
$$
N/w\le T\le2N/w,\qquad \rho_1 T+wT/3\le u\le\rho_0 T-wT/3,
$$
there are at least $c N^2/w$ choices. Each start $x_i=ie_1$ with $0\le i\le l=\lfloor N/100\rfloor$ can reach $y$. In a reference field with $\omega_y$ replaced independently, (LC45) and (LC76) give (LC55) uniformly over candidate sites. In particular, except on probability $o(1)$, the $b_{-3}$ paths from all $x_i$ first enter row $T$ between columns $u$ and $u+40N$, the $b_{-1}$ paths from these starts enter at or to the right of $u$, and the backward $b_2$ path from $y$ first reaches row zero in a column at least $l$. It suffices to compare the first and last start, by ordering of entrance columns. The needed labels for the four bounds are respectively $(b_{-3},b_0)$, $(b_{-4},b_{-3})$, $(b_{-1},b_0)$ and $(b_1,b_2)$.

In place of the absolute value tests of (LC57) we need only
$$
B^{b_{-3}}(z,y)+b_{-3}j\le M,\qquad
\bar B^{b_2}(z,y)-b_2 j\le M,\qquad
\omega_y\le M
$$
in the reference field, for $z=(u+j,T)$, $0\le j\le40N$. The first left side is a translate of $-S_j^{b_{-3}}$. The second is a translate of $-S_{-j}^{b_2}$ in the reflected field. Thus (LC77) supplies both with probability $1-o(1)$ simultaneously over $j$, and the single reference weight bound also holds with probability $1-o(1)$. The two crossing comparisons (LC58) and (LC59) now give, on returning to the original field with $\omega_y>210 M$,
$$
I_i^{b_{-3}}\ge\widehat I_i^{b_{-1}}\qquad(0\le i<l).
$$
Here hats denote the reference field. The argument uses a backward crossing to bound the loss of aiming at $y$ by $203 M$ at every start, after which the added weight makes the ordinary gradients to $y$ exact. The forward crossing compares these gradients to the tilted cocycle.

Moreover the reference horizontal sum of length $l$ at label $b_{-1}$ differs from its mean by at most $\delta l$ with probability $1-o(1)$ by (LC73), since
$$
N^\beta/M^2=O(\delta^{(2-\beta)q-2})=o(1).
$$
Thus the original centered horizontal sum of length $l$ at $b_{-3}$ is at least $\delta l$ on the intersection with the large original weight event. The reference events have probability at least $1/2$ for small $\delta$ and are independent of the original weight.

Summing over candidate sites by inclusion-exclusion through pairs as in (LC61), and using Chebyshev's inequality in the original field, gives
$$
c\min\{1,N^2 M^{-\nu}/w\}
\le \mathbb P(S_l^{b_{-3}}\ge\delta l)
\le C N^\beta/M^2=o(1).
\tag{LC78}
$$
Thus for all sufficiently small $\delta$,
$$
\rho_b-\rho_{b'}\ge w\ge c N^{2-\beta}M^{2-\nu}
\ge c'\delta^{q(\nu+\beta-4)-\nu+2}.
\tag{LC79}
$$

**Step 4. Exponents and fixed labels, proved.** The exponent in (LC79) tends to $(\nu\beta-4)/(2-\beta)$ as $h$ tends to $\beta/2$ and $q$ to $2/(2-\beta)$ from above. If this limit is less than one, choose $h,q$ to give an exponent strictly below one. Then the sum of the lower bounds in (LC79) over a partition of a fixed nontrivial interval $J'$ into equal small cells diverges, since $\delta\asymp s/\log(1/s)$. This contradicts bounded total variation of $\rho$. This argument also covers a nonpositive exponent. Therefore $\beta\ge6/(\nu+1)$. With this restriction, for any strictly larger exponent $\gamma$ than the limit, choose $h,q$ giving an exponent strictly between the limit and $\gamma$. Equation (LC79) yields (LC74) for small $s$, absorbing the logarithm. For larger $s$ use monotonicity and the uniform lower bound on a subinterval of fixed small length.

For the Hölder assertion, take any two interior directions with horizontal mean labels in $J'$ and different labels $b<b'$. Choose the two labels a quarter and three quarters of the way between them. Their chosen contact ratios lie between the ratios of the two original directions, even if the latter belong to nontrivial contact intervals. Equation (LC74) at these inner labels bounds the original label difference by $C$ times the difference of the original ratios to power $1/\gamma$. The ratio $t/(1-t)$ is Lipschitz on the compact direction range and the change from $b$ to $f'(t)$ is Lipschitz by the inequalities before (LC42). This proves the assertion.

Finally for each $\beta<6/(\nu+1)$ with $\beta>1/2$ and every integer $C_0>0$, the set of labels with the bounds (LC73) at that individual label is closed, by $L^2$ continuity of the increments as in [Theorem 13, Step 4](pareto.md). It has empty interior by the result just proved. Remove the union of these closed sets over positive integers $C_0$ and rational $\beta$ in this range, together with the countably many labels of nonsingleton contact sets. The dense countable intersection that remains satisfies (LC72). A nested rational interval choice as in Theorem 13 fixes a deterministic direction if desired.

The proof relies on the Pareto lower tail probability at large positive weights. It does not give (LC72) for bounded weights, a lower bound at every length, a linear lower bound for any fixed $\nu>5$, or the Brownian limit.
