# The covariance martingale with common lower levels

Let $W$ be the independent uniform vertex weights on $\mathbb Z^2$ and let $B$ be the point-to-point Busemann limit at $(t,1-t)$, where $t$ is the least maximizer of $g(u,1-u)+(u-1/2)^2$ for the last-passage shape $g$. Omit the terminal weight from each passage value. Write $\ell(z)=z_1+z_2$ and $v(r,i)=(i,r-i)$. For $m,n\geq1$ put
$$
a=-me_1,\qquad b=0,\qquad c=ne_1,\qquad N=m+n,\qquad
X=B(a,b),\qquad Y=B(b,c),\qquad C(m,n)=\operatorname{Cov}(X,Y).
$$
Use the moment, recovery and identification properties from [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), together with [TC1, TC2 and their proof](../triple/sharp.md). The form of the martingale calculation is that of [RW1, Steps 1 and 2](../row/proof.md), with the order of exposure changed to increasing levels.

For each site $z$ use a pair of environments with law $\mathbb P_z^*$. Share all weights on levels below $\ell(z)$ and on its own level at columns less than $z_1$. At $z$ take two values $u,v$ with density $12(\min(u,v)-uv)$ on the unit square. At the remaining sites use independent copies of the weights. The pairs at different sites are independent. Each marginal has density $6W_z(1-W_z)\leq3/2$ relative to the ordinary product law. Let $Q^j_z(x)$ be the indicator that the recovering path from $x$ in copy $j$ passes through $z$. Set
$$
 U_z=Q^1_z(a)-Q^1_z(b),\qquad V_z=Q^2_z(b)-Q^2_z(c).
$$

**Proposition 1. Proved at author level under the cited inputs.** One has
$$
 C(m,n)=\frac1{12}\sum_{z\in\mathbb Z^2}\mathbb E_z^* U_z V_z,\qquad
 \sum_z|\mathbb E_z^* U_z V_z|<\infty .
 \tag{UC1}
$$
For every real $0\leq d<1/3$ there is a finite $C_d$ independent of $m,n$ such that
$$
 \sum_{\ell(z)\geq0}(1+\ell(z))^d
 \mathbb P_z^*(U_z=-1,\ V_z=1)\leq C_d N^{3+3d}.
 \tag{UC2}
$$
In particular the negative part of each of these derivative products arising when the two paths from $b$ hit $z$ is summable even with the indicated weight. The second negative part arises when the paths from $a,c$ hit $z$ in copies one and two respectively but the paths from $b$ in both copies avoid $z$. Equation (UC2) does not treat this case. No separate absolute summability of the other three events with $|U_zV_z|=1$ is needed in (UC1).

## Proof

**Step 1. Increasing levels, proved.** Reveal $W$ in increasing levels and within a level in increasing columns. For $z=v(r,i)$ let $\mathcal G_z^-$ consist of the levels below $r$ and the columns strictly below $i$ on level $r$, let $\mathcal G_z^+=\mathcal G_z^-\vee\sigma(W_z)$, and write $D_zX=\mathbb E[X\mid\mathcal G_z^+]-\mathbb E[X\mid\mathcal G_z^-]$. Orthogonal projections give
$$
 C(m,n)=\sum_z\mathbb E[D_zX\,D_zY].
$$
For each level the sigma fields at the two column limits yield the projections before and after revealing that level. At the two level limits the projections are expectation and identity. These statements follow first for functions of finitely many weights, then by density in $L^2$. The sums of squared norms are the respective variances, which gives absolute convergence by Cauchy–Schwarz.

For fixed other weights the increments have Lipschitz versions in $W_z$. As in [TC3, Step 8](../triple/sharp.md), take the maximum to a level strictly above all three starts and $z$ with boundary heights relative to a common reference on that level. Each height is a finite maximum of affine functions of slopes zero or one with the boundary independent of $W_z$. Its derivative is the corresponding path indicator at almost every $W_z$. Thus the difference of incidences gives the derivative of either increment. Integrating over unrevealed sites commutes with these derivatives almost everywhere by boundedness and the fundamental theorem of calculus. For two Lipschitz functions of a uniform variable, the covariance is the double integral of their derivatives at $u,v$ times $\min(u,v)-uv$. This follows by representing each function by the integral of its derivative against an upper tail indicator plus a constant. Apply this formula conditionally on $\mathcal G_z^-$ to the two predictions given $\mathcal G_z^+$. The two integrations over unrevealed sites are independent. This gives $\mathbb E[D_zX\,D_zY]=\mathbb E_z^*U_zV_z/12$.

