# Bernoulli model, fixed direction and elementary large-scale bounds

The law chosen in these notes is Bernoulli with $p=1/4$ for weight one. It has all positive moments, is nondegenerate, and is neither an affine exponential nor an affine geometric. The directed site threshold is at least $1/2$, since at parameter $a<1/2$ a union bound gives at most $2^n a^{n+1}$ for a length $n$ open path from a given point. Thus the top mass is strictly below criticality.

Use $L(x,y)$ omitting its terminal weight, the shape $g$, $f(s)=g(s,1-s)$ and
$$
 t=\max\operatorname*{arg\,max}_{0\le s\le1}\{f(s)+(s-1/2)^2\},
 \quad \xi=(t,1-t),\qquad \mu=(\mu_1,\mu_2)=\nabla g(\xi).
 \tag{CL1}
$$
The **largest** maximizer is deliberate. By symmetry $t\ge1/2$. The expansion (M5) of [01](../../main/results/01-moments/proof.md) for bounded nonconstant laws makes both endpoints impossible. We use the bounded-law part of that author record, including differentiability on $(0,1)$ from the JRS version 1 preprint and the GRS cocycle and point-to-point identifications cited there. We do not apply its uniform-law corollary to Bernoulli weights. Differentiation at the selected point and maximality give
$$
 \mu\cdot(s,1-s)-f(s)\ge (s-t)^2\quad(0\le s\le1).
 \tag{CL2}
$$
Consequently the direction is interior and outside every closed flat edge. Both $\mu_i>p$ by (M5) and the tangent inequality near the endpoints. Also $\mu_1=f(t)+(1-t)f'(t)\le1$ by symmetry and concavity.

Reflect coordinates so the integer height field pinned at zero is
$$
 h(x)=B^\xi(-x,0),\qquad h(x)=W_x+\max\{h(x-e_1),h(x-e_2)\},
 \qquad W_x=\omega_{-x}.
 \tag{CL3}
$$
Integer values follow by convergence of integer differences. The incoming increments are nonnegative, stationary, and factors of the weights weakly southwest of their endpoint by the point-to-point construction. They have moments of all orders by (M1) of 01. Their means are $\mu_1,\mu_2$. They cannot be independent. Each is the sum of $W_x$ and a nonnegative surplus determined by strictly earlier levels, with positive expectation $\mu_i-p$. Therefore each has positive probability to exceed one, whereas their minimum is $W_x\le1$. For $u\le v$ use $\Lambda(u,v)$ for the maximum **omitting its initial weight**, in the reflected environment, so $\Lambda(u,v)=L(-v,-u)$. We write
$$
 H(x)=h(x)-\mu\cdot x,\qquad R(u,v)=\Lambda(u,v)-\mu\cdot(v-u).
$$
We have $H(v)-H(u)\ge R(u,v)$ and equality along any path obtained backwards from $v$ by always choosing a predecessor attaining (CL3). We call such a path recovering.

## Two estimates at fixed accuracy

For every $\epsilon>0$, $A<\infty$, the chance some recovering path of length $n$ back from zero has total horizontal fraction outside $(t-\epsilon,t+\epsilon)$ is at most $C_{\epsilon,A}n^{-A}$. Also
$$
 \mathbb P\{|H(x+n e_i)-H(x)|>\epsilon n\}
 \le C_{\epsilon,A} n^{-A}\qquad(i=1,2).
 \tag{CL4}
$$
Here is the argument, including the extension of the [fixed-aperture method (DC12)](../../main/notes/corner/REPORT.md) to this law. Only fixed apertures are used. All finite-passage estimates below are (M3) of 01 at bounded-law scope. They give an upper error $104\sqrt{n\log_2(2n)}$ on the bias and two-sided tails $2e^{-2u^2/n}$ around the expectation.

First, at an auxiliary direction $s$ where $f'_+$ has finite derivative, its tangent error is locally $O_s((v-s)^2)$. Such directions have full measure by monotonicity. The $L^1$ centered increments of its Busemann field along either axis at length $n$ are at most $C_s n^{2/3}\sqrt{\log(2n)}$. Indeed compare both endpoints $0,n e_i$ with the same point near $n^{4/3}(s,1-s)+n e_i$. On each segment, the tangent minus shape is $O_s(n^{2/3})$ by the local upper error. Domination, the exact mean and (M3) give the asserted absolute first moment by subtraction. This is Step 1 of 01.

