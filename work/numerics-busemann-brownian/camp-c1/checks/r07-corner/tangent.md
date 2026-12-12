# Variance after observing the middle path

Use the uniform law and $t=t_*$ of [01](../../results/01-moments/proof.md). Let $q(z)=z_1+z_2$ and let $\pi$ be the recovering path from 0 with $\pi_r$ at level $r$. For $K\ge1$ put
$$
 \mathcal F_K=\sigma(\omega_z:q(z)\ge K),\qquad
 \mathcal A_K=\mathcal F_K\vee\sigma(\pi_0,\ldots,\pi_K).
$$
This is the observation in [(CE3)](ceilings.md). Use the reference $z_K=(0,K)$ and write
$$
 Y_x=B(x,z_K),\quad H^-_m=B(-me_1,0),\quad H_n=B(0,ne_1).
$$
Define the following $\mathcal F_K$-measurable variables,
$$
 V_K=\mathbb E[\operatorname{Var}(Y_0\mid\mathcal A_K)\mid\mathcal F_K],\qquad
 R_K(m,n)=-\mathbb E[\operatorname{Cov}(H^-_m,H_n\mid\mathcal A_K)\mid\mathcal F_K].
$$

**Theorem 1.** Proved at author level. For every $L,A>0$, for all sufficiently large $K$, except on an upper-field event of probability at most $C_{L,A}K^{-A}$,
$$
 V_K\ge L\log K,\qquad
 \sup_{m,n\ge K}|R_K(m,n)-V_K|\le K^{-A}.
 \tag{TV1}
$$
In particular
$$
 \lim_{K\to\infty}\inf_{m,n\ge K}
 \frac{-\mathbb E\operatorname{Cov}(H^-_m,H_n\mid\mathcal A_K)}{\log K}
 =+\infty.
 \tag{TV2}
$$
For $K\le n$ the second test start is at or above the upper field. This gives an obstruction concerning predictors even before taking the intersection of (CE3).

## Step 1. Integration in a deterministic tube

Fix $0<\epsilon<1/8$ and write $H=\lceil\sqrt K\rceil$. At levels $0\le r\le K$ use sites $(i,r-i)$ with $0\le i\le r$. For $r\ge H$ additionally impose $|i-tr|\le\epsilon r$. Keep only vertices on up-right paths from 0 to level $K$ in these sets, with edges between successive allowed vertices. This gives a nonempty graph for all sufficiently large $K$ depending on $\epsilon$, as seen by rounding $tr$ down at each level. Write $D$ for its interior vertices of levels $r<K$ and $E$ for its vertices at level $K$.

Fix arbitrary real terminal values $h_v$ on $E$. With independent uniforms at interior sites use the recursion
$$
 h_z=\omega_z+\max_{u:z\to u}h_u\qquad(z\in D).
$$
Write $\sigma(z)$ for a maximizing successor. Ties involving only fixed terminals can be settled by a fixed rule. All other ties are null by conditioning on the next level's fresh weights. We prove the bound
$$
 \mathbb E\operatorname{Var}(h_0\mid\sigma)
 \ge c\frac{\log K}{\epsilon+1/\log K}
 \tag{TV3}
$$
with $c>0$ independent of the terminal values and $\epsilon$. Here $\sigma$ denotes the choices at every interior vertex in this restricted graph.

For a fixed choice pattern the interior heights are affine functions of the weights with triangular Jacobian of determinant one in a level ordering. Their domain is given up to null sets by
$$
 0\le h_z-h_{\sigma(z)}\le1,\qquad
 h_{\sigma(z)}\ge h_{u}\quad(z\to u).
 \tag{TV4}
$$
A comparison only of terminals is checked separately. By backward induction (TV4) and the choice rule characterize the pattern, up to the stated ties. Thus a pattern of positive probability gives the uniform distribution on a bounded full-dimensional polytope. Boundedness follows by tracing the chosen successors.

We construct a bounded Lipschitz vector field $u=(u_z:z\in D)$ on the full interior height space, depending on the fixed terminal values. Put $u_v=0$ at terminals for specifying the boundary conditions. Write $\nabla u=(\partial_y u_x)_{x,y\in D}$ for its almost everywhere derivatives. We require $u$ to be tangent to every face of every positive-volume polytope in (TV4), with the relevant normal component vanishing on an open neighborhood of its supporting hyperplane. We will obtain
$$
 \mathbb E u_0\ge\tfrac12,\qquad
 \mathbb E\sum_{x,y\in D}|\partial_y u_x|^2
 \le C\left(\frac{\epsilon}{\log K}+\frac{1}{\log^2 K}\right).
 \tag{TV5}
