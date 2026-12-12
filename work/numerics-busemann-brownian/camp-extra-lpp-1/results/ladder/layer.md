# The gain in a layer of independent reference pairs

Use the independent pair $(X,Y)$ and its update $(\widehat X,\widehat Y)$ in [the ladder calculation (LD1)](../densities/ladder.md), with any fixed $a>0$. Write $P_0,P_1$ for their laws and $P_\theta=(1-\theta)P_0+\theta P_1$ for $0\leq\theta\leq1$. Write $p_\theta$ for the density. For $0\leq\theta<1$ the mark of a pair is
$$
 m_\theta(x,y)=\frac{D(x,y)}{p_\theta(x,y)},\qquad
 D(x,y)=\int_0^\infty(p_1-p_0)(x-u,y-u)\,du\,,
$$
set equal to zero for zero denominator. The mean increments in the two coordinates are $m_X=1/2+a/\sqrt{12}$ and $m_Y=1/2+a^{-1}/\sqrt{12}$. At each $0\leq i\leq h$ sample an independent pair $(X_i,Y_i)$ from $P_\theta$. Define
$$
 a_i=\sum_{j<i}(Y_j-X_j),\qquad b_i=a_i+Y_i=a_{i+1}+X_i
$$
with the sum starting at zero. For deterministic finite scores $M_0,\ldots,M_h$ write $Q_i=M_i+b_i$, $J=\arg\max_i Q_i$, and $M^*=\max_i Q_i$. The maximizer is unique almost surely by the pair densities. Let $\mathbb E_\theta$ denote expectation over these pairs.

**Theorem 2. Proved at author level under the recorded inputs.** For every $q\geq1$ there are constants $C_q(a)<\infty$ such that for every $h\geq0$, every array of scores and $0\leq\theta<1$,
$$
 \mathbb E_\theta |m_\theta(X_J,Y_J)|^q\leq C_q(a)(1-\theta)^{1-q}\,.
 \tag{LN10}
$$
Suppose $h\geq2$ and for every $j$ there is a $k\in[1,h-1]\cap\mathbb Z$ with $|k-j|\leq1$ and
$$
 \min(M_{k-1},M_k,M_{k+1})\geq M_j-2\,.
 \tag{LN6}
$$
Then there is $c(a)>0$ independent of the scores, $h$ and $\theta$ such that
$$
 c(a)\leq -\frac{d}{d\theta}\mathbb E_\theta M^*
 =\mathbb E_\theta m_\theta(X_J,Y_J)\leq C_1(a).
 \tag{LN7}
$$
The conclusions hold conditionally for random scores independent of the pairs. In particular (LN6) holds for the point-to-point scores from a single origin to all vertices of level $h$ in its quadrant, using any weights in $[0,1]$ and omitting the terminal weight.

This is a local statement for the independent reference boundary. In [the centered interpolation](interpolation.md) the difference $m_X-m_Y$ is matched to the specific Busemann direction in the question. The strict inequality (LN7) shows why one has to remove a drift in this application. Even matching that difference does not make the reference boundary stationary.

We use [the mark formulas (LM2)–(LM6)](../densities/marks.md), including the density comparison in their proof, and [the near-maximum count (LN1)–(LN2)](near.md). Nonnegativity of the integrated kernel is [the ladder calculation (LD4)–(LD5)](../densities/ladder.md). Only uniform control after maximization and the positive lower bound under (LN6) are new here.

## Proof

**Step 1. A changed law at the selected index. Proved.** By (LD1) and (LD2) the difference $Y_i-X_i$ has the same nonconstant law for all $\theta$, with support unbounded on both sides. The pairs have a common exponential moment bound by their geometric counts. Thus (LN1) and (LN2) apply with constants independent of $\theta$. By (LM2) it suffices to prove (LN10) for $q=1$. Since $|D|\leq C p_0$ by Step 2 of Proposition 4 in [the mark calculation](../densities/marks.md), we have
$$
 \mathbb E_\theta |m_\theta(X_J,Y_J)|
 \leq C\sum_{i=0}^h \mathbb P(J^{(i)}=i),
$$
where $J^{(i)}$ is the new maximizer after replacing just pair $i$ by a fresh independent pair $(X_i',Y_i')$ of law $P_0$. Let $r$ be the integer part of $\max(X_i+Y_i,X_i'+Y_i')$. Every score changes by at most $2(r+1)$. Thus on $\{J^{(i)}=i\}$ one has $Q_i\geq M^*-4(r+1)$. Also the old or the new pair has sum at least $r$. For the old one use (LN2) at $w=0$. For the new one use independence from all the old scores, the exponential tail and (LN1) at $q=1$. The sum over $i$ in the displayed bound, restricted to each $r$, costs at most $C(1+r)^2 e^{-c r}$ with constants depending on $a$. This proves the claim by summation.

