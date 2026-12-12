# The two sides of a horizontal sweep

Work with the matching (SW1) of [16](../../results/16-corner/sweeps.md). Use $K$ of [(PC1)](../../results/16-corner/local.md), and let $a_h(n)=(v_h(n)-v_{h+1}(n))/2$ as in (SW11). In the formulas below the index $h$ is the height above the horizontal axis, with $h=0$ permitted. These are author claims.

Fix the moving corner at $(0,h)$. For every integer $i$ define coefficients, using the same independent walk increments and bulk for all $i$,
$$
 \begin{aligned}
 L_i&=\sup_{j<0}\{R_{h+1}(i,j)+S_j-S_0\},\
 C_i&=L((i,0),(0,h)),\
 R_i&=\sup_{j>0}\left\{R_h(i,j)-\sum_{l=1}^{j-1}A_l\right\}.
 \end{aligned}
$$
Here $R_h(i,j)$ with two arguments denotes the first-hit score defined before (SW8), and $R_i$ with no arguments is the right alternative. All inaccessible terms are $-\infty$. These coefficients ignore the local pair, exactly as in (SW10). For $i\le0$ write $u_i=L_i-C_i$, $v_i=R_i-C_i$ and $K_i=K(v_i,u_i)$. Set $v_i=+\infty$ for $i>0$ and extend $K$ by zero at either infinite coordinate. The left score is absent for $i=0$, so $u_0=-\infty$. At $h=0$ the right score is absent for every $i\le0$. Exchanging path tails as in (PC2) shows $u_i$ is nonincreasing for $i\le0$ and $v_i$ is nondecreasing on the entire line.

**Proposition 1.** Proved. For every $h\ge0$ and $n\ge1$,
$$
 \begin{aligned}
 a_h(n)&=g_h(n)+b_h(n),\\
 g_h(n)&=\sum_{i\le0}\mathbb E\left[K_i\left(R_i-R_{i+n}+L_i-L_{i-n}\right)\right],\\
 b_h(n)&=\sum_{i\le0}\mathbb E\left[\int_{v_i}^{v_{i+n}}K(a,u_i)\,da
                 +\int_{u_i}^{u_{i-n}}K(v_i,b)\,db\right].
 \end{aligned} \tag{WI1}
$$
Set the summand of $g_h$ to zero when $K_i=0$. All sums converge absolutely at each fixed $h,n$, and $b_h(n)$ is nonnegative and nondecreasing in $n$. At $h=0$ the first sum $g_0(n)$ vanishes.

For any pair of coordinates $(a,b)$ imagine the root set
$$
 \mathcal I(a,b)=\{i\le0 : v_i\le a,\ u_i\le b\}.
$$
It is an interval, possibly empty. At fixed $i\le0$, if $a\ge v_i$ let $w_i^+(a)$ be the number of indices $l\ge i$ with $v_l\le a$. If $b\ge u_i$ let $w_i^-(b)$ count the indices $l\le i$ with $u_l\le b$. Define a measure on the positive integers by
$$
 \lambda_h(E)=\sum_{i\le0}\mathbb E\left[
 \int_{v_i}^{\infty}K(a,u_i)\mathbf1_{\{w_i^+(a)\in E\}}\,da+
 \int_{u_i}^{\infty}K(v_i,b)\mathbf1_{\{w_i^-(b)\in E\}}\,db\right].
 \tag{WI2}
$$
These counts refer to widths from a specified start to the corresponding end of the interval. The integrals need no strict order of adjacent thresholds.

The measure is finite for each fixed $h$, and
$$
 \begin{aligned}
 b_h(n)&=\lambda_h([1,n]),\\
 b_h(m)+b_h(n)-b_h(m+n)
 &=\lambda_h([1,\min(m,n)])-\lambda_h((\max(m,n),m+n]).
 \end{aligned} \tag{WI3}
$$