**Step 2. Intersection of the two basins, proved.** Work at $z=0$ under $\mathbb P_0^*$. Define
$$
 h_s^j(i)=B^j(v(-s,i),0),\qquad H_s(i)=\max(h_s^1(i),h_s^2(i))\quad (s\geq0).
$$
Both initial profiles are independent of all strictly lower levels, and each value at zero is zero. The common lower weights give
$$
 H_s(i)=W_{v(-s,i)}+\max(H_{s-1}(i),H_{s-1}(i+1))\qquad(s\geq1).
$$
Let $J_s^j$ be the interval of columns whose paths in copy $j$ reach zero from level $-s$. Then $J_s=J_s^1\cap J_s^2$ is exactly the interval whose maximizing path for $H$ reaches zero. Indeed the payoff for reaching zero is identical for both profiles, and every other terminal is tested at its larger payoff. If either marginal chooses another terminal, its payoff strictly beats that of zero whenever zero is reachable. Marginal uniqueness follows by absolute continuity. In case of a tie between unmarked terminals choose the leftmost maximizing successor, consistently at all sites. This choice does not affect membership in the interval. In particular for every original marked site all maximizing successors are marked, with strict preference over any unmarked successor.

Put $A_s=\#J_s$ and $p_s^*=\mathbb P_0^*(A_s>0)$. We claim
$$
 \sum_{s\geq0}(1+s)^d\mathbb P_0^*(1\leq A_s\leq k)
 \leq C_d k^{2+3d}\qquad(k\geq1,\ 0\leq d<1/3).
 \tag{UC3}
$$
Here are the details of applying [TC2, Steps 1 and 3–7](../triple/sharp.md). The interval is contained in $[-s,0]$, known strictly before the fresh weights at level $-s$. Its size increases by at most one per step and zero is absorbing. Domination by the first marginal gives $p_s^*\leq(3/2)p_s\leq C(1+s)^{-1/3}$ by (TC1). There is no need for a mean width identity for the intersection. The exterior height bound (TC6) for $H_s$ follows by taking the maximum of the two marginal bounds. In (TC9) the absolute difference for $H_s$ is bounded by the larger marginal difference, so its exceptional probability is at most three times the original bound by the two density estimates.

To detail the remaining use of (TC2), fix $R\geq k$ and $R<H\leq2R$. Write $N_{R,H}=\#\{R<s\leq H:1\leq A_s\leq k\}$. Take $b_{R,k}$ as in (TC9) and $M=k\lceil D_0 k^2 b_{R,k}^2\rceil$. The argument of (TC10) yields
$$
 \mathbb P_0^*(A_H>0,\ N_{R,H}\geq rM)
 \leq C_q p_R^*(1+r)^{-q}+C R^{-6}
 \qquad(q>0,\ r=0,1,\ldots).
 \tag{UC4}
$$
Indeed ignore $rM$ visits and select the same successive disjoint $k$-level blocks beginning at visits, up to $M/k$ blocks. Change all original weights at marked sites during these blocks by (TC11). The independent fresh levels are common to both profiles, so (TC12) applies to their joint law conditional on all higher data, with at most $2kM$ changes. The proof of a probability at most $(\sqrt 3/2)^{M/k}$ of completing the selection with fewer than half the blocks good is unchanged, since the interval at selection is known before the selected fresh levels. Both initial profiles are unchanged. Apply (TC13) to the recursion for $H_s$. The strict comparison of marked and unmarked successors above suffices even if unmarked successors tie. Thus all original marked sites remain marked, and heights outside the enlarged interval are unchanged. A surviving original path gains at least $(2^{-18}/4)\sqrt{M/k}$ through the completed blocks when at least half are good. This forces size greater than $k$ on survival from the last selected time onward, by (TC6) and (TC9) with $D_0$ large. The image of $\{A_H>0,N_{R,H}\geq(r+1)M\}$ therefore lies in $\{A_H>0,rM\leq N_{R,H}<(r+1)M\}$ except for probability $C R^{-6}$. The ignored visits are unchanged, and the enlarged interval can create no visits on survival. The conditional density argument (TC14) and its scalar recurrence give (UC4), using $p_R^*$ in place of $p_R$.