**Step 2. Positivity of the kernel at interior arguments. Proved.** Write $\nu,K_\nu,K$ as in (LD3)–(LD4). Then
$$
 K(x,y)>0\qquad (x>0,\ y>0).
 \tag{LN8}
$$
For a proof let $R(v)=\mathbb P(H>v)$ for the ladder height $H$. By Step 3 of [the ladder calculation](../densities/ladder.md), $R$ is convex on $[0,1]$ and at most $1-v$. The mean of $H$ is $1/\sqrt{12}<1/2$, so the upper bound is strict somewhere. By convexity there exist $\delta,c>0$ such that $R(v)\leq1-(1+c)v$ on $[0,\delta]$. For small $x>0$ formula (LD9) gives
$$
 \lambda_\nu(x,x)=x(1-x)-\int_0^x R(v)^2\,dv
 \geq c x^2-(1+c)^2 x^3/3>0\,.
$$
Hence $K_\nu(x,x)>0$ on a positive interval starting at zero. This continuous kernel is nonnegative everywhere by (LD4) and its proof. The independent geometric sums $A,B$ in (LD1) each charge every open subinterval of $(0,\infty)$, since $H$ has positive density on $(0,1)$ already from the first step. The convolution $K=\mathcal L(A,B)*K_\nu$ is therefore strictly positive at each point with positive coordinates. This proves (LN8), and continuity gives a positive minimum on every compact subset of the open quadrant.

**Step 3. Two alternatives near the winner. Proved.** Use (LM6) and condition at each index $k$ on all other pairs. For $0<k<h$ put
$$
 l_k=\max_{i<k}(M_i+b_i-a_k)-M_k,\qquad
 r_k=\max_{i>k}(M_i+b_i-a_{k+1})-M_k.
$$
These thresholds do not depend on pair $k$. They arise by removing the shifts $-Y_k$ at the left and $-X_k$ at the right relative to $b_k$. At the boundary indices the missing threshold is $-\infty$. The conditional mark formula (LM3) and the zero marginal integrals in (LM2) give
$$
 -\frac{d}{d\theta}\mathbb E_\theta M^*
 =\mathbb E_\theta m_\theta(X_J,Y_J)
 =\sum_{k=1}^{h-1}\mathbb E_\theta K(r_k,l_k).
 \tag{LN9}
$$

By (LN2), with probability at least $1/2$ all pairs at distance at most two from $J$ have $X_i+Y_i\leq L$, for a sufficiently large $L=L(a)\geq1$. On this event apply (LN6) at $j=J$. The resulting $k$ has both $k-1$ and $k+1$ in range. Since $|b_k-b_j|\leq 2L$, maximality gives $M_k\leq M_j+2L$. Taking the neighboring columns in the definitions of $l_k,r_k$ shows
$$
 l_k\geq M_{k-1}-M_k+X_{k-1},\qquad
 r_k\geq M_{k+1}-M_k+Y_{k+1}.
$$
The two thresholds are at least $-2-2L$. They are at most $2+3L$ since all the scores are at most $M_j+b_j$, $M_j-M_k\leq2$, and both $a_k,a_{k+1}$ differ from $b_j$ by at most $3L$. In particular, if $A_k$ denotes the event consisting of the following bounds, then $\sum_{k=1}^{h-1}\mathbb P_\theta(A_k)\geq1/2$,
$$
 M_{k-1},M_{k+1}\geq M_k-2-2L,\qquad
 l_k,r_k\leq2+3L,\qquad X_i+Y_i\leq L\quad (i=k-1,k+1).
$$

For each fixed $k$ replace pairs $k-1$ and $k+1$ by independent fresh pairs of the same law. Require $X'_{k-1},Y'_{k+1}\in[5+2L,6+2L]$ and $Y'_{k-1},X'_{k+1}\leq1$. This has probability at least $c_L>0$ uniformly in $\theta$. For $P_0$ this follows by the product and positivity of both densities on $(0,\infty)$, and for $P_1$ by (LD1) and the positive density of the difference on each side of zero. On $A_k$ the new thresholds are at least three by the neighbor test and at most $C_L$ by the original upper bounds, since only two bounded pairs have changed. The new field has the original law. By (LN8) and nonnegativity,
$$
 \mathbb E_\theta K(r_k,l_k)\geq c_L\mathbb P_\theta(A_k)
       \min_{3\leq r,l\leq C_L}K(r,l).
$$
Sum in $k$ to prove the lower bound in (LN7). The upper bound is Step 1.

Finally take an optimizing path ending at any chosen column $j$ on level $h$ and follow it up to level $h-2$, say to column $i$. From there all three columns $i,i+1,i+2$ are reachable. Each path earns between zero and two on the last two steps. Thus (LN6) holds with $k=i+1$.

## Scope

The selected mark has a positive mean under the condition on the scores. It can have either sign. A sign for the covariance of its differences with centered block sums does not follow from (LN7).
