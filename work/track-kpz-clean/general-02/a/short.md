# Replacement for the terminal mean hypothesis

**Conditional, unrefereed.** This version uses the numbering of [the manuscript](../../manuscript/evolution/evolution.tex). See [the full note](proposal.md) for sufficient conditions, examples and bounds on local updates.

Keep hypotheses 1, 3 and 4. Require $\kappa\ge0$ in (6.1). For small $r$ let $d=\sqrt r\log^2(1/r)$, $\phi_r(x)=(1-|x|/r)_+$ and $Z_r=(2B(0)-B(r)-B(-r))/(2r)$. Let $E_r$ say that $B'-B$, for an independent copy $B'$, rises by at most $10d$ over each unit interval read outwards from $\pm r$, relative to its initial endpoint. Require along some sequence $r\downarrow0$
$$
 \int_0^1 C_s(r)\,ds=O(r^{-\delta}),
 \qquad C_s(r)=\frac1r\int_{\mathbb R}
 \{\phi_r(y)+\mathbb E[D_s(y)Z_r\mid E_r]\}\,dy
$$
for some $0\le\delta<2-1/\min(\gamma,2/3)$.

**Proof.** Delete the bounded changes argument in Section 2 and use the assumed sign. For $F$ the mean at $y$ at duration $s$, put
$$
 w_{x,u}(Y)=\frac{F(Y)-F(Y-u\phi_r(\cdot-x))}{u}\in[0,1],\qquad u>0.
$$
The weights ignore constants. The integrand defining $C_s$ equals $\lim_{u\downarrow0}\mathbb E[w_{0,u}(B)\mid E_r]$. Indeed $B-u(\phi_r-1)$ has density $\exp(-uZ_r-u^2/(2r))$ and leaves $E_r$ unchanged. Differentiate against the square-integrable change. Thus centering and translating the output preserve $C_s$. Without conditioning $C_s\le1$, since the Gaussian scores for a sum of hats add and on a mesh of spacing $r$ the sum of the hats is bounded by one. Average the resulting bound on the sum of expected derivatives over a uniform mesh offset and use spatial translation. For a submodular mean each weight decreases under exterior raises, so the independent increment comparison in Section 5 bounds the conditioned expression by the unconditioned one. This covers the reference transition.

Take $T\le1$, $r=h^{a_0}$ with $1/2<a_0<a<b<\min(\gamma,2/3)$ and $a+a_0(1-\delta)>1$. Continue to (5.4). Take the mesh with independent uniform offset in $[-M-2,M+2]$. Select vertices where $A-Y$ is within $2d$ of its maximum over these vertices. Outside probability $O(h^\infty)$, both profiles oscillate by at most $d/10$ over distances $2r$ here by (5.2) and reflection. The selected hats cover the changed set in (5.3).

For small $\rho>0$ at most $h^{-\rho}$ vertices are selected except with the same rapid error. The exterior moment bounds confine them to $[-h^{-\rho/2},h^{-\rho/2}]$. In each unit interval compare by (5.2) with Brownian motion of variance rate four. From each candidate maximizing vertex read the increments outwards. Visits to $[-2d,0]$ before the first positive observation number at most $O(\log^6(1/h))$ except with rapid error. Indeed starting at each visit, after $\lceil d^2/r\rceil$ steps there is fixed positive probability to be positive. Restart at the next visit after these steps and use $\lceil\log^2(1/h)\rceil$ trials. Sum over the polynomially many candidates.

Lower the selected hats by deterministic respective amounts $0\le t_i\le10\eta$, giving $Y^*$. Conditional on $A$ and the mesh, the repinned image of Brownian measure restricted to the good event has density at most two. Indeed on each selection pattern the map translates mesh increments, retaining bridges and exterior increments. Include one extra vertex on each end. The selected vertices are recovered as those within $2d$ of the maximum of $A(x_i)-Y^*(x_i)-t_i$, since the unselected scores only decreased. Hence the images are disjoint. The Gaussian log density changes in absolute value by $O(h^{-\rho}\eta d/r)=o(1)$ for $\rho<(a-a_0)/2$.

Lower by $10\eta$ in $n$ cycles through the mesh, decrement $u=10\eta/n$ at each selected visit. This bounds the loss in (5.3) by order. Before each visit the event $E_r$ translated to the selected vertex holds with $A-Y^*$ by the oscillation bound. Telescope and use the density estimate to bound the expected loss by $20\eta$ times the sum of expected weights at $Y$ times these event indicators with $A-Y$. Apply (5.2) at each vertex using an independent uniform to test the weight, then Hölder over $O(h^{-2})$ vertices. Send $n$ to infinity and average the offset. The result is at most
$$
 C\eta h^{-2\epsilon-o(1)}(\mathbb P(E_r) C_s(r))^{1-\epsilon}+O(h^\infty).
$$
Multiply by (5.4), integrate in $s$ and use $\mathbb P(E_r)\le C d^2$. The integrated absolute difference of $J_R$ is $o(h)$ by the exponents for small $\epsilon$. These functions are continuous since replacing $X$ by $Y$ in both terms of (5.1) costs $O(\eta)$ by the same exterior bounds and leaves equal expectations by repinning. Divide by $h$ and take the signed limit to get $J_R(T)=J_R(0)$. Recover the transitions as before and compose for longer times.