Proof. A corner at $(k,h)$, $k\ge0$, in the comparison of the two roots $0,n$ in (SW10) can be translated by $-k$ horizontally, so the roots are $i=-k$ and $i+n$. Use (PC4) with the test $x^2/2$, applied to the uncentered difference. The two complete rows have the same mean contrast $n\mu_1$, so after summation the uncentered second-moment difference is the variance difference. The loss from this pair in the half second moment is
$$
 K_i(R_i-R_{i+n})-K_{i+n}(L_i-L_{i+n})
 +\int_{v_i}^{v_{i+n}}K(a,u_i)\,da
 +\int_{u_{i+n}}^{u_i}K(v_{i+n},b)\,db .
 \tag{WI4}
$$
Terms with coefficient $K_j=0$ are set to zero, including $j>0$. If $i+n>0$ the last integral is zero. These conventions follow directly from (PC3)–(PC4) or by the missing-alternative limits after (PC6). In the latter argument the kernel decays exponentially in the positive coordinates and is zero when a coordinate is negative. Thus factors linear in a large missing-score parameter multiplied by a kernel with that positive parameter tend to zero, and the integrals extend to the indicated infinite endpoints.

For convergence, write $l=-i\ge1$ and fix $h$. The left alternative is at least $S_i$ by using the vertical path at $i$, since $S_0=0$. By the exponential walk bound, continuity of the shape at the horizontal axis and (M3) in [01](../../results/01-moments/proof.md), $u_i\ge (\mu_1-m)l/2$ off an event of probability $O_h(e^{-c_h l})$ for sufficiently large $l$. Every finite coefficient in (WI4) has $L^2$ norm $O_{h,n}(1+l)$. For the left alternative use the length bound $l+h+1$ plus $S_i$ for its upper bound, since $S_j\le S_i$ for $j\ge i$. For the right alternative at $h\ge1$, use the score to $j=1$ as a lower bound when $i\le0$. For the upper bound, split paths at their first entrance into column zero. The weight before that entrance is at most $l+h$, and the remaining value is at most the maximum of a fixed number (depending on $h$) of rightward scores from that column with an independent walk of drift $-\mu_1$ starting at column one. These have finite moments by the large-column comparison in (SW8), with the initial column included by adding one independent $A$ to restore the missing first horizontal input, or directly by (M3) and $\mu_1>m$. The finitely many right starts $i+n>0$ cause no convergence issue. At $h=0$ only the term involving $K$ integrated in the first coordinate can remain.

The exponential kernel bound of [16, the horizontal sums](../../results/16-corner/sweeps.md) now gives absolute convergence by Cauchy–Schwarz. In (WI4) each nonzero integral for $i+n\le0$ is bounded by $C e^{-c u_i^+}$, as is the sum of the two integrals in (WI2) with the same $i$. The endpoints with $u_i=-\infty$ are handled separately by integrability of $K$ in each coordinate. Thus one may sum (WI4) over $i\le0$ and shift the index of each of the two terms using $i+n$ to obtain (WI1). The telescoping to the complete rows in (SW10) holds for second moments as well, by the same exponential control of the terms not ending to the left and the finite fourth moments at each fixed $h$.

For $a\ge v_i$ the inequality $a<v_{i+n}$ is equivalent to $w_i^+(a)\le n$. For $b\ge u_i$, $b<u_{i-n}$ is equivalent to $w_i^-(b)\le n$. The left counts are finite almost surely for finite $b$, by the exponential bound on small $u_i$ and summation. This proves the first identity of (WI3) by (WI1)–(WI2), with no issue at zero-length integration intervals. Subtracting the three measures proves the second identity.

## Interpretation and gap

At $h\ge1$ and an interior start where $K_i$ is nonzero, $L_i-L_{i-n}+R_i-R_{i+n}$ is the signed second difference of the heights from $i-n,i,i+n$ at the pair values $a=v_i$, $b=u_i$. Indeed all three alternatives then tie at $i$, the left one wins at $i-n$, and the right one wins at $i+n$. In particular $g_h$ in (WI1) weights a contrast at these ties. The term $b_h$ measures the changes while one of the two thresholds stays fixed. Further information on the tie term and the mass on the longer interval of (WI3) is required for the target lower bound in (SW12). Nonnegativity of the measure does not suffice.