Use the original orientation for this paragraph. Take auxiliary directions on either side of $t$ with both means within $\epsilon^2/16$ of the respective target means. They exist by continuity. By cocycle monotonicity quoted in 01, $B^\xi(0,u)$ for $u=(a,b)$ is at least the horizontal increment of length $a$ at the larger direction followed by the vertical increment of length $b$ at the smaller direction. On a fixed grid of mesh $1/K$ scaled by $n$ and rounded down, with nonnegative coordinates and total at most $n$, both comparison increments are within $n\epsilon^2/16$ of their means outside probability $C_{\epsilon,K}n^{-1/3}\sqrt{\log(2n)}$, by Markov's inequality. By rounding both coordinates down and using nonnegative increments, all points $u$ on level $n$ satisfy $B^\xi(0,u)\ge\mu\cdot u-n\epsilon^2/4$ on the same event, for $K$ sufficiently large depending on $\epsilon,\mu$ and $n$ large. The upper error of every $L(0,u)$ relative to its shape is at most $n\epsilon^2/4$ except on an exponentially rare event. By (CL2) this proves the fixed-aperture claim initially with error $C_\epsilon n^{-1/3}\sqrt{\log(2n)}$.

To improve the rate, put $\delta_s(v)=f(s)+f'(s)(v-s)-f(v)$. In each of the two intervals of width $\epsilon$ immediately on either side of $t$, with $\epsilon$ sufficiently small, there are arbitrarily many distinct $s$ with $\delta_s(v)\ge\kappa(v-s)^2$ for a common $\kappa>0$. Indeed $f'$ cannot be constant on either interval by (CL2). Choose $a<b$ in the interval with $f'(a)>f'(b)+2\kappa$. For each $\lambda\in(f'(b)+2\kappa,f'(a))$ a maximizer of $f(s)+\kappa s^2-\lambda s$ is strictly between $a,b$ by the signs of the derivative outside, including the inward gain at either endpoint. Differentiation gives the claim and distinct $\lambda$ give distinct maximizers.

Let $n_j=2^j n$, $0\le j\le J=\lceil 3(A+2)\log_2 n\rceil$. By (M3), with exceptional probability at most $C e^{-c\sqrt n}$, all recovering paths to $n_J$ with horizontal fractions $p_j$ at $n_j$ satisfy
$$
 D(p_j,p_{j+1}):=2f(p_{j+1})-f(p_j)-f(2p_{j+1}-p_j)\le n^{-1/4}.
$$
Use the shape errors at most $n_j^{3/4}/4$ for the start, end and connecting segments for all possible endpoint pairs on the two levels, and optimality of each segment. For $p<s$ and $q\ge s-(s-p)/4$ with $2q-p\le1$, concavity implies $D(p,q)\ge\delta_s(p)/2$. Indeed $D$ is nondecreasing in $q\ge p$, and at $q'=s-(s-p)/4$ use $\delta_s(q')\le\delta_s(p)/4$ in the expression for $D$ in tangent errors. Hence whenever $s-p_j\ge n^{-1/16}$ we have $s-p_{j+1}>(s-p_j)/4$ for large $n$.

Choose more than $64(3(A+2)+1)$ of the preceding points $s$ between $t-\epsilon$ and $t$. Fix $b_0>0$ smaller than every spacing, including that from $t-\epsilon$. If $p_0\le t-\epsilon$, reaching the largest chosen $s$ requires passing each interval $[s-b_0,s]$. From first hitting or exceeding $s-b_0$ to reaching $s$ takes at least $(\log_2 n)/64$ steps for large $n$, since the initial deficit is at least $b_0/4$ and cannot shrink by a factor greater than four until it is below $n^{-1/16}$. These step intervals have disjoint interiors, which contradicts the choice of $J$. Extend each recovering path by recovery and use the initial error bound at $n_J$ with the fixed separation from $t$ to the largest chosen $s$. Reflection across the diagonal gives the other side. This proves the stated arbitrary-power error. Ties do not require a uniqueness assumption.

Finally take $v=0$, $u=-n e_i$, and extend a recovering path back from $v$ to $z$ at distance $Kn$ for an integer $K$. For large fixed $K$ and sufficiently small fixed aperture around $\xi$, $z\le u$ and the two displacements $v-z,u-z$ have normalized directions within $O(1/K)$ of $\xi$. Their respective tangent errors are at most $\epsilon n/4$ for $K$ sufficiently large by differentiability, choosing the aperture at most $1/K$. By (M3) the centered rewards on both segments are then at most $\epsilon n/2$ in absolute value uniformly over such endpoints, outside a set with probability $C_{\epsilon,A}n^{-A}$. Equality for $v$ and domination for $u$ bound $H(v)-H(u)$ from above. Starting instead at $u$ gives the lower bound. Translation proves (CL4). In particular, in a polynomial box all segments on an axis of length between $\delta\sqrt n$ and $C\sqrt n$ have centered increments $o_{\mathbb P}(\sqrt n)$ for fixed $\delta,C>0$. The same holds for all shorter segments by nonnegativity of the raw increments and first sending $\delta$ down to zero. The corresponding statement with $n$ in place of $\sqrt n$ holds as well.
