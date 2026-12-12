# A spatial bound for the correction at a growing cutoff

Keep the notation of [Theorem 1](gap.md) for the uniform model at a direction with (PA1). Let $I_i=B(ie_1,(i+1)e_1)$, $X_i=I_i-a$. Write $A_h,w_h$ for the ordinary cost and width at horizontal mean $a$, $\Lambda(D)=A_{m(D,a)}$ as in [20, (PF1)](../20-profile/proof.md).

**Theorem 2. Author claim.** For $0<\lambda<1/\rho$, $0<\tau<1$, some $C,B<\infty$ and all positive integers $m,l,D$ with $l\le\lambda m$,
$$
 \sum_{\substack{i\ge0\\D\le i+l<2D}}
 \left|\operatorname{Cov}(X_i,H^-_{m,l}+V_l)\right|
 \le C p^\tau \log^B(2D)\,\frac{\Lambda(D)^2}{D},
 \qquad p=\min(1,\sqrt{l/m}).
 \tag{WE6}
$$
Consequently, **conditional only on** $E|H_n-an|\le C_0\sqrt n$ for every $n\ge1$ at this direction, for $l\le\lambda m$,
$$
 |\operatorname{Cov}(H_n,H^-_{m,l})+\operatorname{Cov}(H_n,V_l)|
 \le C p^\tau\log^{B+1}(2n+2l)\qquad(n\ge1).
 \tag{WE7}
$$
In particular a failure of (WE7) for every choice of constants at one fixed $\lambda,\tau$ implies $\limsup_n\operatorname{Var}(H_n)/n=\infty$.

The comparison in Theorem 1 localizes the change from the last candidate to a correction involving just a few vertical edges. To estimate its covariance with the horizontal edges, translate both tests together. Use one height well above $l$, with width a logarithmic factor below $D$. The independent regions for the two tests give a negligible conditional covariance. For the two predictors we use the absolute variation upon replacing the upper field, [(VC3)](../../checks/r24/variation.md) with [the check](../../checks/helper-10b.md). No condition on the growth ratio of $\Lambda$ is needed.

## Proof

**Step 1. A local function of vertical edges.** We can replace $H^-_{m,l}+V_l$ in (WE6) by $Z_{m,l}$, by the same conditioning as in (WE2). Use horizontal translations indexed by $k$. Put $J_{k,h}=B((k,h),(k,h+1))$, and $Z_k$ equal to the same deterministic function of $(J_{k,h})_{0\le h<l}$ as $Z_{m,l}$ is of $(J_{0,h})_{0\le h<l}$. For an integer $L\ge1$ use the approximation
$$
 Z_k^L=E_G\max_{0\le d\le\min(l,L)}
    \left\{\sum_{h=l-d}^{l-1}(J_{k,h}\wedge L)-Q_d^*\right\},\qquad Q_0^*=0 .
$$
Here $Q_d^*$ is integrated in its ordinary joint law, independently of the displayed edges. The resulting deterministic function of the last $\min(l,L)$ edges is bounded between zero and $C p(1+L)^4$ and has coordinate Lipschitz constants at most $C p(1+L)^2$ for nonnegative arguments. Indeed on $\{Q_1^*>L^2\}$ it is zero before averaging and otherwise the maximum is at most $L^2$ with coordinate Lipschitz constants one. Apply (WE1). Moreover
$$
 \|Z_k-Z_k^L\|_2\le C p^\tau e^{-c L^\delta}
 \tag{WE8}
$$
with some $\delta>0$. Discarding the more distant terms costs the tail of (WE5). Clipping has cost at most $Z_k$ on the event of a clipped coordinate. Apply (WE2) at $q=4$, Cauchy–Schwarz and [01, (M1)](../01-moments/proof.md).

Assume $l<2D$, since otherwise the sum is empty. Fix $L=\lceil\log^{B_0}(2D)\rceil$ large enough in exponent that the error in (WE8) is at most $C p^\tau D^{-20}$. The power $B_0$ can be enlarged for the run estimate below. We take $D$ sufficiently large throughout. Bounded $D$ follow from (WE2) and unit moments.

**Step 2. A single height and the two predictors.** Fix $B_1$ sufficiently large, set $r=\lfloor D/\log^{B_1}(2D)\rfloor$, and let $T=m(r,a)$, $A=A_T$, $W=w_T$. By [20, Step 1](../20-profile/proof.md) and (PF2),
$$
 r\le W\le C r,\qquad A\le C\Lambda(D).
$$
As in Step 3 of Theorem 1, $w_h\le C(h^3\log(2h))^{1/4}$, so $T>4D$ for all large $D$. The widths $w_{T-j}$ are comparable with $W$ and $A_{T-j}\le C A$ for $0\le j\le2D$ by [19, (TU1)](../19-tilts/basic.md) and [(TU14)–(TU15)](../19-tilts/height.md). Write $U_T$ for the conditional expectation given rows at least $T$.