$$
The expectations in (TV5) concern the original independent weights, with the terminal values fixed and the choices random.

Here is the implication for (TV3). Put $Z=\operatorname{div}u$. On each positive-volume polytope $P$ of (TV4) we have
$$
 \int_P Z=0,\qquad
 \int_P h_0Z=-\int_P u_0,\qquad
 \int_P Z^2=\int_P\operatorname{tr}((\nabla u)^2).
 \tag{TV6}
$$
For smooth $u$ the first two identities follow by the divergence theorem and tangency. For the third, integrate by parts to get $-\int_P \sum_{x,y}u_x\partial_x\partial_y u_y$, then integrate in coordinate $y$. On each face the second boundary term vanishes since for its constant normal $a$, the gradient of $a\cdot u$ vanishes there. The remaining integral is $\int_P\sum_{x,y}\partial_y u_x\partial_x u_y$. For the Lipschitz field below, convolution with a smooth kernel of sufficiently small support preserves the vanishing of every required normal component near the corresponding face. Convergence in the first-order $L^2$ Sobolev norm on bounded sets follows from the locally bounded weak derivatives and approximation by convolution. Thus (TV6) holds also in this case. It gives
$$
 \mathbb E[Z\mid\sigma]=0,\qquad
 \mathbb E[(h_0-\mathbb E[h_0\mid\sigma])Z]=-\mathbb E u_0,\qquad
 \mathbb E Z^2\le\mathbb E\sum_{x,y}|\partial_y u_x|^2 .
$$
Cauchy–Schwarz and (TV5) prove (TV3).

## Step 2. The tangent field

At each vertex set $f_x=f(q(x))$, where
$$
 f(r)=\begin{cases}
 1 & 0\le r\le H,\\
 \log(K/r)/\log(K/H) & H<r\le K .
 \end{cases}
$$
Fix $\delta=2^{-18}$. For each $a\in[\delta,2\delta]$ take the following undirected graph on the interior vertices.

* For each interior-to-interior step $x\to y$, insert the edge if the distance from $h_x-h_y$ to $\{0,1\}$ is at most $a$.
* For two distinct interior successors $x,y$ of a common vertex, insert the edge if $|h_x-h_y|\le a$.

Declare a component pinned if there is a step $x\to v$ from that component to a terminal with the distance from $h_x-h_v$ to $\{0,1\}$ at most $a$. The terminals are all on the same level, so a comparison of two successors is either between two interior vertices or two terminals. No edges along the terminal level are needed.

Let $u_x^{(a)}$ be zero on pinned components and the average of $f$ over the component otherwise. Set
$$
 u_x=\delta^{-1}\int_\delta^{2\delta}u_x^{(a)}\,da.
$$
In particular $0\le u_x\le1$. When a left-hand side in a gradient constraint of (TV4) is within $\delta$ of the corresponding equality, the two endpoint values of this field agree. For a constraint involving a terminal the interior value is zero there. This verifies the required tangency with neighborhoods, including the comparisons in (TV4).

Changing just $h_y$ by $d$ can change the threshold status of the edges incident to $y$ only, including its possible pinning edges. Their number is at most six, and each changes status on a set of threshold values of length at most $|d|$. Thus $u$ is Lipschitz. For a fixed $x$, let $C_x$ be its component at threshold $2\delta$ and define
$$
 R_x=\max_{y\in C_x}\|y-x\|_1,\qquad
 b_x=\operatorname{osc}\{ f(s):0\le s\le K,\ |s-q(x)|\le R_x+1\}.
$$
Use integer $s$ in this definition. Almost everywhere no threshold distance involving an interior variable equals $2\delta$. Near such a height configuration the maximal graph and its pinning tests do not change. Consequently
$$
 |\partial_y u_x|\le 6\delta^{-1} b_x\mathbf1_{\{y\in C_x\}} .
 \tag{TV7}
$$
Indeed the changes on the affected set of thresholds compare two averages over subsets of $C_x$, or one of these with zero if a terminal can pin a subset. In the latter case the terminal level is within $R_x+1$ of $q(x)$, so zero is included in the oscillation.

