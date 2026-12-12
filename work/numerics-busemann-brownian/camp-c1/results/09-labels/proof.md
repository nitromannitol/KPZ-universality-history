# Covariance at two distinct slopes

Let the vertex weights on $\mathbb Z^2$ be independent and uniform on $[0,1]$. Write $L(x,y)$ for up-right last-passage time omitting $y$, $g$ for the shape and $f(t)=g(t,1-t)$. For $0<t<1$ put $\xi(t)=(t,1-t)$, $a_t=f'(t)$, $\mu(t)=\nabla g(\xi(t))$ and
$$
 E_t=\{p\in[0,1]:f(p)=f(t)+a_t(p-t)\}=[l_t,r_t]\,.
$$
Let $B_t(x,y)$ be the point-to-point limit of $L(x,z)-L(y,z)$ as $|z|_1\to\infty$ in direction $\xi(t)$. Use the same weights for all directions. For integers $b<c$ put $H_t[b,c)=B_t(be_1,ce_1)$. A recovering path follows edges whose increments equal the weights at their initial vertices. Denote its vertex at step $j$ from zero by $Z_j^t$.

**Theorem 1.** Proved, author claim. For each fixed $t\in(0,1)$ and every $\eta,A>0$ there is $C(t,\eta,A)<\infty$ such that for all integers $n\geq1$,
$$
 \mathbb P\{\operatorname{dist}(Z_n^t\cdot e_1/n,E_t)\geq\eta\}
 +\sum_{i=1}^2\mathbb P\{|B_t(0,ne_i)-n\mu_i(t)|\geq\eta n\}
 \leq C(t,\eta,A)n^{-A}\,.
 \tag{L1}
$$
The bound on the two axis probabilities holds uniformly for $t$ in every fixed compact subinterval of $(0,1)$.

**Theorem 2.** Proved, author claim. Fix $0<t<s<1$ with $a_t>a_s$. For arbitrary lattice sites $x,y,u,v$ put $d=\max_{p\in\{x,y\},q\in\{u,v\}}|p-q|_1$. For every $\epsilon>0$ and every pair of real Lipschitz functions $F,G$ of Lipschitz constant at most one,
$$
 \big|\operatorname{Cov}(F(B_t(x,y)),G(B_s(u,v)))\big|
 \leq C(t,s,\epsilon)(1+d)^\epsilon\,.
 \tag{L2}
$$
For all integers $b<c\leq i<j$ and every $A>0$,
$$
 \big|\operatorname{Cov}(F(H_t[b,c)),G(H_s[i,j)))\big|
 \leq C(t,s,A)(1+i-c)^{-A}\,.
 \tag{L3}
$$
The constants need not be bounded as $a_t-a_s$ tends to zero.

**Corollary 3.** Proved, author claim. Let $t=t_*$ be the smallest maximizer of $f(t)+(t-1/2)^2$. Fix $0<p<t<q<1$ and put
$$
 V=H_p-H_t,\qquad U=H_t-H_q,\qquad
 C(m,n)=\operatorname{Cov}(H_t[-m,0),H_t[0,n))\,.
$$
Then $U$ and $V$ are nonnegative on every interval, and for all integers $m,n\geq1$,
$$
 \left| C(m,n)+\operatorname{Cov}(V[-m,0),U[0,n))\right|\leq C(p,t,q)\,.
 \tag{L4}
$$
Interchanging $V$ and $U$ gives the upper bound $C(p,t,q,\epsilon)(m+n)^\epsilon$ in place of the constant for every $\epsilon>0$.

The existence, means, monotonicity and integrability used here follow from [01, Theorem 1, Corollary 2 and Step 1](../01-moments/proof.md), [GRS, Theorem 5.2 and Corollary 6.2](../../sources/1510.00859v2.pdf) and the differentiability theorem [JRS, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf). The first part of (L1) uses [the fixed-aperture argument (DC12)–(DC16)](../../checks/r02-corner/REPORT.md), here allowing every fixed slope. The ordinary passage estimate is (M3) in 01, using [R19, (PV16)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md). No coalescence rate is needed.

