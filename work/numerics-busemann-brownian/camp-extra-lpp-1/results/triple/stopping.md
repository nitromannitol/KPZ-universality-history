# Stopping when the middle start is excluded

Use independent uniform weights on $[0,1]$ on the vertices of $\mathbb Z^2$. Let $L(x,y)$ be the maximum weight of an up-right path omitting its last vertex, with value $-\infty$ when $y$ is unreachable. Let $g$ be its shape and let $\xi$ be the smallest maximizer of $g(u,1-u)+(u-1/2)^2$ on $[0,1]$. Use the point-to-point Busemann limit $B$ at $(\xi,1-\xi)$. For integers $m,n\geq1$ put
$$
 N=m+n,\qquad a=-me_1,\qquad b=0,\qquad c=ne_1,\qquad
 X=B(a,b),\qquad Y=B(b,c),\qquad C(m,n)=\operatorname{Cov}(X,Y)\,.
$$
A level consists of vertices $z$ with a common value of $\ell(z)=z_1+z_2$. Write $\mathcal L_h$ for the weights on levels strictly below $h$, using the sigma field they generate. For each $z$ let $\mathcal G_z^-$ consist of $\mathcal L_{\ell(z)}$ and weights on its own level in columns strictly less than $z_1$. Put $\mathcal G_z^+=\mathcal G_z^-\vee\sigma(\omega_z)$ and $D_zF=\mathbb E[F\mid\mathcal G_z^+]-\mathbb E[F\mid\mathcal G_z^-]$.

Use the pair of fields with law $\mathbb P_z^*$ from [the covariance martingale, (UC1)](../association/martingale.md). Use common weights on $\mathcal G_z^-$, the pair of weights at $z$ with density $12(\min(u,v)-uv)$ on $[0,1]^2$, and independent copies elsewhere. Weight pairs at different sites are independent. Let $Q_z^j(x)$ indicate that the recovering path from $x$ in copy $j$ passes through $z$. This path takes at each vertex the step whose $B$ increment is the weight there. Put
$$
 U_z=Q_z^1(a)-Q_z^1(b),\qquad V_z=Q_z^2(b)-Q_z^2(c)\,.
$$
The negative contributions to the martingale formula for $C(m,n)$ have two forms, $U_z=-1,V_z=1$ and $U_z=1,V_z=-1$. Only in the first do both paths from $b$ use $z$.

For real $s,t$ let $F_s=\mathbf1_{\{X>s\}}$ and $G_t=\mathbf1_{\{Y>t\}}$. Define
$$
 \begin{aligned}
 J_h(s,t)&=\{z:\ell(z)=h,\quad
 L(b,z)>\max(L(a,z)-s,L(c,z)+t)\},\\
 T(s,t)&=\inf\{h\geq n:J_h(s,t)=\varnothing\},\\
 K_z(s,t)&=\mathbb E[(D_zF_s)(D_zG_t)\mid\mathcal G_z^-]\,.
 \end{aligned}
$$
The infimum is over integer levels and is infinity for the empty set. Set $u^+=\max(0,u)$ and $u^-=\max(0,-u)$. The following nonnegative quantities use Lebesgue measure on $\mathbb R^2$ for $(s,t)$,
$$
 \begin{aligned}
 P&=\sum_{\ell(z)\geq0}\iint \mathbb E[
   \mathbf1_{\{T(s,t)>\ell(z)\}} K_z(s,t)^+]\,ds\,dt,\\
 R&=\sum_{h\geq n}\iint \mathbb E[
   \mathbf1_{\{T(s,t)=h\}}\,
   \mathbb P(X\leq s\mid\mathcal L_h)
   \mathbb P(Y>t\mid\mathcal L_h)]\,ds\,dt,\\
 M_H&=\frac1{12}\sum_{\ell(z)\geq H}
        \mathbb P_z^*(U_z=-1,V_z=1)\qquad(H\geq0).
 \end{aligned}
$$

**Theorem 1. Proved at author level under the cited inputs.** For every $m,n\geq1$ the three quantities are finite and
$$
 C(m,n)=P+R-M_0\,.
 \tag{TS1}