**Component estimate.** For some numerical $C,c>0$, uniformly for all the fixed terminal values,
$$
 \mathbb P(R_x\ge j)\le Ce^{-cj}.
 \tag{TV8}
$$
For a prescribed simple path of $l$ interior edges of the maximal underlying graph take alternating edges, giving at least $l/2$ edges with disjoint endpoints. For each such edge choose one endpoint at the smaller level, breaking a tie arbitrarily. Its height is a fresh uniform plus a quantity determined at later levels. Condition on all weights except that endpoint's own weight. The other endpoint height is fixed under this conditioning. The required near-equality on this edge has conditional probability at most $8\delta$. To bound the joint event, integrate first the chosen endpoint with the smallest level. All other retained tests avoid its weight, since their vertices are at that level or later and the endpoints are disjoint. Repeat to bound the joint probability by $(8\delta)^{l/2}$. The number of simple paths from $x$ is at most $6^l$. An edge has lattice distance at most two, so $R_x\ge j$ requires at least $\lceil j/2\rceil$ such edges in a simple path from $x$. Since $6\sqrt{8\delta}<1$, this proves (TV8).

Since $|C_x|\le C(1+R_x)^2$, (TV7)–(TV8) give for $r=q(x)$
$$
 \mathbb E\sum_y |\partial_y u_x|^2
 \le \frac{C}{(r\vee H)^2\log^2 K}+Ce^{-c(r\vee H)} .
 \tag{TV9}
$$
Indeed, when $R_x+1\le(r\vee H)/2$, the derivative of the nonconstant part of $f$ on the relevant range gives $b_x\le C(R_x+1)/((r\vee H)\log K)$. Otherwise use $b_x\le1$ and the tail. There are at most $r+1$ sites at $r<H$ and at most $2\epsilon r+1$ at $r\ge H$. Summation gives the second bound in (TV5). At the root the field equals one unless $R_0+1\ge H$, so (TV8) proves the first bound for all large $K$. This completes the proof of (TV3).

## Step 3. Passing to the middle path observation

Now use the actual upper heights $Y_v$ at the terminal vertices and let $\widetilde Y_0$ be the restricted optimum at zero, with path prefix $\widetilde P$. Put $P=(\pi_0,\ldots,\pi_K)$. Write $\mathcal T$ for the deterministic tube vertices at levels below $K$. All actual values at and above level $K$ are measurable in $\mathcal F_K$ by the point-to-point limits in 01. Conditional on $\mathcal F_K$, the weights below it remain independent uniforms. For actual heights the unrestricted maximum up to level $K$ with upper terminal values equals $Y_x$ by domination and recovery, and has a unique maximizing prefix almost surely. Thus whenever $P$ stays in the tube,
$$
 (Y_0,P)=(\widetilde Y_0,\widetilde P).
$$
Let $E_K$ be the union of failure of this confinement and the event that for at least one $m\ge K$ the recovering path from $-me_1$ visits $\mathcal T$. Then for every $D_0>0$,
$$
 \mathbb P(E_K)\le C_{\epsilon,D_0}K^{-D_0}.
 \tag{TV10}
$$
For the middle path sum [(DC12)](REPORT.md) over $H\le r\le K$. For the other paths a visit at level $r\in[0,K)$ has horizontal displacement from the start at least $m+tr-\epsilon r$ if $r\ge H$ and at least $m$ otherwise. Subtract $t(m+r)$ in the two cases. Since $t\le1/2$ by symmetry and the choice of the smallest maximizer in 01, and $r<K\le m$, this leaves at least $m/4$ for all large $K$. Here $m+r\le2m$. Use (DC12) with a fixed aperture smaller than $1/8$ and sum over $r$ and $m\ge K$.

For a left start $-me_1$, let $Y_-^0$ be the unrestricted optimization to level $K$ in which weights at levels $0,\ldots,K-1$ are set to zero. Use the original weights at negative levels and the actual upper terminal values. Define $Y_-^{\rm out}$ in the same way but setting only the weights in $\mathcal T$ to zero. Put
$$
 D_m=Y_{-me_1}-Y_-^0,\qquad
 D_m'=Y_-^{\rm out}-Y_-^0 .
