# An all-length lower bound in terms of the change of the mean near the chosen direction

Take i.i.d. uniform vertex weights on $[0,1]$, $f(z)=g(z,1-z)$ for the shape with the terminal weight omitted, and $t$ the smallest maximizer of $f(z)+(z-1/2)^2$. Use the Busemann limit $B^z$ in direction $(z,1-z)$ at each deterministic label $z$ used below. Write
$$
 \mu(z)=f(z)+(1-z)f'(z),\qquad
 a(r)=\mu(t)-\mu(t+r),\qquad b(r)=\mu(t-r)-\mu(t)
$$
for $0<r<\min(t,1-t)$. For $m,n\geq1$, $N=m+n$, define
$$
 C(m,n)=\operatorname{Cov}\big(B^t(-me_1,0),B^t(0,ne_1)\big)\,.
$$
All constants may depend on the law and $t$. The inputs on cocycles are [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](https://arxiv.org/pdf/2611.33433v1) for differentiability. The quantitative entrance bound is [the triple estimate (TC1)](../triple/sharp.md), at $t$ only. This input derives its own exponent from 01. We keep the first-entrance comparison in [07](../../main/results/07-variation/proof.md) at its stated scope.

**Theorem 12. Proved at author level using (TC1).** Fix $0<\alpha<1$, $\beta>2$ and
$$
 0<\delta<\min\{(1-\alpha)/6,(\beta-2)/4\}\,.
$$
Let $h=N^{-\beta}$, $\theta=N^{-\alpha}$ and put
$$
 a=a(h),\quad b=b(h),\quad A=a(h+\theta),\quad B=b(h+\theta),\quad D=A+B\,.
$$
There are $N_0$ and $K<\infty$ depending only on the fixed parameters, the law and $t$ such that for every $m,n\geq1$ with $N\geq N_0$,
$$
 \frac{C(m,n)}{mn}\geq AB-D(D-a-b)-K N^{-\delta}\,.
 \tag{SH33}
$$
In particular, if $C(m,n)<0$, the variation of the mean in the two outer intervals of angular length $\theta$ must satisfy
$$
 D-a-b\geq \frac{AB-K N^{-\delta}}{D}\,.
 \tag{SH34}
$$
By [Theorem 1, Step 1](proof.md), $a,b>0$.

**Corollary 13. Conditional.** Suppose that for some $c>0$ and $0<\zeta<\log(4/3)/\log 2$,
$$
 a(r)\sim c\,|\log r|^{-\zeta},\qquad b(r)\sim c\,|\log r|^{-\zeta}
 \qquad (r\downarrow0)\,.
 \tag{SH35}
$$
Then $C(m,n)\geq c_1 mn(\log N)^{-2\zeta}$ for all sufficiently large $N=m+n$, with a single $c_1>0$ independent of the lengths. In particular [05, (B4)](../../main/results/05-slab/proof.md) would hold even with $\gamma=0$ under (SH35). There is no assertion that the uniform shape satisfies (SH35).

The difference from [Corollary 2](proof.md) is that the outer derivative variation can be a fixed fraction of the total variation, and there is no restriction on the shorter length. The argument first replaces that block by an average of its translates at a small cost against the longer block. It then bounds the two block averages between the outer means with a small error. The signs of the two nonnegative discrepancies at the inner labels give (SH33). The error is for the normalized covariance and does not settle the target if the variation of the mean has a regular power law.

## Proof of Theorem 12

**Step 1. Translation of the shorter block. Proved.** Write
$$
 H_z(i,j)=\frac{1}{j} B^z(ie_1,(i+j)e_1)\qquad (j\geq1)\,.
$$
By stationarity $2C(m,n)=v(m+n)-v(m)-v(n)$ for $v(j)=\operatorname{Var} B^t(0,je_1)$. Thus we can assume $m\leq n$. Put
$$
 \lambda=(1+\alpha)/2,\quad \rho=(1-\alpha)/2,\quad k=\lceil N^\lambda\rceil,
 \quad
 \bar H_z=\frac1k\sum_{r=0}^{k-1} H_z(-m-r,m)
          =\frac1m\sum_{i=1}^m H_z(1-i-k,k)\,.
 \tag{SH36}
$$
The second identity exchanges the two finite sums of increments. Define
$$
 X=\bar H_t-\mu(t),\qquad Y=H_t(0,n)-\mu(t).
$$
By additivity and [01, (M1)](../../main/results/01-moments/proof.md), for each $r$ the $L^2$ norm of $H_t(-r,n)-H_t(0,n)$ is at most $C r/n$. The centered shorter averages have bounded $L^2$ norm. Applying stationarity to each product with both starts shifted by $-r$ and using Cauchy–Schwarz, we obtain
$$
 \left|\mathbb E[XY]-\frac{C(m,n)}{mn}\right|\leq C k/n\leq C' N^{-\rho}\,.
 \tag{SH37}
$$
Choose $d_0>0$ with $2d_0<\min(t,1-t)$ and increase $N_0$ to keep all labels below in $[d_0,1-d_0]$. All normalized averages at those labels have bounded moments of every fixed order uniformly by (M1) and Jensen's inequality.

**Step 2. Clipping at the outer means. Proved.** Set $s=t+h$, $u=t-h$ and let
$$
 U=H_t(0,n)-H_s(0,n),\qquad V=\bar H_u-\bar H_t\,.
$$
These are nonnegative with respective means $a,b$. Write
$$
 P=Y+A-U=H_s(0,n)-\mu(t+h+\theta),\qquad
 Q=B-X-V=\mu(t-h-\theta)-\bar H_u\,.
$$
For $x^+=\max(x,0)$ and $x^-=(-x)^+$, we claim
$$
 \mathbb E\big[P^-+Q^-+(Y-B)^++(-A-X)^+\big]
 \leq C N^{-\rho/3}\sqrt{\log(2N)}\,.
 \tag{SH38}
$$

Take $\tau=\theta N^{-\rho/3}/4$. For each $\sigma\in\{-1,1\}$ some deterministic $z=t+\sigma(h+w)$ with $0\leq w\leq\theta/2$ satisfies
$$
 |f'(z+\sigma\tau)-f'(z)|\leq C\tau/\theta\,.
$$
Indeed the integral of the absolute difference over $w$ is at most $\tau$ times the full variation of $f'$ on $[d_0,1-d_0]$ by monotonicity. Use [Corollary 2, (SH6)](proof.md) at that $z$, with outward increment $\tau$. The derivation of (SH6) uses only that $z$ and $z+\sigma\tau$ stay in the compact label interval, that $\tau$ is small, and that the two test vertices are chosen on the specified side of $z$. It applies here for each fixed $N$ with constants uniform in $N$. For $j=k,n$, $j\tau\geq N^\rho N^{-\rho/3}/8$, so uniformly in $i$,
$$
 \mathbb E|H_z(i,j)-\mu(z)|\leq C N^{-\rho/3}\sqrt{\log(2N)}\,.
$$
The same bound holds for $\bar H_z$ by the second representation of (SH36). For $\sigma=1$ the chosen averages are below their counterparts at $s,t$, and their means are at least $\mu(t+h+\theta)$. This controls $P^-$ and $(-A-X)^+$. For $\sigma=-1$ the chosen averages are above their counterparts at $u,t$, with means at most $\mu(t-h-\theta)$. This controls $Q^-$ and $(Y-B)^+$ and proves (SH38).

**Step 3. Collision of the two inner discrepancies. Proved.** We show that
$$
 \mathbb E[UV]\leq C_\delta N^{-\delta}\,.
 \tag{SH39}
$$
For a single edge on row zero put $U_j=(B^t-B^s)(je_1,(j+1)e_1)$ and $V_j=(B^u-B^t)(je_1,(j+1)e_1)$. For every integer $T\geq1$, $l\geq1$ and $0<\epsilon<1$, the proof of [Theorem 3, Step 2](occupation.md) gives
$$
 \mathbb E[U_l V_0]\leq
 q\,\mathbb E^\times\sum_{r=1}^T\mathbf 1_{\{g_r=l\}}
 +C_\epsilon\min(1,l p_T)^{1-\epsilon}\,.
 \tag{SH40}
$$
Here $q=ab\Delta$ is the flux of [Theorem 1](proof.md), $\mathbb P^\times$ is the law of the two real levels sampled in a crossing rectangle at the origin, $g_r$ is their gap on row $r$, and $p_T$ is the probability of distinct first entrances at row $T$ from $0,e_1$ for label $t$. In that proof use Hölder's inequality with the bounded $1/\epsilon$ moment of $U_l V_0$ in place of Cauchy–Schwarz. No angle estimate for $u,s$ is used in (SH40). The crossing law may depend on $N$, and its only use below is that each $g_r$ takes one value.

For each summand of the second representation of (SH36), every edge of its length $k$ block lies to the left of every edge in $[0,n)$. There are at most $k$ ordered edge pairs at any fixed distance, and all distances are at most $N+k\leq2N$. Summing (SH40), dividing by $kn$ and then averaging in $i$ proves
$$
 \mathbb E[UV]\leq Tq/n+C_\epsilon\min(1,2Np_T)^{1-\epsilon}\,.
$$
By [Theorem 1, Step 1](proof.md), $q\leq C h$ using boundedness of $a,b$. By [the triple estimate (TC1)](../triple/sharp.md), $p_T\leq C T^{-1/3}$. Set $\nu=3(\beta-2)/4$ and $T=\lceil N^{3+\nu}\rceil$. The terms before the power have bounds
$$
 Tq/n\leq C N^{-(\beta-2)/4},\qquad 2Np_T\leq C N^{-(\beta-2)/4}\,.
$$
Taking $\epsilon$ small in terms of $\delta$ proves (SH39).

**Step 4. The signs. Proved.** The exact identity is
$$
 (B-X)(Y+A)=VU+Q(Y+A)+VP\,.
$$
Here $Y+A\geq -P^-$ and $Y+A\leq D+(Y-B)^+$, while $0\leq V\leq D+(-A-X)^++Q^-$. Hence
$$
 (B-X)(Y+A)\leq VU+D(Q^++P^+)
       +|Q|\big((Y-B)^++P^-\big)+P^+\big((-A-X)^++Q^-\big)\,.
$$
Each product in the last two terms has expected value at most $C_\delta N^{-\delta}$. Indeed, for the factor $R\geq0$ from (SH38) and a factor $W$ with all bounded moments, Hölder gives
$$
 \mathbb E[R|W|]\leq(\mathbb ER)^{1-\epsilon}
          (\mathbb E[R|W|^{1/\epsilon}])^\epsilon
          \leq C_\epsilon(\mathbb ER)^{1-\epsilon}\,.
$$
Use $\delta<\rho/3$ and choose $\epsilon$ sufficiently small. The means of $P,Q$ are $A-a,B-b$, and $D$ is bounded uniformly. Thus (SH38) and (SH39) imply
$$
 AB-\mathbb E[XY]\leq D(D-a-b)+C_\delta N^{-\delta}\,.
$$
Now (SH37) proves (SH33), and division by $D>0$ gives (SH34).

## Proof of Corollary 13

**Step 1. Choice of radii. Proved under (SH35).** Choose $\alpha<1$ sufficiently close to one and $\beta>2$ sufficiently close to two that $r_0=(\alpha/\beta)^\zeta>3/4$. Then
$$
 A\sim B\sim c(\alpha\log N)^{-\zeta},\qquad
 a\sim b\sim c(\beta\log N)^{-\zeta}\,.
$$
Consequently $AB-D(D-a-b)\sim c^2(\alpha\log N)^{-2\zeta}(4r_0-3)$. Every positive admissible $\delta$ makes $N^{-\delta}=o((\log N)^{-2\zeta})$. Apply Theorem 12. The finitely many remaining lengths have finite covariance, as required for the conditional conclusion.

## Scope

The variation of the mean at the given uniform direction is not known here to satisfy (SH35) or any lower growth estimate strong enough for the right side of (SH33) to be positive at all large lengths. If $\mu$ varies linearly to leading order on both sides of $t$, then $a+b=o(D)$ in this choice of radii, so $AB-D(D-a-b)$ itself is negative. The additive error in (SH33) is also much larger than $(m+n)^\gamma/(mn)$ at comparable lengths in the range $0\leq\gamma<1/4$. Thus the unconditional all-length lower bound is open.
