# The cost of horizontal translations above many rows

Let the weights on $\mathbb Z^2$ be independent uniform variables on $[0,1]$. Write $g$ for the last-passage shape, $t$ for the smallest maximizer of $g(s,1-s)+(s-1/2)^2$ on $[0,1]$, and $B$ for the Busemann limit in direction $(t,1-t)$. The initial weight is counted. Put
$$
 I_j=B((j,0),(j+1,0)),\qquad \mu=\mathbb E I_0,\qquad
 S(a,b)=\sum_{j=a}^{a+b-1}(I_j-\mu)\,.
$$
For $h\geq1$ let $U_h$ act on functions of the environment by replacing $\omega_{i,j}$ with $\omega_{i+1,j}$ on every row $j\geq h$. Let $\mathcal F_T$ be the sigma field of the weights at heights at least $T$ for $T\geq0$. Set
$$
 A_T(a,b)=\mathbb E[S(a,b)\mid\mathcal F_T],\qquad
 C_T(m,n)=\mathbb E[A_T(0,m)A_T(m,n)],\qquad C=C_0\,.
$$
For a finite multiset $D$ of positive integers define $Q_D=\prod_{h\in D}\frac{1+U_h}{2}$, with one factor per occurrence. Equivalently, at each cut $h$ toss an independent fair coin and translate the rows at heights at least $h$ by one column on heads. Take the average over all the coins. The translations commute, so their order is immaterial. For a countable multiset use the limit over finite submultisets specified below.

**Proposition 1. Proved at author level.** Let $0\leq\eta<1/8$, $K\geq1$ and $q>3$. Suppose that $D$ has at most $K H^\eta$ entries in $[H,2H)$ at every $H=1,2,4,\ldots$. There is a finite $c(q,\eta)$, depending also on the fixed law and direction, such that for every $T\geq0$ and all integers $m,n\geq1$, with $r=\min(m,n)$,
$$
 \left|C_T(m,n)-\mathbb E[(Q_D A_T(0,m))(Q_D A_T(m,n))]\right|
 \leq c(q,\eta)K r^{4\eta}\log^{2q+1}(2r)\,.
 \tag{EX1}
$$
For infinite $D$, each averaged variable is the $L^2$ limit obtained by keeping cuts of height at most $M$ and sending $M$ to infinity.

**Corollary 2. Proved at author level.** Fix $0\leq\eta<1/16$, $4\eta<\gamma<1/4$ and $K\geq1$. Let $T=\lceil(m+n)^\gamma\rceil$ and choose any multiset $D=D(m,n)$ satisfying Proposition 1. The existence of a finite $A$ such that $C(m,n)\geq-A(m+n)^\gamma$ for all positive integers $m,n$ is equivalent to the existence of a finite $A'$ such that
$$
 \mathbb E[(Q_D A_T(0,m))(Q_D A_T(m,n))]\geq-A'(m+n)^\gamma
 \quad(m,n\geq1)\,.
 \tag{EX2}
$$
The same equivalence holds with $T=0$.