$$
Both variables are in $[0,K]$, uniformly in $m$, and agree outside $E_K$ since every maximizing path avoiding the tube keeps its weight. Given $\mathcal F_K$, $Y_-^0$ is independent of $(Y_0,P)$, and $D'_m$ is independent of $(\widetilde Y_0,\widetilde P)$.

Here is a useful comparison for conditional variances. In any fixed probability law, suppose $(X,P)$ and $(X',P')$ agree except on an event of probability $p$ and $|X|,|X'|\le M$. Then
$$
 |\mathbb E\operatorname{Var}(X\mid P)-\mathbb E\operatorname{Var}(X'\mid P')|
 \le4M^2p.
 \tag{TV11}
$$
Indeed both infima of squared prediction errors can be taken over the same functions of the observed variable with absolute value at most $M$. Test them on the same probability space. Polarization gives the corresponding bound $8M^2p$ for expected conditional covariances when all test variables are bounded by $M$ and both pairs with their observations agree off the same event.

For all sufficiently large $K$ except on an $\mathcal F_K$-measurable event of probability at most $C_{\epsilon,A}K^{-A}$,
$$
 \mathbb P(E_K\mid\mathcal F_K)\le K^{-A-8},
 \qquad \max_{0\le i\le K}|Y_{(i,K-i)}|\le K^2.
 \tag{TV12}
$$
The first assertion follows by Markov and (TV10) at a sufficiently large power. The second follows by the triangle inequality in every fixed $L^p$ using the moments of [01](../../results/01-moments/proof.md) along a path of at most $2K$ coordinate steps, a union bound and a high enough moment. On these upper data $|Y_0|,|\widetilde Y_0|\le 2K^2$.

Fix such upper data. By (TV3), since $\widetilde P$ is measurable in the choices in the restricted graph, the expected conditional variance of $\widetilde Y_0$ given $\widetilde P$ is at least the right hand side of (TV3). Applying (TV11) with $M=2K^2$ gives
$$
 V_K\ge c\frac{\log K}{\epsilon+1/\log K}-16K^{-A-4}.
$$
Since $Y_{ne_1}$ is in $\mathcal F_K$ for $n\ge K$, the definitions and independence of $Y_-^0$ give
$$
 R_K(m,n)-V_K
 =-\mathbb E[\operatorname{Cov}(D_m,Y_0\mid\mathcal A_K)\mid\mathcal F_K].
$$
The analogous expression with $D_m',\widetilde Y_0,\widetilde P$ in place of $D_m,Y_0,P$ vanishes by the conditional independence just proved. The covariance form of (TV11) shows that the absolute value of the displayed expression is at most $32K^{-A-4}$ simultaneously for all $m,n\ge K$. Choosing $\epsilon$ small enough depending on $L$ proves (TV1).

For (TV2), the absolute value of $R_K(m,n)-V_K$ is at most $K^2$ everywhere, using $0\le D_m\le K$ and the fact that the unrestricted optimum $Y_0$ lies in an interval of length $K$ given $\mathcal F_K$. Indeed the left endpoint of this interval is the maximum terminal value over all reachable terminals, by nonnegativity and the upper bound one on each step. Thus the exceptional sets in (TV1) are harmless at a sufficiently high power. Use $V_K\ge0$ and let $L$ tend to infinity.

## Consequence for the predictors

Write $U_{K,m}=\mathbb E[H^-_m\mid\mathcal A_K]$, $W_{K,n}=\mathbb E[H_n\mid\mathcal A_K]$. Uniformly in $m,n\ge K$, for every $A>0$ we have
$$
 \operatorname{Cov}(U_{K,m},W_{K,n})
 =\operatorname{Cov}(H^-_m,H_n)+\mathbb E V_K+O_A(K^{-A})
 \tag{TV13}
$$
by (TV1) and the preceding deterministic bound. In particular a logarithmic lower bound $\operatorname{Cov}(H^-_K,H_K)\ge-C\log K$ would force this predictor covariance divided by $\log K$ to tend to $+\infty$. A universal step treating the negative conditional term alone as an $O(\log K)$ error at this observation is impossible.

The first gap for (DC1) is still a comparison between the predictor term and the conditional term. A superlogarithmic lower bound for $\mathbb E V_K$ does not imply a polynomial lower bound. No claim about the size of the term after conditioning on $\bigcap_K\mathcal A_K$ follows by taking $m,n$ fixed in (TV1), which requires $m,n\ge K$.