The point of estimating the probability at every fixed aperture is to control intersections of paths in two environments even if the environments are coupled. Two shared vertices far apart make the common displacement atypical for one of the two directions. A union bound over possible initial vertices then controls the number of common visits. Gaussian interpolation prices the covariance by those visits.

## Proof of Theorem 1

**Step 1. A polynomial estimate at a terminal level, proved.** Fix $t$. By the boundary asymptotics in 01, Step 1, the supporting line at $t$ is strictly above the shape at both endpoints, so $0<l_t\leq r_t<1$. Recovery determines a unique path from every site almost surely. Indeed, conditional on all weights on strictly later levels than the two successors, the difference between their heights is the difference of two independent continuous weights plus a fixed value. Here level means the sum of coordinates. This conditioning follows by taking the point-to-point limit after removing the two initial weights. Every recovering segment is optimal by additivity and domination.

For $\eta>0$ it suffices to treat $\eta<\min(l_t,1-r_t)$. The tangent deficit $\delta_s(p)=f(s)+f'(s)(p-s)-f(p)$ at $s=t$ has strictly positive minimum $h$ over points at distance at least $\eta$ from $E_t$. We first show that
$$
 \mathbb P\{\operatorname{dist}(Z_T^t\cdot e_1/T,E_t)\geq\eta\}
 \leq C(t,\eta) T^{-1/3}\sqrt{\log(2T)}\,.
 \tag{L5}
$$
By 01, Step 1 and interchange of axes, for a full Lebesgue measure set of $s$ in $(0,1)$ and $i=1,2$,
$$
 \mathbb E|B_s(0,ke_i)-k\mu_i(s)|
 \leq C(s)k^{2/3}\sqrt{\log(2k)}\qquad(k\geq1)\,.
$$
Choose two such directions $s_-<t<s_+$ with both mean vectors within $h/16$ of $\mu(t)$ in maximum norm. This is possible by continuity of the derivative of a differentiable concave function. For $w=(a,b)\geq0$,
$$
 B_t(0,w)\geq B_{s_+}(0,ae_1)+B_{s_-}(ae_1,w)
$$
by monotonicity. Take a mesh consisting of the points of level at most $T$ with both coordinates of the form $\lfloor kT/M\rfloor$, $0\leq k\leq M$, for a sufficiently large fixed integer $M=M(t,\eta)$. Except for a probability bounded by the right side of (L5), each of the two terms is at least its mean minus $hT/16$ at every mesh point, by stationarity and Markov's inequality. Every site $z$ of level $T$ in the first quadrant dominates such a $w$ at distance at most $2T/M+2$. Thus $\mu(t)\cdot(z-w)\leq hT/16$ for large $T$ by choice of $M$. Nonnegative increments give $B_t(0,z)\geq\mu(t)\cdot z-hT/4$. By (M3) all these passage times $L(0,z)$ are at most $g(z)+hT/4$ except for an exponentially small probability. Equality with the cocycle value at the path endpoint proves (L5).

**Step 2. Persistence across doublings, proved.** Treat the event $Z_n^t\cdot e_1/n\leq l_t-\eta$. For any fixed integer $M$ there are $M$ distinct points $s_1<\cdots<s_M$ in $(l_t-\eta,l_t)$ and $\kappa>0$ such that $\delta_{s_i}(p)\geq\kappa(p-s_i)^2$ for $0\leq p\leq1$. Indeed $f'$ cannot be constant on that open interval, by continuity at $l_t$ and the definition of $l_t$. Choose $u<v$ there with $f'(u)>f'(v)+2\kappa$ for some $\kappa>0$. Maximize $f(s)+\kappa s^2-\lambda s$ for $M$ distinct $\lambda\in(f'(v)+2\kappa,f'(u))$. The derivative signs outside $(u,v)$ force every maximum into that interval. Different $\lambda$ give distinct maxima by differentiability, and maximality gives the deficit estimate.