The inputs are the moment and direction statements of [01](../../main/results/01-moments/proof.md), the stopped maximum and localization in [05](../../main/results/05-slab/proof.md), and the ordered exits in [07](../../main/results/07-variation/proof.md). The explicit power $4\eta$ uses the recorded R31 estimate exactly as in 07, Step 2. The [registry](../../inputs/RESULTS.md), [coalescence check](../../inputs/checks/2026-12-06-coalescence-exit-part-2-referee.md) and [delta check](../../inputs/checks/2026-12-06-coalescence-exit-delta-check.md) give its status. The differentiability input of 01 is [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of version 1](https://arxiv.org/pdf/2611.33433v1).

For one cut, comparing two terminal profiles bounds the change of a block by charges at its two endpoints. For high cuts a stronger estimate comes from the expected number of distinct ordered exits. The operator which averages the two choices of a shift incurs the product of the two changes in the covariance. The resulting cost can be summed over the heights using the shorter block alone.

## Proof of Proposition 1

**Step 1. Endpoint bound, proved.** Write $\ell_h=\log(2h)$. Let $a_j=B((j,h),(0,h))$ be the top profile and $b_j=a_{j+1}$. These are the two boundary data before and after $U_h$, up to a constant. With $L$ omitting the terminal weight, set
$$
 G(x,j)=L((x,0),(j,h-1))+\omega_{j,h-1}\qquad(j\geq x)\,.
$$
Let $u_x,v_x$ be the maxima of $G(x,j)+a_j$ and $G(x,j)+b_j$, with maximizing columns $K_a(x),K_b(x)$. The representation and uniqueness in [05, Step 2](../../main/results/05-slab/proof.md) apply to both data since each uses a stationary boundary independent of the lower slab. Write $z_x=u_x-v_x$ and $w_j=a_j-b_j\geq0$. Then
$$
 w_{K_b(x)}\leq z_x\leq w_{K_a(x)},\qquad
 (1-U_h)S(x,b)=z_x-z_{x+b}\,.
 \tag{EX3}
$$
The inequalities follow by using the other maximizer as a competitor.

For every $D_0>0$ there is a finite $C(q,D_0)$ such that $L_0=C(q,D_0)\ell_h^q$ satisfies
$$
 \sup_{x\in\mathbb Z}\mathbb E[z_x^2\mathbf1_{\{z_x>L_0\}}]\leq C(q,D_0)h^{-D_0}\,.
 \tag{EX4}
$$
Indeed the displacement $R=K_a(x)-x$ has moments $\mathbb E R^p\leq C_p h^p$ for every $p\geq1$ by [05, (B6)](../../main/results/05-slab/proof.md). For $R\leq h^2$, bound the left side by the sum of $\mathbb E[w_{x+j}^2\mathbf1_{\{w_{x+j}>L_0\}}]$ for $0\leq j\leq h^2$. By [01, (M1)](../../main/results/01-moments/proof.md) with exponent $1/q<1/3$, this costs at most $C(h^2+1)\exp(-c L_0^{1/q})$, which is sufficient for a large enough constant. For $R>h^2$ and $p>2$, Cauchy–Schwarz and the moment bound give
$$
 \sum_{j>h^2}\mathbb E[w_{x+j}^2\mathbf1_{\{R=j\}}]
 \leq C_p h^{p/2}\sum_{j>h^2}j^{-p/2}\leq C'_p h^{2-p/2}\,.
$$
Choose $p>2D_0+4$.

**Step 2. Ordered exits, proved using the recorded R31 rate.** Let $p_h$ be the probability that starts at $0,1$ first enter row $h$ at different columns. We use [07, (O9)](../../main/results/07-variation/proof.md), namely $p_h\leq C h^{-1/4}\ell_h$. The ordered-exit inequality [07, (O7)](../../main/results/07-variation/proof.md) bounds $\sum_{x=0}^{M-1}|z_x-z_{x+1}|$ by the total variation of $w$ restricted to a strictly increasing list of columns from the two ranges of $K_a,K_b$ over $0\leq x\leq M$. Each map is nondecreasing by planarity and uniqueness, so the expected size of the list is at most $2+2Mp_h$. Every selected column appears at most twice in the variation and belongs to $[0,M+R']$, where $R'=\max(K_a(M),K_b(M))-M$. Thus truncating $w$ at $L_0$ gives
$$
 M\mathbb E|z_0-z_1|
 \leq 2L_0(2+2Mp_h)+2(M+1)\mathbb E[(w_0-L_0)^+]
   +2\|w_0\|_2\sum_{j\geq1}\mathbb P(R'\geq j)^{1/2}\,.
$$
The left side uses stationarity of output differences. The last sum is finite at fixed $h$, uniformly in $M$, by (B6) with $p=4$. Divide by $M$ and take the limit. With $D_0=3$ and $L_0$ enlarged if needed, (M1) gives
$$
 \mathbb E|(1-U_h)S(x,b)|\leq b\mathbb E|z_0-z_1|
 \leq C_q b\ell_h^{q+1} h^{-1/4}\,.
$$
By (EX3) both $z_x$ and $z_{x+b}$ are nonnegative. On the event that their maximum is at most $L_0$ the squared difference is bounded by $L_0$ times the absolute difference. On its complement use (EX4) on the larger endpoint. Using (EX4) also for the unconditional second moment gives
$$
 \|(1-U_h)S(x,b)\|_2^2\leq C_q \ell_h^{2q}\min\{1,b h^{-1/4}\ell_h\}\,.
 \tag{EX5}
$$
The term $O(h^{-3})$ is absorbed since $b\geq1$. Every $U_h$ preserves the product law and maps $\mathcal F_T$ onto itself for every $T$, so it commutes with conditional expectation on $\mathcal F_T$. Hence (EX5) holds also with $A_T$ in place of $S$.

**Step 3. Summing the costs, proved.** Use the real $L^2$ inner product. For $Q_h=(1+U_h)/2$ there is the identity
$$
 \langle f,g\rangle-\langle Q_h f,Q_h g\rangle
 =\tfrac14 \langle(1-U_h)f,(1-U_h)g\rangle\,,
$$
because $U_h$ is an isometry. For finite $D$ insert the factors one at a time. They are commuting contractions and commute with each $1-U_h$. Thus the absolute change is bounded by a quarter of the sum, with multiplicities, of $\|(1-U_h)f\|_2\|(1-U_h)g\|_2$. By (EX5), with $f=A_T(0,m)$, $g=A_T(m,n)$, the bound is at most
$$
 C_q K\sum_{H=1,2,4,\ldots} H^\eta\log^{2q}(2H)
 \min\{1,r^{1/2}H^{-1/8}\log^{1/2}(2H)\}\,.
$$
For $H\leq r^4$, use $H^\eta\leq r^{4\eta}$ and count $O(\log(2r))$ terms. For $H>r^4$ use the second entry and sum the geometric decay with exponent $1/8-\eta>0$. This contributes at most $C(q,\eta) K r^{4\eta}\log^{2q+1/2}(2r)$, proving (EX1) for finite multisets.

For each fixed block the sum of $\|(1-Q_h)A_T\|_2$ over $h\in D$ is finite by (EX5) and $\eta<1/8$. Telescoping using the contractions gives $L^2$ convergence, so (EX1) passes to countable $D$.

## Proof of Corollary 2

Proved. By [05, (B1) and (B3)](../../main/results/05-slab/proof.md), $|C-C_T|\leq c T$ for every integer $T\geq1$. At the indicated ceiling this costs at most $2c(m+n)^\gamma$. At zero it costs nothing. The remainder in (EX1) has order at most $(m+n)^\gamma$ because $4\eta<\gamma$.

## What remains

The signs in (EX2) are unknown. At one row, [08, (S1) to (S3)](../../main/results/08-sign/proof.md) give a bounded negative correction after averaging. They do not give an almost sure constant bound for that correction. The translations in (EX1) preserve the law of each horizontal profile. They leave dependence between disjoint intervals in the same upper profile. The cost estimate alone cannot give (EX2).