For dyadic $R\geq k^3$ use (UC4) at $H=R+jM\leq2R$ as in (TC16). If there were at least $rM$ visits for $r\geq2$, at such a grid time no more than $M$ steps before the last visit the interval was alive and at least $(r-1)M$ visits had occurred. Summing the resulting bounds, capped by $p_R^*$, gives
$$
 \mathbb E_0^* N_{R,2R}\leq C_q M p_R^*(1+R/M)^{1/q}+C R^{-4}\qquad(q>1).
$$
There is no lower bound needed for $p_R^*$. For each $\nu>0$ one has $k^3\leq M\leq C_\nu k^3(R/k^3)^\nu$ since $b_{R,k}=1$ for $k\geq R^{1/6}$ and $b_{R,k}=\log^4(4R)$ otherwise. Multiply by $(1+2R)^d$, take $\nu+1/q<1/3-d$, and sum the geometric bounds over $R\geq k^3$. For $R<k^3$ use $R p_R^*$ for the mean number of visits. These bounds and the first two times give (UC3).

**Step 3. The middle path, proved.** For $0\leq r<n$, use $\mathbb P_z^*(Q_z^1(b)=1)\leq (3/2)\mathbb P(Q_z(b)=1)$ and sum over $z$ of level $r$, at cost at most $3/2$. For $r=n+s$ translate the construction of Step 2 to each $z$ of level $r$. On $\{U_z=-1,V_z=1\}$ the maximizing path for the maximum of the two normalized profiles reaches $z$ from $b$ and avoids it from $a,c$. At level $n$ their three positions are ordered in the column interval $[-m,n]$ by planarity and the common rule for ties. In particular the path from $a$ enters level zero at column at most zero, and both paths from $a,b$ enter level $n$ at columns at most $n$. The middle position belongs to the basin of $z$ on level $n$ while both outer ones lie outside it. Thus this basin is nonempty, has size at most $N$ and has leftmost column in $[-m,n]$.

The law of the translated basin relative to column $z_1$ is that of $J_s$ under $\mathbb P_0^*$, by translation of the exposure rule. For each realization of $J_s$ of size in $[1,N]$ there are at most $N+1$ choices of the column shift placing its leftmost member in $[-m,n]$. Consequently
$$
 \sum_{\ell(z)=n+s}\mathbb P_z^*(U_z=-1,V_z=1)
 \leq(N+1)\mathbb P_0^*(1\leq A_s\leq N).
$$
Use $(1+n+s)^d\leq 2^d((1+s)^d+n^d)$ and (UC3) at $d$ and at zero. This proves (UC2).

## Absolute convergence before cancellation

**Theorem 2. Proved at author level.** With $v(k)=\operatorname{Var} B(0,ke_1)$,
$$
 \sum_z \mathbb E_z^* |U_z V_z|\leq13440\sqrt{v(m)v(n)}\leq13440\ v(1)mn.
 \tag{UC5}
$$
For $F_s=\mathbf1_{\{X>s\}}$, $G_t=\mathbf1_{\{Y>t\}}$, let $K_z(s,t)=\mathbb E[D_zF_s\,D_zG_t\mid\mathcal G_z^-]$. At every $z$,
$$
 \iint_{\mathbb R^2} \mathbb E|K_z(s,t)|\,ds\,dt
 =\frac1{12}\mathbb E_z^* |U_z V_z| .
 \tag{UC6}
$$
In particular all four events with $|U_zV_z|=1$ are summable separately without a level weight. The argument below needs neither (TC1) nor (TC2). It uses the predictable sign of a threshold change as in [the stopping argument, Step 2](../triple/stopping.md). For a general square-integrable real variable it bounds the sum of squared distances between its conditional laws before and after exposing coordinates.

### Proof