For $n_j=2^j n$ and $J=\lceil 3(A+2)\log_2 n\rceil$, use (M3) simultaneously on triples $0,x,y$ of levels $0,n_j,2n_j$ with $0\leq x\leq y$ and $0\leq j<J$. Except for a probability $C\exp(-c\sqrt n)$, all three passage values differ from their shapes by at most $n_j^{3/4}/4$ for large $n$. Indeed the bias fits inside half this tolerance and there are $O(n_j^2)$ pairs per scale. With $p_j=Z_{n_j}^t\cdot e_1/n_j$, optimality along the path gives
$$
 D(p_j,p_{j+1})\leq n^{-1/4},\qquad
 D(p,q)=2f(q)-f(p)-f(2q-p)\,.
$$
For fixed $p$, this function is nondecreasing for $q\geq p$ in its domain by concavity. If $p<s=s_i$ and $q\geq q'=s-(s-p)/4$, then
$$
 D(p,q)\geq D(p,q')
 =\delta_s(p)+\delta_s(2q'-p)-2\delta_s(q')
 \geq \tfrac12\kappa(s-p)^2\,,
$$
since $\delta_s$ is convex and vanishes at $s$. Thus whenever $s-p_j\geq n^{-1/16}$ one has $s-p_{j+1}>(s-p_j)/4$ for sufficiently large $n$.

Let $b>0$ be smaller than every spacing of the ordered list $l_t-\eta,s_1,\ldots,s_M$. If $p_0\leq l_t-\eta$ and $p_J\geq s_M$, consider the first passages of $s_i-b$ and $s_i$ in this discrete sequence. At the first passage of $s_i-b$ the distance below $s_i$ is still at least $b/4$ by the preceding step. It takes at least $(\log_2 n)/64$ further doublings for this distance to drop below $n^{-1/16}$ when $n$ is large enough. The index intervals for these crossings have disjoint interiors even if the sequence is not monotone. Choose $M>64(3(A+2)+1)$. The required number of doublings exceeds $J$. Therefore the event under consideration forces $p_J<s_M$, apart from the exceptional probability already bounded. Applying (L5) with fixed aperture $l_t-s_M$ at $T=n_J$ gives $O_{t,\eta,A}(n^{-A})$. The other side follows by exchanging axes, since the reflected support interval has left endpoint $1-r_t$.

**Step 3. Sums along an axis, proved.** Let $x=ne_i$ and take $T=Kn$ with a large fixed integer $K$. Let $z$ and $z'$ be the vertices after $T$ steps from $0$ and $x$ on their respective recovering paths. The preceding result ensures that both displacement fractions lie within a sufficiently small fixed neighborhood of $E_t$, except for probability $O_{t,\eta,A}(n^{-A})$. Choose that neighborhood inside $(0,1)$ so that the $i$th component of $\nabla g$ throughout a slightly larger neighborhood differs from $\mu_i(t)$ by at most $\eta/4$. This uses continuity and the constant gradient on the entire supporting segment. Take $K$ sufficiently large that $z\geq x$ and the directions of $z-rx,z'-rx$ for $0\leq r\leq1$ remain in the larger neighborhood. By additivity, recovery and domination,
$$
 L(0,z')-L(x,z')\leq B_t(0,x)\leq L(0,z)-L(x,z)\,.
$$
The mean value theorem puts both shape differences within $\eta n/4$ of $n\mu_i(t)$. All passage values at the possible targets differ from their shapes by at most $\eta n/4$ except for probability $Ce^{-cn}$ by (M3) and a union bound over $O(Kn)$ choices. This proves (L1). For the uniform assertion on the axis sums, insert a finite grid of directions covering the compact interval so the means vary by less than $\eta/2$ in each grid interval. Monotonicity sandwiches the sums between the grid values at the two ends, where one applies the fixed-direction bounds with tolerance $\eta/2$.

## Proof of Theorem 2

**Step 1. Meetings in coupled environments, proved.** Take two fields with the prescribed product marginals and arbitrary joint law. From starting points $x,u$ let $\Gamma$ be the recovering ray in the first field at $t$ and $\Lambda$ the recovering ray in the second field at $s$. Since $a_t>a_s$ and $f'$ is continuous and nonincreasing, $r_t<l_s$. Choose $\alpha,\beta$ so $r_t<\alpha<\beta<l_s$. From any fixed start the horizontal displacement of the first ray after $k$ steps is at most $\alpha k$ and that of the second at least $\beta k$, apart from probabilities at most $C_B k^{-B}$ for every $B>0$, by (L1) and translation.

![Two rays from different starts](meet.svg)

The two rays in the left panel start in the diverging order. In the right panel two shared vertices force one atypical displacement on the segment between them.

Write $D=1+|x-u|_1$. A meeting after $k$ steps from $x$ requires $j$ steps from $u$ with $|j-k|\leq D$. If $k>C_0D$ with $C_0$ sufficiently large in terms of $\beta-\alpha$, then $\beta j-\alpha k>D$. Thus at least one displacement bound fails. Summing over $k>C_0D$ bounds the expected number of these later meetings by $C_B D^{1-B}$ for $B>1$.

In the first $\lceil C_0D\rceil$ steps, having two meetings separated by at least $R=\lceil D^{\epsilon'}\rceil$ steps, with $\epsilon'=\min(\epsilon,1)$, forces an atypical displacement on at least one suffix of length at least $R$ from a shared vertex. Each suffix is the recovering ray from this vertex in its own field. We use a union bound over $O(D^2)$ deterministic possible first vertices and lengths $k\geq R$, giving probability at most $C_B D^2 R^{1-B}$. Outside that event there are at most $R$ meetings in this part, and even on it there are at most $\lceil C_0 D\rceil+1$. Taking $B>1+4/\epsilon'$ proves
$$
 \mathbb E|\Gamma\cap\Lambda|\leq C(t,s,\epsilon)D^\epsilon\,.
 \tag{L6}
$$
For $x=be_1$, $u=ie_1$ and $b\leq i$ put $h=i-b$. A meeting after $j$ steps from $u$ is after $h+j$ steps from $x$. Fix $\lambda>0$ with $\alpha(1+\lambda)<1$. For $0\leq j\leq\lambda h$ and $h>0$, the first displacement must be at least $h>\alpha(h+j)$. For $j>\lambda h$ the two usual bounds cannot both hold since $h+\beta j>\alpha(h+j)$, and both lengths are at least a fixed positive fraction of $h+j$. Summing the exceptional probabilities over $j$ with $B>A+1$, and allowing the initial meeting at $h=0$, gives
$$
 \mathbb E|\Gamma\cap\Lambda|\leq C(t,s,A)(1+h)^{-A}\,.
 \tag{L7}
$$

**Step 2. Derivatives at one site, proved.** Represent the weights as $\omega_z=\Phi(N_z)$ for independent standard normals $N_z$, where $\Phi$ is the normal distribution function and $\varphi=\Phi'$ is bounded by $(2\pi)^{-1/2}$. Denote the recovering ray from $x$ at $t$ by $\Gamma_t(x)$. At every fixed $z$ we have
$$
 \partial_{N_z} B_t(x,y)=\varphi(N_z)
 \big(\mathbf1_{\{z\in\Gamma_t(x)\}}-\mathbf1_{\{z\in\Gamma_t(y)\}}\big)
 \quad\text{almost surely}\,.
 \tag{L8}
$$
To see this choose a level $T$ strictly above $x,y,z$ and a fixed reference site $w$ on that level. For the value $B_t(x,w)$ maximize $L(x,v)+B_t(v,w)$ over reachable $v$ at that level. The second term sees only weights at levels at least $T$, by the point-to-point representation, and the maximum equals the desired value by recovery. Every optimal prefix is recovering since its step excesses are nonnegative and sum to zero. Uniqueness of recovering paths gives a unique maximizing prefix. Differentiating the finite maximum and subtracting the corresponding derivative from $y$ proves (L8). The slice in $N_z$ is Lipschitz. For $F(B_t(x,y))$ the absolute derivative is bounded by the absolute value in (L8) by the Lipschitz inequality, including when the inside derivative vanishes. This argument requires no smoothness of $F$.

**Step 3. Interpolation, proved.** Write $X=F(B_t(x,y))$, $Y=G(B_s(u,v))$. Both are square-integrable by (M1). For a finite set of sites $D_0$ project $X,Y$ onto the normal variables in $D_0$ by conditional expectation, giving $X_0,Y_0$. For $0\leq r<1$ let $N,\widetilde N$ have independent standard normal pairs across sites, with within-pair correlation $r$ on $D_0$ and zero elsewhere. Then
$$
 \operatorname{Cov}(X_0,Y_0)
 =\int_0^1 \sum_{z\in D_0}
 \mathbb E\big[(\partial_{N_z}X)(N)
               (\partial_{\widetilde N_z}Y)(\widetilde N)\big]\,dr\,.
 \tag{L9}
$$
Indeed finite projection preserves the separate Lipschitz bounds and the derivative of a projection is the conditional expectation of the derivative, by one-variable absolute continuity and Fubini. The outside coordinates in the two fields are independent. On the finite set differentiate $\mathbb E[X_0(N)Y_0(\widetilde N)]$ in $r$. For the density of a single normal pair,
$$
 p_r(a,b)=\frac{\exp(-(a^2-2rab+b^2)/(2(1-r^2)))}{2\pi\sqrt{1-r^2}},
 \qquad
 \partial_r p_r=\partial_a\partial_b p_r
$$
by differentiation. Integrating by parts in the two variables yields the sum in (L9). On compact subintervals of $[0,1)$ the Gaussian tails absorb the polynomial factors and the at most linear growth of the projected variables. As $r\uparrow1$ the expectation tends to $\mathbb E[X_0Y_0]$ by the Lipschitz bounds and the realization with second coordinate $rN+\sqrt{1-r^2}N'$ on $D_0$ for an independent $N'$. The value at zero is the product of the means.

By (L8), the absolute value of the sum in (L9) is at most $1/(2\pi)$ times the sum of four expected intersection counts for the endpoint pairs. The law at each $r$ satisfies the marginal hypotheses of Step 1, independently of $D_0$. Apply (L6), or (L7) for the ordered horizontal intervals. Increase the finite sets to the whole lattice. The projections converge in $L^2$ by the product representation, proving (L2) and (L3).

## Proof of Corollary 3

**Proved.** The lower quadratic contact at $t_*$ in 01 excludes $a_p=a_t$ and $a_t=a_q$. Monotonicity gives the nonnegativity. With $L=[-m,0)$ and $R=[0,n)$, expansion gives
$$
 \begin{aligned}
 C(m,n)+\operatorname{Cov}(V(L),U(R))
 ={}&\operatorname{Cov}(H_p(L),H_t(R))+\operatorname{Cov}(H_t(L),H_q(R))\\
 &-\operatorname{Cov}(H_p(L),H_q(R))\,.
 \end{aligned}
$$
Use (L3) on each term. With the roles of $U,V$ exchanged, interchange $p,q$ on the right and use (L2).

## Remaining estimate

For each fixed $0\leq\gamma<1/4$, (L4) makes [the one-sided estimate (B4)](../05-slab/proof.md) equivalent to the existence of $A<\infty$ with
$$
 \operatorname{Cov}(V[-m,0),U[0,n))\leq A(m+n)^\gamma
 \qquad(m,n\geq1)\,.
 \tag{L10}
$$
The two-sided version with exponent $1-\delta$, $0<\delta\leq1$, is equivalent in the same way. The shared slope $a_t$ occurs in both factors of (L10). The disjoint angular intervals used in Step 1 of Theorem 2 are unavailable for this pair. The product of the means is a positive constant times $mn$ for fixed $p,q$, so positivity of the two variables alone does not give the centered estimate.