For each interval $I$ of at most $4D$ integer columns,
$$
 \begin{aligned}
 \left\|\sum_{i\in I}|U_T X_i|\right\|_2&\le C(D/W) A,\\
 \left\|\sum_{k\in I}|U_T Z_k^L-E Z_k^L|\right\|_2
       &\le C p(1+L)^4 (D/W) A .
 \end{aligned}
 \tag{WE9}
$$
Replace the rows at and above $T$ independently, using primes for the new increments. Conditional on the original upper field the primed observables have their original marginal laws. Thus it suffices by conditional Jensen to bound the same sums of absolute changes. The first follows by covering $I$ by intervals of at most $W$ sites and using (VC3).

For the second, denote the horizontal increment from $(k,h+1)$ by $I_{k,h+1}$. Recovery gives
$$
 J_{k,h}=\max_{j\ge0}
 \left\{\sum_{u=0}^j \omega_{(k+u,h)}
              -\sum_{u=0}^{j-1} I_{k+u,h+1}\right\}.
$$
This is the first upward move of a recovering path. Except on probability at most $C D^{-50}$ all these formulas for both environments, $k\in I$ and $l-\min(l,L)\le h<l$, attain their maxima with $j\le L$. Use (M1) and a sufficiently large $B_0$. On this event
$$
 \sum_{k\in I}|J_{k,h}-J'_{k,h}|
 \le L\sum_{i\in I+[0,L]}|I_{i,h+1}-I'_{i,h+1}|.
$$
The right side has second norm at most $C L (D/W)A$ by (VC3) at height $T-h-1$ above the indicated row. Sum over at most $L$ rows and apply the coordinate Lipschitz bound. On failure use the uniform bound on $Z_k^L$ and its copy. This proves (WE9).

**Step 3. The conditional covariance.** Put $c_0=\min(1,\rho)$. Take $K=[0,\lfloor c_0 D/16\rfloor]$ in integer coordinates, and let $I$ be the set of all $k+i$ for $k\in K$ and $i\ge0$ with $D\le i+l<2D$. It is an interval of at most $4D$ columns when nonempty. For $j\in I$, $k\in K$ and $l-\min(l,L)\le h<l$,
$$
 j-(k-\rho h)\ge c_0D-|K|-\rho L\ge c_0D/2
$$
for large $D$. The separation remains at least $c_0D/3$ if one takes either endpoint of each edge and the corresponding transverse coordinate $x-\rho y$.

Below row $T$ retain sites within $c_0D/10$ in transverse coordinate of the horizontal edge endpoints for the first family, and within $c_0D/10$ of the vertical edge endpoints for the second. Use separate independent replacement weights on each discarded region and leave the rows at and above $T$ unchanged. The resulting families are independent given the upper rows. Each has its correct conditional law. For a given tested edge the increment agrees with the original if the recovering paths from both its endpoints up to row $T$ in both environments stay in the retained region. Indeed their scores to the common top profile then give the comparison in both directions. By [(PF16)](../20-profile/exits.md), $w_{T-j}\asymp W$ for $0\le j\le2D$, and a union bound, all tested increments agree outside probability
$$
 C D(1+L)e^{-c(D/W)^\delta}\le C D^{-60}
$$
by choosing $B_1$ sufficiently large. Thus for every $j\in I,k\in K$,
$$
 \big|\operatorname{Cov}(X_j,Z_k^L)
     -\operatorname{Cov}(U_T X_j,U_T Z_k^L)\big|
 \le C p(1+L)^4 D^{-20}
 \tag{WE10}
$$
by comparing the two products, using the uniform bound for $Z_k^L$ and second moments of the original and replaced $X_j$.

**Step 4. Sum over translates.** By horizontal stationarity each summand with $Z_0^L$ on the left of (WE6) is represented $|K|$ times in the full list of absolute covariances over $I\times K$. Sum (WE10) and use Cauchy–Schwarz with (WE9) on the product of the two sums of absolute centered projections. After division by $|K|\ge c D$ this costs at most
$$
 C p(1+L)^4 (D/W)^2 A^2/D+C p(1+L)^4 D^{-19}.
$$
Include (WE8) and use the bounds at the beginning of Step 2. This proves (WE6). Under the indicated first moment bound, [20, (PF14)](../20-profile/proof.md) gives $\Lambda(D)\le C\sqrt D$. Sum (WE6) over dyadic $D\le n+l$ for (WE7). Finally bounded $\limsup_n\operatorname{Var}(H_n)/n$ would imply the first moment hypothesis by Cauchy–Schwarz and finite second moments. $\square$