**Step 1. A functional of a probability law, proved.** For a probability measure $\mu$ on $\mathbb R$ with finite second moment define
$$
 q_\mu(t)=
 \begin{cases}
 \mu((t,\infty)),&t\geq0,\\
 \mu((-\infty,t]),&t<0,
 \end{cases}
 \quad M_\mu=\int |x|\,d\mu(x),\qquad
 D(\mu,\nu)=\int_\mathbb R|q_\mu(t)-q_\nu(t)|\,dt.
$$
Thus $D$ is the integrated absolute difference of distribution functions, unchanged by translating both laws by a common constant. Put $\psi(u)=u-u^{3/2}$ for $u\in[0,1]$ and
$$
 \mathcal B(\mu)=\int_\mathbb R(|t|+M_\mu)\psi(q_\mu(t))\,dt
 +16\operatorname{Var}_\mu |x|.
$$
By $\psi(u)\leq u$, $\int q_\mu=M_\mu$ and $\int|t|q_\mu=\frac12\int x^2\,d\mu$, we have
$$
 0\leq\mathcal B(\mu)\leq(35/2)\int x^2\,d\mu(x).
$$
The midpoint inequality we need is
$$
 \mathcal B((\mu+\nu)/2)-\tfrac12(\mathcal B(\mu)+\mathcal B(\nu))
 \geq D(\mu,\nu)^2/128.
 \tag{UC7}
$$
Write $q=q_\mu$, $p=q_\nu$, $M=(M_\mu+M_\nu)/2$, $\delta=M_\mu-M_\nu$. If $M=0$ the two laws are both concentrated at zero. Otherwise, since $\psi''(u)=-3/(4\sqrt u)$ for $u>0$, the scalar midpoint difference is at least
$$
 \psi((q+p)/2)-(\psi(q)+\psi(p))/2\geq
 (3/32)(q-p)^2/\sqrt{\max(q,p)}.
$$
Use zero for a vanishing denominator and continuity at zero. Since $\max(q,p)\leq\min(1,2M/|t|)$ away from zero,
$$
 \int_\mathbb R \frac{\sqrt{\max(q,p)}}{|t|+M}\,dt\leq8.
$$
Indeed on $|t|\leq2M$ the cost is at most four, and the integral of $\sqrt{2M}|t|^{-3/2}$ on the complement is four. Cauchy–Schwarz therefore bounds the integral of the midpoint difference with weight $|t|+M$ below by $3D(\mu,\nu)^2/256$. The extra term from the distinct first moments is
$$
 -\frac{\delta}4\int_\mathbb R(\psi(q)-\psi(p))\,dt\ \geq -|\delta|D(\mu,\nu)/4
$$
since $|\psi'|\leq1$. The variance term contributes $4\delta^2$. Completing the square proves (UC7).

For any mixture of laws $\mu_\theta$ of finite mean second moment, $\mathcal B(\mathbb E_\theta\mu_\theta)\geq\mathbb E_\theta\mathcal B(\mu_\theta)$. To verify this, midpoint concavity gives the inequality for equally weighted mixtures of $2^j$ laws. Form these mixtures from independent samples of $\theta$. Their first and second moments converge almost surely to those of the full mixture, and their $q(t)$ converge almost everywhere by the strong law and Fubini. The integrals defining $\mathcal B$ converge on bounded $t$ intervals by dominated convergence. For tails $|t|>R\geq1$ the integral is bounded by $(1+M_\mu)\int_{|x|>R} x^2\,d\mu(x)$ for the sampled mixture $\mu$. Apply the strong law at all integer $R$, then send $R$ to infinity. The sampled averages of $\mathcal B(\mu_\theta)$ converge by the second-moment bound. This gives the stated Jensen inequality.

**Step 2. Conditional laws, proved.** Let $Z$ be any square-integrable real variable in the weight field, centered by its mean. For any sigma field $\mathcal G$ write $\mu_{\mathcal G}$ for its conditional law. For each $z$, given $\mathcal G_z^-$ let $\mu_u$ be its conditional law with $W_z=u$, and let $u,v$ be independent fresh uniforms. The law $\mu_{\mathcal G_z^-}$ is the conditional mean of $(\mu_u+\mu_v)/2$. Jensen's inequality followed by (UC7) gives
$$
 \mathbb E D(\mu_u,\mu_v)^2
 \leq128\,\mathbb E[\mathcal B(\mu_{\mathcal G_z^-})-\mathcal B(\mu_{\mathcal G_z^+})].