$$
For every integer $H\geq0$ and every real $0\leq d<1/3$,
$$
 \mathbb E\left[\operatorname{Cov}(X,Y\mid\mathcal L_H)^-\right]
 \leq M_H\leq C_d N^{3+3d}(1+H)^{-d}\,.
 \tag{TS2}
$$
Here $C_d$ can depend on the model and direction. The first inequality in (TS2) also holds with $f_1(X),f_2(Y)$ in place of $X,Y$ for all nondecreasing $1$-Lipschitz functions $f_1,f_2$.

The model inputs are [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), including recovery, moments and the point-to-point limit, with differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](https://arxiv.org/pdf/2611.33433v1). Formula [UC1](../association/martingale.md) uses this exposure order. The last estimate in (TS2) is [UC2](../association/martingale.md), which applies the [cubic estimate](sharp.md) to the common basin of the two paths from $b$. The order comparison here uses a common lower region as in [07, Theorem 1, Step 1](../../main/results/07-variation/proof.md). The stopping argument gives (TS1) and the first inequality of (TS2). No association statement about an upper profile is assumed.

For the indicators, a weight moves both variables toward values decided by the passage scores to its site. While the middle score is the largest at some terminal, it cannot be the smallest at another terminal on that level. After the last level on which it can be largest, the event $F_s=0,G_t=1$ has zero conditional probability. This leaves a nonnegative conditional covariance at the stopping time. On integrating the indicators only the common incidence at $b$ remains with a minus sign.

## Proof

**Step 1. Level order and the stopping event. Proved.** Each set $J_h$ is measurable in $\mathcal L_h$ since passage omits its terminal. For $h\geq n$ it is contained in the finite set of columns $[0,h]$. On these columns let
$$
 d_1(z)=L(a,z)-L(b,z),\qquad
 d_2(z)=L(b,z)-L(c,z)\,,
$$
with $d_2(z)=+\infty$ if $c$ cannot reach $z$. Both are nonincreasing in column. For example, paths from $a$ to the right terminal and from $b$ to the left one must meet. At level zero the first is at or to the left of $b$, and the columns change by zero or one at each step. Exchanging tails gives the stated order of $d_1$. For $d_2$ start the comparison at level $n$, observing that its infinite values form an initial interval.

Consequently if $J_h(s,t)$ is nonempty, there is no column reachable from $b$ at which $d_1>s$ and $d_2<t$. Indeed such a column would have to be both strictly left and strictly right of every member of $J_h$. Also $J_h=\varnothing$ implies $J_{h+1}=\varnothing$. If the middle score is dominated everywhere on level $h$, then the same holds after adding the weights on that level and maximizing over the parents of each site on the next level. Thus for $h\geq n$ the event $T>h$ is exactly $J_h\ne\varnothing$.

![Two orders of the terminal thresholds](stopping.svg)

Along a level both score differences decrease with the column. The green interval contains terminals where the middle score is largest. The reversed order leaves the green interval empty and allows a middle score below both outer scores.

For each $h\geq n$ and $x=a,b,c$ write
$$
 B(x,o)=\max_{\ell(z)=h}\{L(x,z)+B(z,o)\},\qquad \ell(o)=h\,,
$$
using domination, additivity and a recovering path. On $T=h$ this gives $B(b,o)\leq\max(B(a,o)-s,B(c,o)+t)$. The variable $X$ has no atom because it is the independent uniform at $a$ plus a function of higher levels, by recovery and the point-to-point limit. Thus $F_s=0,G_t=1$ is impossible up to null sets on $T=h$. In particular on this $\mathcal L_h$-measurable event,
$$
 \operatorname{Cov}(F_s,G_t\mid\mathcal L_h)
 =\mathbb P(X\leq s\mid\mathcal L_h)
   \mathbb P(Y>t\mid\mathcal L_h)\geq0\,.
 \tag{TS3}
$$
The exclusion of this pair of indicator values holds also on $T\leq h$, for every $h\geq n$.

**Step 2. Signs at one coordinate. Proved.** Fix $\ell(z)=h\geq0$. Given the other weights, every height from $x=a,b$ to a reference level above $h,n$ is the maximum of a constant and a term of the form
$$
 L(x,z)+u+\alpha,\qquad u=\omega_z\,,
$$
where $\alpha$ is common to all reachable starts. The first term represents paths avoiding $z$ and the second uses the optimal continuation above $z$. A term may be absent. This follows by the same stopped maximum as in Step 1 with the higher reference. The analogous statement holds for $c$ if $h\geq n$. For $h<n$ the height from $c$ is constant in $u$. In all cases the slope at almost every $u$ of each height is the incidence of $z$ on its recovering path. The other weights give the point-to-point boundary on the higher level and the uniform variable avoids the finitely many breakpoints.

Suppose $z$ is reachable from $b$. Define $d_1$ by the same formula also for $0\leq h<n$. As $u$ increases, if $X$ increases strictly between two values then its larger value is at most $d_1(z)$, and if it decreases strictly then its smaller value is at least $d_1(z)$. Indeed, a difference of two such maxima is constant until one of the through-$z$ terms is chosen, moves with slope $1$ or $-1$ until both are chosen, and then equals $d_1(z)$. The same statement holds for $Y$ using $d_2(z)$, with only increases possible when $c$ cannot reach $z$. Use $d_2(z)=+\infty$ also at $h<n$. It follows that, away from the two threshold lines $s=d_1(z)$ and $t=d_2(z)$, $F_s$ as a function of $u$ is nondecreasing for $d_1>s$ and nonincreasing for $d_1<s$. The analogous rule uses $d_2,t$ for $G_t$. If $z$ is unreachable from $b$ then neither $b$ nor $c$ can use it and $G_t$ is constant in $u$.

These signs depend only on $\mathcal G_z^-$ and are preserved by averaging over all unrevealed weights other than $u$. The covariance of two monotone functions of one uniform has the sign of the product of their monotonicities. Thus on $T>h$, Step 1 leaves only
$$
 d_1(z)<s,\qquad d_2(z)>t
 \tag{TS4}
$$
as a possible source of $K_z(s,t)<0$. At $h<n$ the same follows directly. Conversely (TS4) implies $T>h$. All assertions about the signs suffice almost everywhere in $(s,t)$ and the weights. Versions of conditional expectations can be chosen jointly measurable by integrating the independent unrevealed coordinates.

**Step 3. Integrating the negative terms. Proved.** For every $z$ with $h=\ell(z)\geq0$ and event $E\in\mathcal G_z^-$,
$$
 \iint \mathbb E[
   \mathbf1_E\mathbf1_{\{T(s,t)>h\}} K_z(s,t)^-]\,ds\,dt
 =\frac1{12}\mathbb P_z^*(E,\ U_z=-1,\ V_z=1)\,.
 \tag{TS5}
$$
To prove it, fix $\mathcal G_z^-$ and take independent copies of the unrevealed coordinates other than $\omega_z$. Use subscripts $1,2$ for the resulting functions of $u$. The one-variable covariance formula is the integral on $0<v<u<1$ of the product of the two changes from $v$ to $u$, with no further factor. It follows by expanding the product on the full square and using symmetry. Conditional averaging over the two independent copies gives $K_z$.

On (TS4) the first indicator can only decrease and the second can only increase. Outside (TS4) their simultaneous strict changes in these two directions are impossible. Consequently the integrated negative term with $T>h$, before taking the expectations in (TS5), uses
$$
 \int_{0<v<u<1}
 (X_1(v)-X_1(u))^+(Y_2(u)-Y_2(v))^+\,dv\,du\,.
$$
In fact for real numbers $p,q$ the thresholds of $\mathbf1_{\{p>s\}}$ that become zero on changing $p$ to $q$ have length $(p-q)^+$.

For each fixed exterior the sign of each difference of two height derivatives is constant whenever the difference is nonzero. Thus the first positive part is the integral from $v$ to $u$ of the indicator that copy one uses $z$ from $b$ but not from $a$. The second positive part uses copy two from $b$ but not from $c$. By Tonelli the resulting weight of the two integration points $r,r'$ in the unit square is
$$
 \int_{0<v<u<1}\mathbf1_{\{v<\min(r,r'),\ \max(r,r')<u\}}\,dv\,du
 =\min(r,r')-rr'\,.
$$
This proves (TS5) with precisely the stated pair density.

**Step 4. Summing up to the stop. Proved.** For each fixed pair $s,t$ the conditional covariance before revealing level $h$ is the conditional expected covariance after revealing that level plus the conditional covariance of the two new predictions. Within the level the expected second contribution, multiplied by $\mathbf1_{\{T>h\}}$, is
$$
 \sum_{\ell(z)=h}\mathbb E[\mathbf1_{\{T>h\}}K_z(s,t)]\,.
$$
This is orthogonality of the successive column differences, with the multiplier measurable before the level. The column projections converge in squared mean at both ends of the level, first for functions of finitely many coordinates by independence and then for all square integrable functions by density. Cauchy–Schwarz and orthogonality give $\sum_z\mathbb E|K_z(s,t)|\leq\sqrt{\operatorname{Var}(F_s)\operatorname{Var}(G_t)}$. The same bound holds with any of the indicated event restrictions.

Start at level zero. The variable $G_t$ is independent of $\mathcal L_0$ since its starts are on nonnegative levels and the point-to-point limit uses their forward quadrants. Hence the expected conditional covariance there equals the full covariance. Iterate the previous identity with $\{T>h\}$ at each step, retaining (TS3) on $\{T=h\}$. The event $T=h$ is measurable before level $h$ and $T\geq n\geq1$. The remaining conditional covariance on survival tends to zero in first mean since the increasing level projections of both indicators converge in squared mean to the indicators. We obtain
$$
 \begin{aligned}
 \operatorname{Cov}(F_s,G_t)
 &=\sum_{\ell(z)\geq0}\mathbb E[\mathbf1_{\{T>\ell(z)\}}K_z(s,t)]\\
 &\quad+\sum_{h\geq n}\mathbb E\big[
  \mathbf1_{\{T=h\}}\mathbb P(X\leq s\mid\mathcal L_h)
  \mathbb P(Y>t\mid\mathcal L_h)\big]\,.
 \end{aligned}
 \tag{TS6}
$$

Integrate on $[-D,D]^2$. The left side becomes the covariance of $X,Y$ each clipped to $[-D,D]$. The indicator bound on the absolute sum justifies the integration on every finite square. By (TS5) and (UC2) the integrated negative part of the first sum increases to $M_0<\infty$. The remaining parts are nonnegative and their integrals increase to $P+R$. The left side tends to $C(m,n)$ by the second moments of 01. This proves finiteness and (TS1).

**Step 5. A conditional lower bound. Proved.** Start Step 4 at level $H\geq0$ and multiply by $\mathbf1_E$ for a fixed $E\in\mathcal L_H$. The left side is now $\mathbb E[\mathbf1_E\operatorname{Cov}(F_s,G_t\mid\mathcal L_H)]$. On $T\leq H$ use the nonnegative conditional covariance from Step 1 directly when this event is nonempty. On $T>H$ iterate as before, now with $\ell(z)\geq H$. Dropping all nonnegative contributions and integrating as in Step 4 gives
$$
 \mathbb E[\mathbf1_E\operatorname{Cov}(X,Y\mid\mathcal L_H)]\geq-M_H\,,
$$
using (TS5) and $E\in\mathcal G_z^-$ on every retained level. For $f_1(X),f_2(Y)$ as in the statement insert the multiplier $f_1'(s)f_2'(t)\in[0,1]$ in the integrations. On the finite square the threshold integrals give the functions of the clipped variables up to constants by absolute continuity. The Lipschitz bounds give the same convergence in squared mean and hence of conditional covariances in first mean. Choose $E$ to be the event that the relevant conditional covariance is negative. Finally (UC2) gives the stated estimate of $M_H$ by weighting each term with $(1+\ell(z))^d/(1+H)^d$.

## What remains

Open. The only negative quantity in (TS1) is the mass of the shared incidence from $b$ with the two outer exclusions. Its polynomial bound in (TS2) does not suffice for [05, (B4)](../../main/results/05-slab/proof.md). In this notation the exact remaining estimate is
$$
 M_0-P-R\leq A(m+n)^\gamma\qquad(m,n\geq1)
$$
for a finite $A$ and one exponent $0\leq\gamma<1/4$. The conditioning in (TS2) fixes lower levels. The reduction of [05, (B3)](../../main/results/05-slab/proof.md) instead fixes upper rows, and [08, (S1)–(S3)](../../main/results/08-sign/proof.md) supplies the one-row correction only after averaging. No pointwise sign of that upper-row conditional covariance follows here.