$$
The expectations include the revealed weights and any fresh uniforms. Conditional Jensen makes the expected functional nonincreasing under refinement. Summing over any finite ordered set of sites therefore costs at most $128\mathcal B(\mathcal L(Z))$, where $\mathcal L(Z)$ denotes the ordinary law. By translation invariance of $D$ this yields also for uncentered $Z$,
$$
 \sum_z\mathbb E D(\mathcal L(Z\mid\mathcal G_z^-,W_z=u),
                         \mathcal L(Z\mid\mathcal G_z^-,W_z=v))^2
 \leq2240\operatorname{Var} Z .
 \tag{UC8}
$$

**Step 3. Conditional threshold signs, proved.** For $Z=X,Y$ denote the distance at $z$ in (UC8) by $D^Z_z(u,v)$. For each fixed realization of the other weights, the height of a start $x$ relative to a common higher reference is a maximum of an avoiding score and $L(x,z)+u+\lambda$, the through-site score. The continuation term $\lambda$ is common to every reachable start. Omit impossible competitors. For a difference of two such heights $Z$ with starts $x,y$, the score difference $d_z=L(x,z)-L(y,z)$ is known before the weight at $z$ by omission of the terminal weight. If only one start can reach $z$, take $d_z=+\infty$ for $x$ reachable and $-\infty$ for $y$ reachable. If neither reaches it the difference is constant. When both reach, the difference moves monotonically toward $d_z$ as $u$ increases. It is constant before the first through-site choice, moves with slope $1$ or $-1$ until the second, and then equals $d_z$, allowing truncation of all these intervals to $[0,1]$. The same monotonicity toward the indicated infinity holds for a single reachable start.

Consequently for each threshold $s\ne d_z$ the function $\mathbf1_{\{Z>s\}}$ of $u$ has a monotonicity determined by $\mathcal G_z^-$, uniformly over unrevealed sites. On integrating absolute differences of distribution functions we may take the absolute value inside that average. Thus for $u<v$ almost everywhere,
$$
 D^Z_z(u,v)
 =\mathbb E_{\rm rem}|Z(v)-Z(u)|
 =\int_u^v\mathbb E_{\rm rem}|\partial_{W_z}Z(w)|\,dw .
$$
Here the average integrates the remaining unrevealed sites with the same realization used for both inputs. The last identity holds because for each such realization $Z$ is monotone in the fresh variable. The first equality uses $\int|\mathbf1_{\{r>s\}}-\mathbf1_{\{r'>s\}}|\,ds=|r-r'|$.

Conditional covariance in $K_z(s,t)$ is half the average over two independent uniforms $u,v$ of the product of the two prediction differences. For each fixed pair of thresholds away from the two exceptional lines this product has a fixed sign by the preceding monotonicities. Tonelli's theorem therefore gives
$$
 \iint \mathbb E|K_z(s,t)|\,ds\,dt
 =\frac12\mathbb E[D^X_z(u,v)D^Y_z(u,v)] .
$$
Use the two derivative integrals, with the endpoints ordered and independent copies of the remaining sites for the two factors. For fixed $w,w'\in[0,1]$ the chance that the interval between $u,v$ contains both is $2(\min(w,w')-ww')$. Step 1 of Proposition 1 identifies the two absolute derivatives with $|U_z|,|V_z|$ at these two inputs. This proves (UC6). Now (UC8) and Cauchy–Schwarz over all sites and the common data give (UC5), with $6\cdot2240=13440$. The second bound uses the triangle inequality on the centered sums of unit increments.

## What remains

For fixed $0\leq\gamma<1/4$, [05, (B3)](../../main/results/05-slab/proof.md) makes (B4) equivalent to the predictor lower bound with $T=\lceil N^\gamma\rceil$. The right side of (UC2) has a much larger exponent. In the event $\{U_z=1,V_z=-1\}$ at level $r\geq n$, the copies may reach $z$ from opposite sides of $b$. The maximum of the two normalized profiles need not send any of the three starts to $z$. The unweighted result (UC5) gives no improvement on Cauchy–Schwarz for the signed covariance by itself. The [threshold stopping argument](../triple/stopping.md) retains only the first negative term at a cost bounded by (UC2) or (UC5). The all-length signed bound remains open.
